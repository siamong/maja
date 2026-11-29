-- MAJA security, PHASE B (lock-down). Apply only AFTER the app version that
-- reads the phase A views is live on greenroot.im.
-- Before: users / responses / reviews / surveys / points / item_analytics had
-- RLS OFF with full anon read+write+delete; 10 views ran as the owner and
-- exposed member data; notification/user-list functions were callable by anon.
begin;

-- 3. Row level security on the member tables --------------------------------
alter table public.users          enable row level security;
alter table public.responses      enable row level security;
alter table public.reviews        enable row level security;
alter table public.surveys        enable row level security;
alter table public.points         enable row level security;
alter table public.item_analytics enable row level security;

-- users: own row, admins everything.
create policy users_select on public.users for select to authenticated
  using (id = auth.uid() or public.is_admin());
create policy users_insert on public.users for insert to authenticated
  with check (id = auth.uid() and coalesce(is_admin, false) = false);
create policy users_update on public.users for update to authenticated
  using (id = auth.uid() or public.is_admin())
  with check (id = auth.uid() or public.is_admin());
create policy users_delete on public.users for delete to authenticated
  using (public.is_admin());

-- Non-admins may not grant themselves (or anyone) admin.
create or replace function private.guard_is_admin()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if coalesce(auth.role(), '') in ('anon', 'authenticated')
     and coalesce(new.is_admin, false) is distinct from (case when tg_op = 'UPDATE' then coalesce(old.is_admin, false) else false end)
     and not public.is_admin() then
    raise exception 'only admins can change is_admin';
  end if;
  return new;
end
$$;
drop trigger if exists guard_is_admin on public.users;
create trigger guard_is_admin before insert or update on public.users
  for each row execute function private.guard_is_admin();

-- responses (survey results): own rows; admins read all.
create policy responses_select on public.responses for select to authenticated
  using ("user" = auth.uid() or public.is_admin());
create policy responses_insert on public.responses for insert to authenticated
  with check ("user" = auth.uid());
create policy responses_admin_write on public.responses for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- reviews: everyone reads visible ones; you write your own; admins manage.
create policy reviews_public_read on public.reviews for select to anon, authenticated
  using (is_hidden = false or user_id = auth.uid() or public.is_admin());
create policy reviews_insert on public.reviews for insert to authenticated
  with check (user_id = auth.uid() and coalesce(is_hidden, false) = false);
create policy reviews_admin_write on public.reviews for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- surveys: readable by everyone (survey definitions); admins write.
create policy surveys_read on public.surveys for select to anon, authenticated using (true);
create policy surveys_admin_write on public.surveys for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- points: unused by the app; admins only.
create policy points_admin on public.points for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- item_analytics: product click log. Anyone may log a click for themselves
-- (or anonymously); only admins read.
create policy item_analytics_insert_anon on public.item_analytics for insert to anon
  with check (user_id is null);
create policy item_analytics_insert_auth on public.item_analytics for insert to authenticated
  with check (user_id is null or user_id = auth.uid());
create policy item_analytics_admin on public.item_analytics for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

-- 4. Content tables (already public-read): let admins edit them -------------
do $$
declare t text;
begin
  foreach t in array array['characteristic','characteristic_category','characteristic_details',
    'choices','questions','general_personality','specific_personality','specific_personality_premium',
    'health_characteristic','health_characteristic_category','meal_caution','premium_key_feature_details',
    'store_category_priority','store_item','weekly_meal_plan','weekly_workout_detail',
    'weekly_workout_plan','workout_caution']
  loop
    execute format('create policy %I on public.%I for all to authenticated using (public.is_admin()) with check (public.is_admin())',
                   t || '_admin_write', t);
  end loop;
end $$;

-- 5. Views that expose member data: move the original into private and put a
--    row-filtered view in its place (same name and columns for the app).
alter view public.users_latest_personality set schema private;
create view public.users_latest_personality as
  select * from private.users_latest_personality
  where user_id = auth.uid() or public.is_admin();

alter view public.user_with_referrals_and_specific_personality set schema private;
create view public.user_with_referrals_and_specific_personality as
  select * from private.user_with_referrals_and_specific_personality
  where user_id = auth.uid() or public.is_admin();

alter view public.referral_count_view set schema private;
create view public.referral_count_view as
  select * from private.referral_count_view
  where user_id = auth.uid() or public.is_admin();

-- Friends page: me, the people I referred, or admin.
alter view public.users_did_survey_view set schema private;
create view public.users_did_survey_view as
  select * from private.users_did_survey_view
  where id = auth.uid() or referrer_id = auth.uid() or public.is_admin();

-- Admin-only views.
alter view public.review_with_user_data set schema private;
create view public.review_with_user_data as
  select * from private.review_with_user_data where public.is_admin();

alter view public.store_item_with_num_of_clicks set schema private;
create view public.store_item_with_num_of_clicks as
  select * from private.store_item_with_num_of_clicks where public.is_admin();

revoke all on public.users_latest_personality, public.user_with_referrals_and_specific_personality,
              public.referral_count_view, public.users_did_survey_view,
              public.review_with_user_data, public.store_item_with_num_of_clicks from anon;
grant select on public.users_latest_personality, public.user_with_referrals_and_specific_personality,
                public.referral_count_view, public.users_did_survey_view,
                public.review_with_user_data, public.store_item_with_num_of_clicks to authenticated;

-- 6. Aggregate / reference views without PII stay public (read-only) --------
revoke insert, update, delete on public.specific_personality_result_count,
       public.distinct_age_groups, public.distinct_store_category,
       public.distinct_store_item_tag from anon, authenticated;

-- 7. Functions anon must not call -------------------------------------------
revoke execute on routine public.send_weekly_referral_notifications() from public, anon, authenticated;
revoke execute on routine public.send_referral_notifications() from public, anon, authenticated;
revoke execute on routine public.get_users_with_7days_last_response() from public, anon, authenticated;
revoke execute on routine public.get_all_users_with_less3_referrals() from public, anon, authenticated;
do $$
declare f record;
begin
  for f in select p.oid::regprocedure as sig from pg_proc p join pg_namespace n on n.oid = p.pronamespace
           where n.nspname = 'public' and p.proname like 'http%'
  loop
    execute format('revoke execute on routine %s from public, anon, authenticated', f.sig);
  end loop;
end $$;

commit;

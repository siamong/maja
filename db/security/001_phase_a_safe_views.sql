-- MAJA security, PHASE A (additive, safe to apply any time)
-- Creates the is_admin() helper and the minimal public views the new app
-- version reads. Nothing existing is restricted here.
begin;

-- 1. Helpers ---------------------------------------------------------------
create schema if not exists private;
revoke all on schema private from public, anon, authenticated;

-- true when the caller is a MAJA admin (users.is_admin). SECURITY DEFINER so
-- policies on users can call it without recursion.
create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select coalesce((select u.is_admin from public.users u where u.id = auth.uid()), false)
$$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;

-- 2. Safe public views (only the columns the app shows) ---------------------
-- Review authors on Home / reports: masked name, approximate birth date
-- (year only, mid-year), city. Only people with a visible review.
create or replace view public.review_author_profiles as
select u.id,
       left(u.name, 1) || repeat('*', greatest(char_length(u.name) - 1, 0)) as name,
       case when u.birthdate is null then null
            else make_date(extract(year from u.birthdate)::int, 7, 1) end as birthdate,
       u.city
from public.users u
where exists (select 1 from public.reviews r where r.user_id = u.id and r.is_hidden = false);

-- Review authors' latest constitution (name + icon only).
create or replace view public.review_author_personality as
select l.user_id, l.personality_id, l.personality_name, l.image_svg
from public.users_latest_personality l
where exists (select 1 from public.reviews r where r.user_id = l.user_id and r.is_hidden = false);

-- Home "N명이 검사했어요" counter.
create or replace view public.public_stats as
select count(*)::bigint as user_count from public.users;

-- Referral code lookups during sign-up (logged-in users only): no PII except
-- the shared customer-service address of the default referrer account.
create or replace view public.referral_directory as
select u.id,
       u.referral_code,
       u.referrer_id,
       case when u.email = 'cs@greenroot.im' then u.email end as email
from public.users u;

revoke all on public.review_author_profiles, public.review_author_personality,
              public.public_stats, public.referral_directory from anon, authenticated;
grant select on public.review_author_profiles, public.review_author_personality,
                public.public_stats to anon, authenticated;
grant select on public.referral_directory to authenticated;

commit;

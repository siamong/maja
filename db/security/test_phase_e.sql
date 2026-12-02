-- DRY RUN phase E (always rolled back)
begin;
-- MAJA security, PHASE E: referral impersonation guard.
-- After phase B members can update their own users row, including email,
-- referral_code and referrer_id. Two ways to abuse that:
--   * set your email to cs@greenroot.im, so sign-ups that tick "no referral
--     code" are counted as your referrals (they would see your friends page
--     data and push your referral count up);
--   * copy someone else's referral code, so sign-ups using it may be
--     attributed to you.
-- Fix: the default referrer is identified by its fixed id, referral codes are
-- unique and can be set only once (the app creates one when the member has
-- none), nobody but that account may use its address, and nobody can refer
-- themselves. Admins and server-side code (service role, postgres) are not
-- restricted. Requires phases A and B.

-- 1. Default referrer by fixed id (was: any row whose email matched).
create or replace view public.referral_directory as
select u.id,
       u.referral_code,
       u.referrer_id,
       case when u.id = 'c935ec6b-e66c-4d46-a263-51014c9408d9'::uuid then u.email end as email
from public.users u;
revoke all on public.referral_directory from anon, authenticated;
grant select on public.referral_directory to authenticated;

-- 2. Referral codes are unique (none are duplicated today).
create unique index if not exists users_referral_code_key
  on public.users (referral_code) where referral_code is not null;

-- 3. What a member may change on their own row.
-- SECURITY INVOKER on purpose: current_user is then the API role of the
-- caller (anon / authenticated); service_role and postgres pass through.
create or replace function private.guard_user_referral()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  if current_user not in ('anon', 'authenticated') or public.is_admin() then
    return new;
  end if;

  if new.referral_code is distinct from old.referral_code
     and old.referral_code is not null then
    raise exception 'referral code cannot be changed';
  end if;

  if new.referrer_id is distinct from old.referrer_id
     and new.referrer_id = new.id then
    raise exception 'cannot refer yourself';
  end if;

  if lower(coalesce(new.email, '')) = 'cs@greenroot.im'
     and lower(coalesce(old.email, '')) <> 'cs@greenroot.im' then
    raise exception 'this email address is reserved';
  end if;

  return new;
end
$$;
revoke all on function private.guard_user_referral() from public;

drop trigger if exists guard_user_referral on public.users;
create trigger guard_user_referral before update on public.users
  for each row execute function private.guard_user_referral();

-- New rows: members insert only their id (phase B policy), but block the
-- same abuse if someone inserts extra columns directly through the API.
create or replace function private.guard_user_referral_insert()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  if current_user not in ('anon', 'authenticated') or public.is_admin() then
    return new;
  end if;
  if new.referrer_id = new.id then
    raise exception 'cannot refer yourself';
  end if;
  if lower(coalesce(new.email, '')) = 'cs@greenroot.im' then
    raise exception 'this email address is reserved';
  end if;
  return new;
end
$$;
revoke all on function private.guard_user_referral_insert() from public;

drop trigger if exists guard_user_referral_insert on public.users;
create trigger guard_user_referral_insert before insert on public.users
  for each row execute function private.guard_user_referral_insert();

create temp table t (n serial, who text, label text, expect text, got text);
grant all on t to public; grant all on sequence t_n_seq to public;
do $$
declare
  u uuid; x uuid; a uuid; cs uuid := 'c935ec6b-e66c-4d46-a263-51014c9408d9';
  code text; c text[]; got text; cases text[][];
begin
  select id, referral_code into u, code from public.users where coalesce(is_admin,false)=false and referral_code is not null and id <> cs order by created_at limit 1;
  select id into x from public.users where coalesce(is_admin,false)=false and referral_code is null and id <> cs order by created_at desc limit 1;
  select id into a from public.users where is_admin order by created_at limit 1;
  cases := array[
    ['member','default referrer lookup returns the real account','1','select count(*) from public.referral_directory where email = ''cs@greenroot.im'' and id = ''c935ec6b-e66c-4d46-a263-51014c9408d9'''],
    ['member','referral_directory shows no other emails','0','select count(*) from public.referral_directory where email is not null and id <> ''c935ec6b-e66c-4d46-a263-51014c9408d9'''],
    ['member','set email to cs@greenroot.im','ERR','update public.users set email = ''CS@greenroot.im'' where id = auth.uid()'],
    ['member','change own email normally','1','with z as (update public.users set email = ''dry-run@example.com'' where id = auth.uid() returning 1) select count(*) from z'],
    ['member','change existing referral code','ERR','update public.users set referral_code = ''ZZ-0000-0000'' where id = auth.uid()'],
    ['member','refer yourself','ERR','update public.users set referrer_id = auth.uid() where id = auth.uid()'],
    ['member','set referrer to cs account','1','with z as (update public.users set referrer_id = ''c935ec6b-e66c-4d46-a263-51014c9408d9'' where id = auth.uid() returning 1) select count(*) from z'],
    ['member','edit profile (name, city)','1','with z as (update public.users set name = name, city = city where id = auth.uid() returning 1) select count(*) from z'],
    ['newbie','create first referral code','1','with z as (update public.users set referral_code = ''DR-1234-5678'' where id = auth.uid() returning 1) select count(*) from z'],
    ['newbie2','copy someone else''s code','ERR','update public.users set referral_code = ''%CODE%'' where id = auth.uid()'],
    ['admin','admin edits a member referral code','1','with z as (update public.users set referral_code = ''AD-1111-2222'' where id = ''%U%''::uuid returning 1) select count(*) from z']
  ];
  foreach c slice 1 in array cases loop
    perform set_config('request.jwt.claims', json_build_object('sub',
      case c[1] when 'admin' then a when 'member' then u else x end, 'role','authenticated')::text, true);
    if c[1] = 'newbie2' then
      -- give x a null code again so only the uniqueness rule can stop it
      execute 'reset role';
      update public.users set referral_code = null where id = x;
    end if;
    execute 'set local role authenticated';
    begin
      execute replace(replace(c[4], '%CODE%', code), '%U%', u::text) into got;
      got := coalesce(got, 'null');
    exception when others then got := 'ERR'; end;
    execute 'reset role';
    insert into t(who, label, expect, got) values (c[1], c[2], c[3], got);
  end loop;
  -- server side (postgres) is not restricted
  begin
    update public.users set referral_code = referral_code where id = u;
    got := 'ok';
  exception when others then got := 'ERR'; end;
  insert into t(who, label, expect, got) values ('postgres', 'server-side update passes', 'ok', got);
end $$;
do $$
declare r text;
begin
  select string_agg(case when expect = got then 'PASS' else 'FAIL' end || ' | ' || who || ' | ' || label || ' | expect ' || expect || ' | got ' || got, E'\n' order by n) into r from t;
  raise exception E'DRY-RUN RESULT (rolled back)\n%', r;
end $$;

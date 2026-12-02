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
begin;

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

commit;

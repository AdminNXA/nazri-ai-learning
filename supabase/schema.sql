-- NAZRIX AI LEARNING — initial profile schema
-- Run this entire script in Supabase SQL Editor.
-- This creates the profile row automatically when a new Supabase Auth user is created.
-- Public sign-up can create only student/parent roles. Teacher/admin provisioning is manual.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  phone text,
  account_type text not null default 'student'
    check (account_type in ('student','parent','teacher','admin')),
  state text,
  ppd text,
  school_name text,
  school_level text,
  preferred_language text not null default 'ms'
    check (preferred_language in ('ms','en')),
  guardian_email text,
  guardian_consent_status text not null default 'not_provided'
    check (guardian_consent_status in ('not_provided','pending','approved','rejected','revoked')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

drop policy if exists "Users can read own profile" on public.profiles;
create policy "Users can read own profile"
  on public.profiles for select
  to authenticated
  using (auth.uid() = id);

drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile"
  on public.profiles for update
  to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

revoke all on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;
grant update (full_name, phone, state, ppd, school_name, school_level, preferred_language, guardian_email) on public.profiles to authenticated;

create or replace function public.set_profile_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists profiles_updated_at on public.profiles;
create trigger profiles_updated_at
before update on public.profiles
for each row execute function public.set_profile_updated_at();

create or replace function public.handle_new_auth_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  meta jsonb;
  requested_role text;
begin
  meta := coalesce(new.raw_user_meta_data, '{}'::jsonb);
  requested_role := coalesce(meta ->> 'account_type', 'student');

  -- Never accept privileged roles from public sign-up metadata.
  if requested_role not in ('student', 'parent') then
    requested_role := 'student';
  end if;

  insert into public.profiles (
    id, full_name, phone, account_type, state, ppd, school_name,
    school_level, preferred_language, guardian_email, guardian_consent_status
  ) values (
    new.id,
    coalesce(meta ->> 'full_name', ''),
    nullif(meta ->> 'phone', ''),
    requested_role,
    nullif(meta ->> 'state', ''),
    nullif(meta ->> 'ppd', ''),
    nullif(meta ->> 'school_name', ''),
    nullif(meta ->> 'school_level', ''),
    case when meta ->> 'preferred_language' in ('ms','en') then meta ->> 'preferred_language' else 'ms' end,
    nullif(meta ->> 'guardian_email', ''),
    case when requested_role = 'student' then 'pending' else 'not_provided' end
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_auth_user();

-- IMPORTANT:
-- 1) This schema is a starter, not a complete production security review.
-- 2) Guardian consent verification/workflow is NOT implemented by this SQL.
-- 3) Do not expose service_role/secret keys in browser code or GitHub.
-- 4) Do not collect real children's data until guardian consent, PDPA controls,
--    retention/deletion processes, and security testing are implemented.

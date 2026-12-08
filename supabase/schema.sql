-- NAZRIX AI LEARNING — migration-safe profile schema
-- Safe to run on an existing project with an older public.profiles table.
-- Existing rows are preserved. Do NOT drop the profiles table.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  phone text,
  account_type text not null default 'student',
  state text,
  ppd text,
  school_name text,
  school_level text,
  preferred_language text not null default 'ms',
  guardian_email text,
  guardian_consent_status text not null default 'not_provided',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles
  add column if not exists full_name text not null default '',
  add column if not exists phone text,
  add column if not exists account_type text not null default 'student',
  add column if not exists state text,
  add column if not exists ppd text,
  add column if not exists school_name text,
  add column if not exists school_level text,
  add column if not exists preferred_language text not null default 'ms',
  add column if not exists guardian_email text,
  add column if not exists guardian_consent_status text not null default 'not_provided',
  add column if not exists created_at timestamptz not null default now(),
  add column if not exists updated_at timestamptz not null default now();

alter table public.profiles enable row level security;

drop policy if exists "Users can read own profile" on public.profiles;
create policy "Users can read own profile"
  on public.profiles for select to authenticated
  using (auth.uid() = id);

drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile"
  on public.profiles for update to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

revoke all on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;
grant update (full_name, phone, state, ppd, school_name, school_level,
              preferred_language, guardian_email) on public.profiles to authenticated;

create or replace function public.set_profile_updated_at()
returns trigger language plpgsql as $$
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
    case when meta ->> 'preferred_language' in ('ms','en')
      then meta ->> 'preferred_language' else 'ms' end,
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

-- Starter limitations:
-- Guardian verification, parent-child linking, PDPA processes and production
-- security review are not implemented. Do not onboard real minors yet.
-- Never expose a Supabase service_role/secret key in browser code.

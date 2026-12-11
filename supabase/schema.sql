-- NAZRIX AI LEARNING MVP schema
-- Run in Supabase SQL Editor. Enable email confirmation in Auth settings for production.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  role text not null default 'student' check (role in ('student','parent','teacher','admin')),
  school_level text check (school_level in ('primary','secondary')),
  school_year int check (school_year between 1 and 6),
  preferred_language text not null default 'ms' check (preferred_language in ('ms','en')),
  state text,
  school_name text,
  xp int not null default 0 check (xp >= 0),
  guardian_user_id uuid references public.profiles(id) on delete set null,
  guardian_consent_status text not null default 'pending' check (guardian_consent_status in ('pending','approved','rejected','not_required')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.practice_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  subject text not null,
  question_text text not null,
  answer_text text,
  is_correct boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists public.ai_usage (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  feature text not null default 'tutor',
  created_at timestamptz not null default now()
);

create index if not exists practice_attempts_user_created_idx on public.practice_attempts(user_id, created_at desc);
create index if not exists ai_usage_user_created_idx on public.ai_usage(user_id, created_at desc);

alter table public.profiles enable row level security;
alter table public.practice_attempts enable row level security;
alter table public.ai_usage enable row level security;

-- Users can read/update their own profile. Admin role must be assigned securely by a trusted operator.
create policy "profiles_select_own" on public.profiles for select to authenticated using (auth.uid() = id);
create policy "profiles_insert_own" on public.profiles for insert to authenticated with check (auth.uid() = id and role <> 'admin');
create policy "profiles_update_own" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id and role <> 'admin');

create policy "attempts_select_own" on public.practice_attempts for select to authenticated using (auth.uid() = user_id);
create policy "attempts_insert_own" on public.practice_attempts for insert to authenticated with check (auth.uid() = user_id);
create policy "usage_select_own" on public.ai_usage for select to authenticated using (auth.uid() = user_id);
create policy "usage_insert_own" on public.ai_usage for insert to authenticated with check (auth.uid() = user_id);

-- Create a profile row after signup. New minor accounts remain pending until guardian verification workflow is implemented.
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public
as $$
begin
  insert into public.profiles (id, role, guardian_consent_status)
  values (new.id, 'student', 'pending')
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end; $$;
drop trigger if exists profiles_updated_at on public.profiles;
create trigger profiles_updated_at before update on public.profiles
for each row execute procedure public.set_updated_at();

-- IMPORTANT: This starter schema is not yet a complete parent/child consent or school tenancy model.
-- Do not onboard real minors or institutional customers until those workflows and policies are implemented and security-reviewed.

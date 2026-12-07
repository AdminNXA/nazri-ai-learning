-- NAZRIX AI LEARNING: initial database foundation
-- Run in Supabase SQL Editor only after creating a new Supabase project.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('student','parent','teacher','admin')),
  display_name text not null,
  email text,
  phone text,
  state text,
  ppd text,
  school_name text,
  school_level text,
  preferred_language text default 'BM + English',
  guardian_user_id uuid references public.profiles(id),
  guardian_consent boolean default false,
  public_profile boolean default false,
  created_at timestamptz default now()
);

create table if not exists public.subjects (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  name_bm text not null,
  name_en text not null,
  active boolean default true
);

create table if not exists public.questions (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid references public.subjects(id),
  school_level text not null,
  topic text not null,
  question_bm text,
  question_en text,
  options jsonb not null default '[]'::jsonb,
  answer_key text,
  explanation_bm text,
  explanation_en text,
  difficulty text check (difficulty in ('easy','medium','hard','kbat')),
  curriculum_reference text,
  reviewed_by_teacher boolean default false,
  published boolean default false,
  created_at timestamptz default now()
);

create table if not exists public.learning_activity (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  question_id uuid references public.questions(id),
  subject_id uuid references public.subjects(id),
  is_correct boolean not null default false,
  xp_earned integer not null default 0 check (xp_earned >= 0),
  activity_type text not null default 'practice',
  created_at timestamptz default now()
);

create table if not exists public.competitions (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  competition_type text not null check (competition_type in ('campaign','tournament')),
  period_type text not null check (period_type in ('monthly','quarterly','yearly','custom')),
  subject_id uuid references public.subjects(id),
  school_level text,
  state text,
  ppd text,
  school_name text,
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  status text not null default 'draft' check (status in ('draft','registration','active','completed','cancelled')),
  rules jsonb not null default '{}'::jsonb,
  created_by uuid references public.profiles(id),
  created_at timestamptz default now(),
  check (ends_at > starts_at)
);

create table if not exists public.competition_entries (
  id uuid primary key default gen_random_uuid(),
  competition_id uuid not null references public.competitions(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  competition_xp integer not null default 0,
  score numeric(10,2) not null default 0,
  registered_at timestamptz default now(),
  unique (competition_id,user_id)
);

create table if not exists public.badges (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  name text not null,
  description text,
  icon text
);

create table if not exists public.user_badges (
  user_id uuid references public.profiles(id) on delete cascade,
  badge_id uuid references public.badges(id) on delete cascade,
  awarded_at timestamptz default now(),
  primary key (user_id,badge_id)
);

create index if not exists idx_activity_user_date on public.learning_activity(user_id,created_at desc);
create index if not exists idx_activity_subject_date on public.learning_activity(subject_id,created_at desc);
create index if not exists idx_competitions_dates on public.competitions(starts_at,ends_at);
create index if not exists idx_entries_competition_xp on public.competition_entries(competition_id,competition_xp desc);

alter table public.profiles enable row level security;
alter table public.learning_activity enable row level security;
alter table public.competition_entries enable row level security;
alter table public.user_badges enable row level security;
alter table public.questions enable row level security;
alter table public.competitions enable row level security;
alter table public.subjects enable row level security;
alter table public.badges enable row level security;

-- Baseline policies: users can read/update their own profile.
create policy "profile read own" on public.profiles for select to authenticated using (auth.uid() = id);
create policy "profile update own" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
create policy "activity read own" on public.learning_activity for select to authenticated using (auth.uid() = user_id);
create policy "activity insert own" on public.learning_activity for insert to authenticated with check (auth.uid() = user_id);
create policy "entries read own" on public.competition_entries for select to authenticated using (auth.uid() = user_id);
create policy "entries insert own" on public.competition_entries for insert to authenticated with check (auth.uid() = user_id);
create policy "badges read own" on public.user_badges for select to authenticated using (auth.uid() = user_id);
create policy "questions published read" on public.questions for select to authenticated using (published = true);
create policy "subjects read" on public.subjects for select to authenticated using (true);
create policy "competitions active read" on public.competitions for select to authenticated using (status in ('registration','active','completed'));
create policy "badges catalog read" on public.badges for select to authenticated using (true);

-- IMPORTANT:
-- Do not expose service_role keys or AI provider API keys in browser code.
-- Before production, add guardian-consent workflows, parent/teacher access policies,
-- server-side XP validation, admin role controls, and privacy/legal review.

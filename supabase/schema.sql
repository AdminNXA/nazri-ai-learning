-- NAZRIX AI LEARNING: initial production-oriented schema foundation
-- Apply to a NEW test Supabase project first. Do not run blindly on a live database.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  email text,
  phone text,
  role text not null default 'student' check (role in ('student','parent','teacher','admin')),
  state text,
  school_name text,
  current_level int check (current_level between 1 and 11),
  display_name text,
  created_at timestamptz not null default now()
);

create table if not exists public.subjects (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  name text not null,
  active boolean not null default true
);

create table if not exists public.levels (
  level_no int primary key check (level_no between 1 and 11),
  school_stage text not null check (school_stage in ('KSSR','KSSM')),
  school_year text not null
);

create table if not exists public.questions (
  id uuid primary key default gen_random_uuid(),
  subject_id uuid not null references public.subjects(id),
  level_no int not null references public.levels(level_no),
  topic text not null,
  module text,
  language text not null check (language in ('ms','en','bilingual')),
  question_text text not null,
  options jsonb not null,
  explanation text,
  difficulty text not null default 'medium' check (difficulty in ('easy','medium','hard')),
  source_note text,
  validation_status text not null default 'draft' check (validation_status in ('draft','reviewed','approved','rejected')),
  published boolean not null default false,
  created_at timestamptz not null default now()
);

-- Correct answers are separated from student-readable question rows.
create table if not exists public.question_answer_keys (
  question_id uuid primary key references public.questions(id) on delete cascade,
  correct_option int not null check (correct_option between 0 and 9),
  answer_explanation_private text
);

create table if not exists public.attempts (
  id uuid primary key default gen_random_uuid(),
  learner_id uuid not null references public.profiles(id) on delete cascade,
  subject_id uuid not null references public.subjects(id),
  level_no int not null references public.levels(level_no),
  score int not null check (score between 0 and 20),
  total int not null default 20 check (total = 20),
  passed boolean not null,
  completed_at timestamptz not null default now()
);

create table if not exists public.attempt_items (
  attempt_id uuid not null references public.attempts(id) on delete cascade,
  question_id uuid not null references public.questions(id),
  selected_option int,
  is_correct boolean not null,
  primary key (attempt_id, question_id)
);

create table if not exists public.progress (
  learner_id uuid not null references public.profiles(id) on delete cascade,
  subject_id uuid not null references public.subjects(id),
  unlocked_level int not null default 1 check (unlocked_level between 1 and 11),
  updated_at timestamptz not null default now(),
  primary key (learner_id, subject_id)
);

create table if not exists public.parent_child_links (
  id uuid primary key default gen_random_uuid(),
  parent_id uuid not null references public.profiles(id) on delete cascade,
  child_id uuid not null references public.profiles(id) on delete cascade,
  verification_status text not null default 'pending' check (verification_status in ('pending','verified','rejected')),
  created_at timestamptz not null default now(),
  unique(parent_id, child_id),
  check (parent_id <> child_id)
);

create table if not exists public.teacher_class_members (
  teacher_id uuid not null references public.profiles(id) on delete cascade,
  learner_id uuid not null references public.profiles(id) on delete cascade,
  class_label text,
  primary key (teacher_id, learner_id)
);

create table if not exists public.leaderboard_scores (
  learner_id uuid not null references public.profiles(id) on delete cascade,
  period_type text not null check (period_type in ('daily','weekly','monthly','yearly')),
  period_start date not null,
  points int not null default 0,
  primary key (learner_id, period_type, period_start)
);

alter table public.profiles enable row level security;
alter table public.subjects enable row level security;
alter table public.levels enable row level security;
alter table public.questions enable row level security;
alter table public.question_answer_keys enable row level security;
alter table public.attempts enable row level security;
alter table public.attempt_items enable row level security;
alter table public.progress enable row level security;
alter table public.parent_child_links enable row level security;
alter table public.teacher_class_members enable row level security;
alter table public.leaderboard_scores enable row level security;

-- Baseline policies. Additional parent/teacher/admin policies and RPCs are required before production.
create policy "profiles self read" on public.profiles for select to authenticated using (id = auth.uid());
create policy "profiles self update" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());
create policy "subjects readable" on public.subjects for select to authenticated using (active = true);
create policy "levels readable" on public.levels for select to authenticated using (true);
create policy "published questions safe fields" on public.questions for select to authenticated using (published = true and validation_status = 'approved');
create policy "attempts self read" on public.attempts for select to authenticated using (learner_id = auth.uid());
create policy "progress self read" on public.progress for select to authenticated using (learner_id = auth.uid());
create policy "parent links self read" on public.parent_child_links for select to authenticated using (parent_id = auth.uid() or child_id = auth.uid());
create policy "teacher assignments self read" on public.teacher_class_members for select to authenticated using (teacher_id = auth.uid());
create policy "leaderboard readable" on public.leaderboard_scores for select to authenticated using (true);

-- Deliberately no client policies on answer keys, attempt inserts, question publishing,
-- role changes or score writes. Add secure server-side RPC/Edge Functions and policies.
insert into public.levels(level_no,school_stage,school_year) values
(1,'KSSR','Darjah 1'),(2,'KSSR','Darjah 2'),(3,'KSSR','Darjah 3'),
(4,'KSSR','Darjah 4'),(5,'KSSR','Darjah 5'),(6,'KSSR','Darjah 6'),
(7,'KSSM','Tingkatan 1'),(8,'KSSM','Tingkatan 2'),(9,'KSSM','Tingkatan 3'),
(10,'KSSM','Tingkatan 4'),(11,'KSSM','Tingkatan 5')
on conflict(level_no) do nothing;

insert into public.subjects(code,name) values
('MAT','Mathematics'),('BM','Bahasa Melayu'),('ENG','English'),('SCI','Science'),
('SEJ','Sejarah'),('PI','Pendidikan Islam'),('PM','Pendidikan Moral')
on conflict(code) do nothing;

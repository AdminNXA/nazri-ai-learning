-- NAZRIX AI LEARNING
-- Mathematics Question Bank V1 migration
-- Safe additive migration: does not drop or replace existing profiles/auth data.
-- Run this in Supabase SQL Editor after the existing schema.sql has succeeded.

create extension if not exists pgcrypto;

-- Only users whose profile account_type is teacher or admin can manage questions.
create or replace function public.is_question_editor()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles p
    where p.id = auth.uid()
      and lower(coalesce(p.account_type, '')) in ('teacher', 'admin')
  );
$$;

grant execute on function public.is_question_editor() to authenticated;

create table if not exists public.math_questions (
  id uuid primary key default gen_random_uuid(),
  school_level text not null check (school_level in ('primary', 'secondary')),
  year_level integer not null check (
    (school_level = 'primary' and year_level between 1 and 6)
    or (school_level = 'secondary' and year_level between 1 and 5)
  ),
  subject text not null default 'Mathematics',
  topic text not null,
  subtopic text,
  difficulty text not null default 'medium'
    check (difficulty in ('easy', 'medium', 'hard')),
  question_type text not null default 'mcq'
    check (question_type in ('mcq')),
  question_text_ms text not null,
  question_text_en text not null,
  status text not null default 'draft'
    check (status in ('draft', 'pending_review', 'published', 'archived')),
  curriculum_reference text,
  source_note text,
  created_by uuid references auth.users(id) on delete set null,
  reviewed_by uuid references auth.users(id) on delete set null,
  reviewed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.math_question_options (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.math_questions(id) on delete cascade,
  option_order integer not null check (option_order between 1 and 4),
  option_text_ms text not null,
  option_text_en text not null,
  created_at timestamptz not null default now(),
  unique (question_id, option_order),
  unique (question_id, id)
);

-- Answer keys are separated from the student-readable question/options tables.
create table if not exists public.math_question_answer_keys (
  question_id uuid primary key references public.math_questions(id) on delete cascade,
  correct_option_id uuid not null,
  explanation_ms text not null,
  explanation_en text not null,
  updated_at timestamptz not null default now(),
  constraint math_question_answer_option_fk
    foreign key (question_id, correct_option_id)
    references public.math_question_options(question_id, id)
    on delete cascade
);

create table if not exists public.math_question_attempts (
  id uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.math_questions(id) on delete cascade,
  student_id uuid not null references auth.users(id) on delete cascade,
  selected_option_id uuid not null,
  is_correct boolean not null,
  attempted_at timestamptz not null default now(),
  constraint math_attempt_option_fk
    foreign key (question_id, selected_option_id)
    references public.math_question_options(question_id, id)
);

create index if not exists math_questions_browse_idx
  on public.math_questions (school_level, year_level, topic, difficulty, status);
create index if not exists math_attempts_student_idx
  on public.math_question_attempts (student_id, attempted_at desc);
create index if not exists math_options_question_idx
  on public.math_question_options (question_id, option_order);

alter table public.math_questions enable row level security;
alter table public.math_question_options enable row level security;
alter table public.math_question_answer_keys enable row level security;
alter table public.math_question_attempts enable row level security;

-- Recreate policies safely if this migration is run again.
drop policy if exists "Published maths questions readable by signed-in users" on public.math_questions;
create policy "Published maths questions readable by signed-in users"
on public.math_questions for select to authenticated
using (status = 'published' or public.is_question_editor());

drop policy if exists "Question editors manage maths questions" on public.math_questions;
create policy "Question editors manage maths questions"
on public.math_questions for all to authenticated
using (public.is_question_editor())
with check (public.is_question_editor());

drop policy if exists "Published maths options readable by signed-in users" on public.math_question_options;
create policy "Published maths options readable by signed-in users"
on public.math_question_options for select to authenticated
using (
  public.is_question_editor()
  or exists (
    select 1 from public.math_questions q
    where q.id = question_id and q.status = 'published'
  )
);

drop policy if exists "Question editors manage maths options" on public.math_question_options;
create policy "Question editors manage maths options"
on public.math_question_options for all to authenticated
using (public.is_question_editor())
with check (public.is_question_editor());

drop policy if exists "Only editors can access maths answer keys" on public.math_question_answer_keys;
create policy "Only editors can access maths answer keys"
on public.math_question_answer_keys for all to authenticated
using (public.is_question_editor())
with check (public.is_question_editor());

drop policy if exists "Students read their own maths attempts" on public.math_question_attempts;
create policy "Students read their own maths attempts"
on public.math_question_attempts for select to authenticated
using (student_id = auth.uid() or public.is_question_editor());

grant select, insert, update, delete on public.math_questions to authenticated;
grant select, insert, update, delete on public.math_question_options to authenticated;
grant select, insert, update, delete on public.math_question_answer_keys to authenticated;
grant select on public.math_question_attempts to authenticated;

-- Students submit an option through this function. The correct answer stays server-side.
create or replace function public.submit_math_answer(
  p_question_id uuid,
  p_selected_option_id uuid
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_student_id uuid;
  v_status text;
  v_option_question_id uuid;
  v_correct_option_id uuid;
  v_is_correct boolean;
  v_explanation_ms text;
  v_explanation_en text;
begin
  v_student_id := auth.uid();

  if v_student_id is null then
    raise exception 'You must be signed in to submit an answer.';
  end if;

  select q.status
    into v_status
  from public.math_questions q
  where q.id = p_question_id;

  if v_status is distinct from 'published' then
    raise exception 'This question is not available.';
  end if;

  select o.question_id
    into v_option_question_id
  from public.math_question_options o
  where o.id = p_selected_option_id;

  if v_option_question_id is distinct from p_question_id then
    raise exception 'Selected option does not belong to this question.';
  end if;

  select k.correct_option_id, k.explanation_ms, k.explanation_en
    into v_correct_option_id, v_explanation_ms, v_explanation_en
  from public.math_question_answer_keys k
  where k.question_id = p_question_id;

  if v_correct_option_id is null then
    raise exception 'Answer key is not available for this question.';
  end if;

  v_is_correct := (p_selected_option_id = v_correct_option_id);

  insert into public.math_question_attempts (
    question_id, student_id, selected_option_id, is_correct
  ) values (
    p_question_id, v_student_id, p_selected_option_id, v_is_correct
  );

  return jsonb_build_object(
    'is_correct', v_is_correct,
    'explanation_ms', v_explanation_ms,
    'explanation_en', v_explanation_en
  );
end;
$$;

revoke all on function public.submit_math_answer(uuid, uuid) from public;
grant execute on function public.submit_math_answer(uuid, uuid) to authenticated;

-- Helpful table descriptions for the Supabase dashboard.
comment on table public.math_questions is
  'NAZRIX Mathematics question bank. Only published questions are visible to students.';
comment on table public.math_question_options is
  'Answer choices. Correct choice is not exposed in this table.';
comment on table public.math_question_answer_keys is
  'Restricted answer keys and bilingual explanations; teacher/admin only.';
comment on table public.math_question_attempts is
  'Student answer history. Correctness is calculated by submit_math_answer on the server.';

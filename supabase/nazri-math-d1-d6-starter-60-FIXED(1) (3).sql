-- NAZRIX AI LEARNING — Mathematics Question Bank starter batch
-- 60 bilingual MCQ drafts: 10 each for Darjah 1–6.
-- All questions are pending_review and NOT visible to students until reviewed/published.
-- Teacher/admin must verify against the current KPM DSKP before publication.
begin;

-- Darjah 1, question 1
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '8aa04c0c-9ef1-4c8b-b003-a7d32071432a'::uuid, 'primary', 1, 'Mathematics', 'Nombor hingga 100', 'easy', 'mcq',
    'Berapakah 7 + 5?', 'What is 7 + 5?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '10', '10'),
    (2, '11', '11'),
    (3, '12', '12'),
    (4, '13', '13')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '7 + 5 = 12.', '7 + 5 = 12.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 2
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'f8c9562f-e4be-4c04-b5e1-ba5afac2254e'::uuid, 'primary', 1, 'Mathematics', 'Nombor hingga 100', 'easy', 'mcq',
    'Apakah nombor selepas 39?', 'What number comes after 39?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '38', '38'),
    (2, '39', '39'),
    (3, '40', '40'),
    (4, '41', '41')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Nombor selepas 39 ialah 40.', 'The number after 39 is 40.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 3
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'ad1d80e3-2c22-4d1c-8ec7-a53e28650b4e'::uuid, 'primary', 1, 'Mathematics', 'Tambah dan tolak', 'easy', 'mcq',
    'Ali ada 9 biji guli. Dia mendapat 3 lagi. Berapa biji guli semuanya?', 'Ali has 9 marbles. He gets 3 more. How many marbles does he have altogether?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '11', '11'),
    (2, '12', '12'),
    (3, '13', '13'),
    (4, '14', '14')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '9 + 3 = 12 biji guli.', '9 + 3 = 12 marbles.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 4
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '880eeff6-16ad-4199-8021-e3d75e6626a7'::uuid, 'primary', 1, 'Mathematics', 'Tambah dan tolak', 'easy', 'mcq',
    'Berapakah 15 − 4?', 'What is 15 − 4?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '9', '9'),
    (2, '10', '10'),
    (3, '11', '11'),
    (4, '12', '12')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '15 − 4 = 11.', '15 − 4 = 11.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 5
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'b9eabd4f-33d7-4349-9631-21f0d5abbbdc'::uuid, 'primary', 1, 'Mathematics', 'Nilai tempat', 'easy', 'mcq',
    'Dalam nombor 46, digit 4 mewakili berapa puluh?', 'In the number 46, how many tens does the digit 4 represent?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '4', '4'),
    (2, '6', '6'),
    (3, '40', '40'),
    (4, '46', '46')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Digit 4 berada pada nilai tempat puluh, jadi nilainya 40.', 'The digit 4 is in the tens place, so its value is 40.'
from new_options
where new_options.option_order = 1
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 6
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'e6a3ed27-37b0-4dc9-a364-dc53c6832d04'::uuid, 'primary', 1, 'Mathematics', 'Bentuk', 'easy', 'mcq',
    'Bentuk manakah mempunyai 3 sisi?', 'Which shape has 3 sides?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, 'Bulatan / Circle', 'Circle'),
    (2, 'Segi tiga / Triangle', 'Triangle'),
    (3, 'Segi empat sama / Square', 'Square'),
    (4, 'Segi empat tepat / Rectangle', 'Rectangle')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Segi tiga mempunyai 3 sisi.', 'A triangle has 3 sides.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 7
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'ce3e3c40-9c1b-42fd-a6ec-932e1e1b28f1'::uuid, 'primary', 1, 'Mathematics', 'Wang', 'easy', 'mcq',
    'Berapa sen semuanya jika ada 20 sen dan 10 sen?', 'How many sen are there altogether in 20 sen and 10 sen?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '20', '20'),
    (2, '25', '25'),
    (3, '30', '30'),
    (4, '40', '40')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '20 + 10 = 30 sen.', '20 + 10 = 30 sen.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 8
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'b1498b5c-b772-428e-93b9-2d7db82405ca'::uuid, 'primary', 1, 'Mathematics', 'Masa', 'easy', 'mcq',
    'Jarum minit berada pada 12 dan jarum jam pada 3. Pukul berapa?', 'The minute hand is at 12 and the hour hand is at 3. What time is it?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '2:00', '2:00'),
    (2, '3:00', '3:00'),
    (3, '4:00', '4:00'),
    (4, '12:03', '12:03')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Jarum minit pada 12 menunjukkan tepat; jarum jam pada 3 ialah pukul 3:00.', 'The minute hand at 12 means exactly; the hour hand at 3 means 3:00.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 9
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '89f0516f-404f-4256-95f6-250d8ab6d162'::uuid, 'primary', 1, 'Mathematics', 'Panjang', 'easy', 'mcq',
    'Unit manakah sesuai untuk mengukur panjang pensel?', 'Which unit is suitable for measuring the length of a pencil?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, 'Sentimeter / Centimetre', 'Centimetre'),
    (2, 'Kilogram', 'Kilogram'),
    (3, 'Liter', 'Litre'),
    (4, 'Jam / Hour', 'Hour')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Panjang pensel sesuai diukur dalam sentimeter.', 'A pencil''s length is suitably measured in centimetres.'
from new_options
where new_options.option_order = 1
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 1, question 10
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '42f3b38b-d723-4405-8e57-544c85f0f7e4'::uuid, 'primary', 1, 'Mathematics', 'Pola nombor', 'medium', 'mcq',
    'Lengkapkan pola: 2, 4, 6, __', 'Complete the pattern: 2, 4, 6, __', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '7', '7'),
    (2, '8', '8'),
    (3, '9', '9'),
    (4, '10', '10')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Pola bertambah 2 setiap kali. 6 + 2 = 8.', 'The pattern increases by 2 each time. 6 + 2 = 8.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 11
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '22e7a8d9-f914-4e95-b1e1-1748e27f7897'::uuid, 'primary', 2, 'Mathematics', 'Nombor hingga 1,000', 'easy', 'mcq',
    'Apakah nilai digit 5 dalam nombor 352?', 'What is the value of the digit 5 in 352?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '5', '5'),
    (2, '50', '50'),
    (3, '300', '300'),
    (4, '500', '500')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Digit 5 berada pada tempat puluh, jadi nilainya 50.', 'The digit 5 is in the tens place, so its value is 50.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 12
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '793a4133-a257-4b16-96d9-b82b45dde72c'::uuid, 'primary', 2, 'Mathematics', 'Tambah', 'easy', 'mcq',
    'Berapakah 126 + 23?', 'What is 126 + 23?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '139', '139'),
    (2, '149', '149'),
    (3, '159', '159'),
    (4, '169', '169')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '126 + 23 = 149.', '126 + 23 = 149.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 13
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '25bfd4d5-6e40-4e2f-afb1-da2cb8b930f5'::uuid, 'primary', 2, 'Mathematics', 'Tolak', 'easy', 'mcq',
    'Berapakah 200 − 65?', 'What is 200 − 65?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '125', '125'),
    (2, '135', '135'),
    (3, '145', '145'),
    (4, '155', '155')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '200 − 65 = 135.', '200 − 65 = 135.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 14
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '7dcde5f8-ff89-4ad6-95fe-4ccfa40ce4f5'::uuid, 'primary', 2, 'Mathematics', 'Darab', 'easy', 'mcq',
    'Berapakah 4 × 3?', 'What is 4 × 3?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '7', '7'),
    (2, '10', '10'),
    (3, '12', '12'),
    (4, '14', '14')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '4 kumpulan 3 ialah 3 + 3 + 3 + 3 = 12.', '4 groups of 3 make 3 + 3 + 3 + 3 = 12.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 15
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'e94220a9-a305-4559-a5e7-8ec0f79b6d53'::uuid, 'primary', 2, 'Mathematics', 'Bahagi', 'easy', 'mcq',
    '12 biji gula-gula dibahagi sama rata kepada 3 orang. Setiap orang mendapat berapa?', '12 sweets are shared equally among 3 people. How many does each person get?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '3', '3'),
    (2, '4', '4'),
    (3, '5', '5'),
    (4, '6', '6')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '12 ÷ 3 = 4.', '12 ÷ 3 = 4.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 16
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '4a46420c-3af8-43ba-8e26-ac67ff257607'::uuid, 'primary', 2, 'Mathematics', 'Pecahan', 'easy', 'mcq',
    'Satu daripada dua bahagian sama besar ditulis sebagai pecahan apa?', 'One of two equal parts is written as which fraction?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '1/3', '1/3'),
    (2, '1/2', '1/2'),
    (3, '2/1', '2/1'),
    (4, '2/3', '2/3')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Satu daripada dua bahagian sama besar ialah 1/2.', 'One out of two equal parts is 1/2.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 17
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'a90a3165-4d33-4f48-89d5-7712807a4d20'::uuid, 'primary', 2, 'Mathematics', 'Wang', 'easy', 'mcq',
    'RM2 bersamaan berapa sen?', 'RM2 is equal to how many sen?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '20', '20'),
    (2, '100', '100'),
    (3, '200', '200'),
    (4, '2,000', '2,000')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'RM1 = 100 sen, maka RM2 = 200 sen.', 'RM1 = 100 sen, so RM2 = 200 sen.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 18
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '904a0787-39b6-4682-814b-d8cd3df7c37a'::uuid, 'primary', 2, 'Mathematics', 'Masa', 'easy', 'mcq',
    'Berapa minit dalam 1 jam?', 'How many minutes are there in 1 hour?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '30', '30'),
    (2, '45', '45'),
    (3, '60', '60'),
    (4, '100', '100')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '1 jam bersamaan 60 minit.', '1 hour equals 60 minutes.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 19
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'fc8f84d0-76a5-4571-a089-71a7eb8027e3'::uuid, 'primary', 2, 'Mathematics', 'Bentuk 2D', 'easy', 'mcq',
    'Berapakah bilangan sisi sebuah segi empat sama?', 'How many sides does a square have?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '3', '3'),
    (2, '4', '4'),
    (3, '5', '5'),
    (4, '6', '6')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Segi empat sama mempunyai 4 sisi sama panjang.', 'A square has 4 equal sides.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 2, question 20
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '9984e7f7-c48f-4f8c-b6b3-8c0b12177cb3'::uuid, 'primary', 2, 'Mathematics', 'Panjang', 'medium', 'mcq',
    'Panjang reben ialah 35 cm. Reben dipotong 10 cm. Berapa cm yang tinggal?', 'A ribbon is 35 cm long. 10 cm is cut off. How many centimetres remain?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '15', '15'),
    (2, '20', '20'),
    (3, '25', '25'),
    (4, '30', '30')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '35 − 10 = 25 cm.', '35 − 10 = 25 cm.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 21
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '3c5ac328-557b-4443-98dd-c4921ef5a8b7'::uuid, 'primary', 3, 'Mathematics', 'Nombor hingga 10,000', 'easy', 'mcq',
    'Apakah nilai digit 7 dalam nombor 7,245?', 'What is the value of the digit 7 in 7,245?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '7', '7'),
    (2, '70', '70'),
    (3, '700', '700'),
    (4, '7,000', '7,000')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Digit 7 berada pada tempat ribu, jadi nilainya 7,000.', 'The digit 7 is in the thousands place, so its value is 7,000.'
from new_options
where new_options.option_order = 4
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 22
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '4802fb89-0596-45b8-9639-31b023a9c5e2'::uuid, 'primary', 3, 'Mathematics', 'Tambah dan tolak', 'easy', 'mcq',
    'Berapakah 345 + 128?', 'What is 345 + 128?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '463', '463'),
    (2, '473', '473'),
    (3, '483', '483'),
    (4, '493', '493')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '345 + 128 = 473.', '345 + 128 = 473.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 23
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '3bc631e8-64fd-4f29-b1e0-919f6c76d8cf'::uuid, 'primary', 3, 'Mathematics', 'Darab', 'easy', 'mcq',
    'Berapakah 7 × 8?', 'What is 7 × 8?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '48', '48'),
    (2, '54', '54'),
    (3, '56', '56'),
    (4, '64', '64')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '7 × 8 = 56.', '7 × 8 = 56.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 24
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'c5e36c31-3b0f-4af1-ac0e-745661dc9789'::uuid, 'primary', 3, 'Mathematics', 'Bahagi', 'easy', 'mcq',
    'Berapakah 72 ÷ 9?', 'What is 72 ÷ 9?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '6', '6'),
    (2, '7', '7'),
    (3, '8', '8'),
    (4, '9', '9')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '9 × 8 = 72, jadi 72 ÷ 9 = 8.', '9 × 8 = 72, so 72 ÷ 9 = 8.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 25
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '77311e9c-1ddd-4ee4-89c9-fa854de17317'::uuid, 'primary', 3, 'Mathematics', 'Pecahan', 'medium', 'mcq',
    'Berapakah 1/4 daripada 20?', 'What is 1/4 of 20?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '4', '4'),
    (2, '5', '5'),
    (3, '6', '6'),
    (4, '10', '10')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '20 ÷ 4 = 5.', '20 ÷ 4 = 5.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 26
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '8ea70731-127e-4b25-80fb-1a7c0fb66eda'::uuid, 'primary', 3, 'Mathematics', 'Perpuluhan', 'easy', 'mcq',
    'Apakah nilai digit 6 dalam 2.6?', 'What is the value of the digit 6 in 2.6?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '6', '6'),
    (2, '0.6', '0.6'),
    (3, '0.06', '0.06'),
    (4, '60', '60')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Digit pertama selepas titik perpuluhan mewakili persepuluh; nilainya 0.6.', 'The first digit after the decimal point represents tenths; its value is 0.6.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 27
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'c9b12ee8-9810-4547-ad56-97f6904772a5'::uuid, 'primary', 3, 'Mathematics', 'Wang', 'medium', 'mcq',
    'Siti membeli buku RM4.50 dan pensel RM1.20. Berapakah jumlah harga?', 'Siti buys a book for RM4.50 and a pencil for RM1.20. What is the total cost?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, 'RM5.50', 'RM5.50'),
    (2, 'RM5.70', 'RM5.70'),
    (3, 'RM5.80', 'RM5.80'),
    (4, 'RM6.20', 'RM6.20')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'RM4.50 + RM1.20 = RM5.70.', 'RM4.50 + RM1.20 = RM5.70.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 28
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '82f8473b-a327-4d60-abd2-c9d92c055720'::uuid, 'primary', 3, 'Mathematics', 'Masa', 'easy', 'mcq',
    'Satu jam selepas 2:30 petang ialah pukul berapa?', 'What time is one hour after 2:30 p.m.?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '2:00 p.m.', '2:00 p.m.'),
    (2, '3:00 p.m.', '3:00 p.m.'),
    (3, '3:30 p.m.', '3:30 p.m.'),
    (4, '4:30 p.m.', '4:30 p.m.')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '2:30 petang + 1 jam = 3:30 petang.', '2:30 p.m. + 1 hour = 3:30 p.m.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 29
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'e5b66b04-9625-4a29-8d54-2bfc45466a23'::uuid, 'primary', 3, 'Mathematics', 'Perimeter', 'medium', 'mcq',
    'Sebuah segi empat sama mempunyai sisi 5 cm. Berapakah perimeter?', 'A square has sides of 5 cm. What is its perimeter?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '10 cm', '10 cm'),
    (2, '15 cm', '15 cm'),
    (3, '20 cm', '20 cm'),
    (4, '25 cm', '25 cm')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Perimeter = 4 × 5 cm = 20 cm.', 'Perimeter = 4 × 5 cm = 20 cm.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 3, question 30
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '9f8a62e4-5a75-4bed-ba75-c6bc3220e6a5'::uuid, 'primary', 3, 'Mathematics', 'Data', 'easy', 'mcq',
    'Data bilangan buku: Ali 3, Mei 5, Ravi 2. Siapakah mempunyai buku paling banyak?', 'Book counts: Ali 3, Mei 5, Ravi 2. Who has the most books?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, 'Ali', 'Ali'),
    (2, 'Mei', 'Mei'),
    (3, 'Ravi', 'Ravi'),
    (4, 'Sama banyak / Equal', 'Equal')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '5 ialah bilangan paling besar, jadi Mei mempunyai buku paling banyak.', '5 is the greatest number, so Mei has the most books.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 31
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'd9176f05-e3e7-4bbf-938e-735e1bfe0178'::uuid, 'primary', 4, 'Mathematics', 'Nombor bulat', 'easy', 'mcq',
    'Bundarkan 4,672 kepada ratus yang terdekat.', 'Round 4,672 to the nearest hundred.', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '4,600', '4,600'),
    (2, '4,700', '4,700'),
    (3, '4,670', '4,670'),
    (4, '5,000', '5,000')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Digit puluh ialah 7. Oleh sebab 7 melebihi 5, 4,672 dibundarkan kepada 4,700.', 'The tens digit is 7. Since 7 is 5 or more, 4,672 rounds to 4,700.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 32
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '96ec8148-fe70-4ba7-8526-58afe6356b74'::uuid, 'primary', 4, 'Mathematics', 'Operasi bergabung', 'medium', 'mcq',
    'Berapakah 24 + 6 × 3?', 'What is 24 + 6 × 3?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '42', '42'),
    (2, '90', '90'),
    (3, '72', '72'),
    (4, '30', '30')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Darab dahulu: 6 × 3 = 18. Kemudian 24 + 18 = 42.', 'Multiply first: 6 × 3 = 18. Then 24 + 18 = 42.'
from new_options
where new_options.option_order = 1
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 33
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'df86ab91-cdbc-4a24-b50b-694348562a54'::uuid, 'primary', 4, 'Mathematics', 'Pecahan', 'medium', 'mcq',
    'Berapakah 2/5 daripada 30?', 'What is 2/5 of 30?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '6', '6'),
    (2, '10', '10'),
    (3, '12', '12'),
    (4, '15', '15')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '30 ÷ 5 = 6, kemudian 6 × 2 = 12.', '30 ÷ 5 = 6, then 6 × 2 = 12.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 34
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'c7a97221-dbc0-47eb-b59b-b1c7dd608ce9'::uuid, 'primary', 4, 'Mathematics', 'Perpuluhan', 'easy', 'mcq',
    'Berapakah 3.4 + 2.5?', 'What is 3.4 + 2.5?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '5.7', '5.7'),
    (2, '5.8', '5.8'),
    (3, '5.9', '5.9'),
    (4, '6.0', '6.0')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '3.4 + 2.5 = 5.9.', '3.4 + 2.5 = 5.9.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 35
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'eefc1282-71cc-4241-9f7f-2051ab933a18'::uuid, 'primary', 4, 'Mathematics', 'Wang', 'medium', 'mcq',
    'Harga sebuah beg RM48. Diskaun RM8 diberikan. Berapakah harga selepas diskaun?', 'A bag costs RM48. A discount of RM8 is given. What is the price after the discount?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, 'RM36', 'RM36'),
    (2, 'RM38', 'RM38'),
    (3, 'RM40', 'RM40'),
    (4, 'RM42', 'RM42')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'RM48 − RM8 = RM40.', 'RM48 − RM8 = RM40.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 36
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '3b6731a8-7001-4afb-be9c-f109c9b697c7'::uuid, 'primary', 4, 'Mathematics', 'Panjang', 'easy', 'mcq',
    '3 m bersamaan berapa cm?', '3 m is equal to how many cm?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '30', '30'),
    (2, '100', '100'),
    (3, '300', '300'),
    (4, '3,000', '3,000')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '1 m = 100 cm, jadi 3 m = 300 cm.', '1 m = 100 cm, so 3 m = 300 cm.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 37
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '919ce2fb-d327-43c4-9a0f-0eb15606f0ef'::uuid, 'primary', 4, 'Mathematics', 'Perimeter', 'medium', 'mcq',
    'Panjang segi empat tepat ialah 8 cm dan lebarnya 3 cm. Cari perimeter.', 'A rectangle is 8 cm long and 3 cm wide. Find its perimeter.', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '11 cm', '11 cm'),
    (2, '16 cm', '16 cm'),
    (3, '22 cm', '22 cm'),
    (4, '24 cm', '24 cm')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Perimeter = 2 × (8 + 3) = 22 cm.', 'Perimeter = 2 × (8 + 3) = 22 cm.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 38
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'fff05683-6f3f-4b8f-a845-44e45080209d'::uuid, 'primary', 4, 'Mathematics', 'Sudut', 'easy', 'mcq',
    'Sudut tegak mempunyai berapa darjah?', 'How many degrees are in a right angle?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '45°', '45°'),
    (2, '60°', '60°'),
    (3, '90°', '90°'),
    (4, '180°', '180°')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Sudut tegak ialah 90°.', 'A right angle is 90°.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 39
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'a2f95c59-c9be-45c5-874c-32e12d23bd9a'::uuid, 'primary', 4, 'Mathematics', 'Masa', 'medium', 'mcq',
    'Tempoh dari 9:15 pagi hingga 10:00 pagi ialah berapa minit?', 'How many minutes are there from 9:15 a.m. to 10:00 a.m.?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '30', '30'),
    (2, '40', '40'),
    (3, '45', '45'),
    (4, '50', '50')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Dari 9:15 ke 10:00 ialah 45 minit.', 'From 9:15 to 10:00 is 45 minutes.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 4, question 40
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '271c475e-a9f0-4202-ba4d-e9a4fd72b75b'::uuid, 'primary', 4, 'Mathematics', 'Data', 'medium', 'mcq',
    'Empat murid mendapat 6, 8, 8 dan 10 markah. Berapakah jumlah markah?', 'Four pupils score 6, 8, 8 and 10 marks. What is the total score?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '30', '30'),
    (2, '32', '32'),
    (3, '34', '34'),
    (4, '36', '36')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '6 + 8 + 8 + 10 = 32.', '6 + 8 + 8 + 10 = 32.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 41
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '4e630f68-7891-4514-90cb-3af6c53979bb'::uuid, 'primary', 5, 'Mathematics', 'Nombor bulat', 'medium', 'mcq',
    'Apakah nilai digit 8 dalam 583,214?', 'What is the value of the digit 8 in 583,214?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '8,000', '8,000'),
    (2, '80,000', '80,000'),
    (3, '800', '800'),
    (4, '800,000', '800,000')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Digit 8 berada pada tempat puluh ribu, jadi nilainya 80,000.', 'The digit 8 is in the ten-thousands place, so its value is 80,000.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 42
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'a7f0ad50-d3a1-4393-8fbb-b2fbd6b2dda5'::uuid, 'primary', 5, 'Mathematics', 'Operasi bergabung', 'medium', 'mcq',
    'Berapakah (36 ÷ 4) + 7 × 2?', 'What is (36 ÷ 4) + 7 × 2?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '16', '16'),
    (2, '18', '18'),
    (3, '23', '23'),
    (4, '32', '32')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Dalam kurungan: 36 ÷ 4 = 9. Darab: 7 × 2 = 14. Jumlah = 23.', 'In brackets: 36 ÷ 4 = 9. Multiply: 7 × 2 = 14. Total = 23.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 43
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '5030cbb6-4788-4990-8da5-e6d190ea281a'::uuid, 'primary', 5, 'Mathematics', 'Pecahan', 'medium', 'mcq',
    'Berapakah 3/4 + 1/8?', 'What is 3/4 + 1/8?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '4/12', '4/12'),
    (2, '5/8', '5/8'),
    (3, '7/8', '7/8'),
    (4, '1', '1')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '3/4 = 6/8. Maka 6/8 + 1/8 = 7/8.', '3/4 = 6/8. Therefore 6/8 + 1/8 = 7/8.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 44
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'd790d6dc-323b-41b7-b713-a5c28b29bb12'::uuid, 'primary', 5, 'Mathematics', 'Perpuluhan', 'medium', 'mcq',
    'Berapakah 4.75 − 1.8?', 'What is 4.75 − 1.8?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '2.85', '2.85'),
    (2, '2.95', '2.95'),
    (3, '3.05', '3.05'),
    (4, '3.15', '3.15')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Tulis 1.8 sebagai 1.80. 4.75 − 1.80 = 2.95.', 'Write 1.8 as 1.80. 4.75 − 1.80 = 2.95.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 45
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'b8c69c6f-654f-4058-af69-bf933860a5a7'::uuid, 'primary', 5, 'Mathematics', 'Peratus', 'easy', 'mcq',
    '25% bersamaan pecahan yang manakah?', 'Which fraction is equal to 25%?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '1/2', '1/2'),
    (2, '1/3', '1/3'),
    (3, '1/4', '1/4'),
    (4, '3/4', '3/4')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '25% = 25/100 = 1/4.', '25% = 25/100 = 1/4.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 46
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '38160b55-0c8d-49cf-a7be-73c46d2f223d'::uuid, 'primary', 5, 'Mathematics', 'Wang', 'medium', 'mcq',
    'Harga asal kasut RM120. Diskaun 10% diberikan. Berapakah harga selepas diskaun?', 'Shoes originally cost RM120. A 10% discount is given. What is the price after the discount?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, 'RM10', 'RM10'),
    (2, 'RM108', 'RM108'),
    (3, 'RM110', 'RM110'),
    (4, 'RM112', 'RM112')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '10% daripada RM120 ialah RM12. RM120 − RM12 = RM108.', '10% of RM120 is RM12. RM120 − RM12 = RM108.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 47
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'c1a6d3bc-ec02-4b0e-a58f-1eeb04ced2e2'::uuid, 'primary', 5, 'Mathematics', 'Isi padu', 'medium', 'mcq',
    'Sebuah kuboid berukuran 4 cm × 3 cm × 2 cm. Cari isi padu.', 'A cuboid measures 4 cm × 3 cm × 2 cm. Find its volume.', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '9 cm³', '9 cm³'),
    (2, '12 cm³', '12 cm³'),
    (3, '24 cm³', '24 cm³'),
    (4, '30 cm³', '30 cm³')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Isi padu = 4 × 3 × 2 = 24 cm³.', 'Volume = 4 × 3 × 2 = 24 cm³.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 48
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '92c39f74-0953-4ef1-b047-18bbf0f5c470'::uuid, 'primary', 5, 'Mathematics', 'Koordinat', 'easy', 'mcq',
    'Dalam pasangan tertib (3, 5), apakah koordinat-x?', 'In the ordered pair (3, 5), what is the x-coordinate?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '3', '3'),
    (2, '5', '5'),
    (3, '8', '8'),
    (4, '15', '15')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Koordinat-x ialah nombor pertama, iaitu 3.', 'The x-coordinate is the first number, which is 3.'
from new_options
where new_options.option_order = 1
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 49
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'd8a942d3-1e3f-4d30-947f-c8a60e310495'::uuid, 'primary', 5, 'Mathematics', 'Masa', 'medium', 'mcq',
    'Sebuah bas bertolak 8:40 pagi dan tiba 10:05 pagi. Berapa lamakah perjalanan?', 'A bus leaves at 8:40 a.m. and arrives at 10:05 a.m. How long is the journey?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '1 jam 15 minit', '1 hour 15 minutes'),
    (2, '1 jam 25 minit', '1 hour 25 minutes'),
    (3, '1 jam 35 minit', '1 hour 35 minutes'),
    (4, '2 jam 5 minit', '2 hours 5 minutes')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '8:40 hingga 9:40 ialah 1 jam; 9:40 hingga 10:05 ialah 25 minit. Jumlah 1 jam 25 minit.', '8:40 to 9:40 is 1 hour; 9:40 to 10:05 is 25 minutes. Total: 1 hour 25 minutes.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 5, question 50
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'e272cf42-9dd3-4b29-b2b8-21c6df2b4a96'::uuid, 'primary', 5, 'Mathematics', 'Purata', 'medium', 'mcq',
    'Cari min bagi 4, 6 dan 8.', 'Find the mean of 4, 6 and 8.', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '5', '5'),
    (2, '6', '6'),
    (3, '7', '7'),
    (4, '8', '8')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Min = (4 + 6 + 8) ÷ 3 = 18 ÷ 3 = 6.', 'Mean = (4 + 6 + 8) ÷ 3 = 18 ÷ 3 = 6.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 51
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '0b43d300-4392-4567-8fc9-53d31a5df8f3'::uuid, 'primary', 6, 'Mathematics', 'Nombor bulat', 'medium', 'mcq',
    'Bundarkan 786,451 kepada puluh ribu yang terdekat.', 'Round 786,451 to the nearest ten thousand.', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '780,000', '780,000'),
    (2, '786,000', '786,000'),
    (3, '790,000', '790,000'),
    (4, '800,000', '800,000')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Digit ribu ialah 6. Oleh sebab 6 melebihi 5, 786,451 dibundarkan kepada 790,000.', 'The thousands digit is 6. Since 6 is 5 or more, 786,451 rounds to 790,000.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 52
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '518613b1-8daf-4a72-a4d2-fae82c001a8e'::uuid, 'primary', 6, 'Mathematics', 'Nisbah', 'medium', 'mcq',
    'Nisbah guli merah kepada biru ialah 2:3. Jika terdapat 10 guli merah, berapa guli biru?', 'The ratio of red to blue marbles is 2:3. If there are 10 red marbles, how many blue marbles are there?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '12', '12'),
    (2, '15', '15'),
    (3, '18', '18'),
    (4, '20', '20')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '2 bahagian menjadi 10, jadi 1 bahagian = 5. Biru = 3 × 5 = 15.', '2 parts make 10, so 1 part = 5. Blue = 3 × 5 = 15.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 53
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '6ea95ccb-879b-4d43-83eb-db66bda49e55'::uuid, 'primary', 6, 'Mathematics', 'Pecahan', 'medium', 'mcq',
    'Berapakah 2/3 daripada 45?', 'What is 2/3 of 45?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '15', '15'),
    (2, '20', '20'),
    (3, '30', '30'),
    (4, '35', '35')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '45 ÷ 3 = 15, kemudian 15 × 2 = 30.', '45 ÷ 3 = 15, then 15 × 2 = 30.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 54
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'e1aee118-c55c-4fbc-8f13-c1127da8bae6'::uuid, 'primary', 6, 'Mathematics', 'Peratus', 'medium', 'mcq',
    'Berapakah 15% daripada 200?', 'What is 15% of 200?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '15', '15'),
    (2, '20', '20'),
    (3, '30', '30'),
    (4, '40', '40')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '10% daripada 200 ialah 20 dan 5% ialah 10. Jumlah = 30.', '10% of 200 is 20 and 5% is 10. Total = 30.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 55
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '2c26499f-4d61-4adc-80c5-721e46f6f616'::uuid, 'primary', 6, 'Mathematics', 'Perpuluhan', 'medium', 'mcq',
    'Berapakah 2.4 × 0.5?', 'What is 2.4 × 0.5?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '0.12', '0.12'),
    (2, '1.2', '1.2'),
    (3, '1.4', '1.4'),
    (4, '2.9', '2.9')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '0.5 ialah setengah. Setengah daripada 2.4 ialah 1.2.', '0.5 is one half. Half of 2.4 is 1.2.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 56
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '16362a6d-eb1a-4137-8af8-c84fde9ef64e'::uuid, 'primary', 6, 'Mathematics', 'Wang', 'medium', 'mcq',
    'RM500 disimpan dengan faedah mudah 4% setahun selama 1 tahun. Berapakah faedah?', 'RM500 is saved at 4% simple interest for 1 year. What is the interest?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, 'RM4', 'RM4'),
    (2, 'RM20', 'RM20'),
    (3, 'RM40', 'RM40'),
    (4, 'RM50', 'RM50')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Faedah = RM500 × 4/100 × 1 = RM20.', 'Interest = RM500 × 4/100 × 1 = RM20.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 57
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '480d0dc6-7966-4f1b-b387-f6a2cf6eac08'::uuid, 'primary', 6, 'Mathematics', 'Isi padu', 'medium', 'mcq',
    'Sebuah kuboid berukuran 8 cm × 5 cm × 3 cm. Berapakah isi padu?', 'A cuboid measures 8 cm × 5 cm × 3 cm. What is its volume?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '40 cm³', '40 cm³'),
    (2, '80 cm³', '80 cm³'),
    (3, '120 cm³', '120 cm³'),
    (4, '160 cm³', '160 cm³')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Isi padu = panjang × lebar × tinggi = 8 × 5 × 3 = 120 cm³.', 'Volume = length × width × height = 8 × 5 × 3 = 120 cm³.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 58
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '659d7edb-da7f-4aca-8d83-0e19aefe988a'::uuid, 'primary', 6, 'Mathematics', 'Koordinat', 'medium', 'mcq',
    'Titik A ialah (2, 4). Jika digerakkan 3 unit ke kanan, apakah koordinat baharu?', 'Point A is (2, 4). If it moves 3 units to the right, what are its new coordinates?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '(2, 7)', '(2, 7)'),
    (2, '(5, 4)', '(5, 4)'),
    (3, '(5, 7)', '(5, 7)'),
    (4, '(−1, 4)', '(−1, 4)')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Gerak ke kanan menambah koordinat-x: 2 + 3 = 5. Koordinat-y kekal 4.', 'Moving right increases the x-coordinate: 2 + 3 = 5. The y-coordinate stays 4.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 59
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    '3b7a9b80-0869-49e3-af23-5818bf9ddf4c'::uuid, 'primary', 6, 'Mathematics', 'Purata', 'medium', 'mcq',
    'Markah Aina ialah 70, 80, 90 dan 80. Cari min markah.', 'Aina''s scores are 70, 80, 90 and 80. Find the mean score.', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '75', '75'),
    (2, '80', '80'),
    (3, '85', '85'),
    (4, '90', '90')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       'Min = (70 + 80 + 90 + 80) ÷ 4 = 320 ÷ 4 = 80.', 'Mean = (70 + 80 + 90 + 80) ÷ 4 = 320 ÷ 4 = 80.'
from new_options
where new_options.option_order = 2
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

-- Darjah 6, question 60
with new_question as (
  insert into public.math_questions (
    id, school_level, year_level, subject, topic, difficulty, question_type,
    question_text_ms, question_text_en, status, source_note
  ) values (
    'bc5fb302-0c88-434a-90b6-efe3a151e992'::uuid, 'primary', 6, 'Mathematics', 'Masa', 'medium', 'mcq',
    'Sebuah filem bermula pada 1:35 petang dan berlangsung selama 1 jam 50 minit. Pukul berapa filem tamat?', 'A movie starts at 1:35 p.m. and lasts 1 hour 50 minutes. What time does it end?', 'pending_review',
    'AI-assisted starter draft; requires teacher verification against current KPM DSKP'
  ) on conflict (id) do update set
    question_text_ms = excluded.question_text_ms,
    question_text_en = excluded.question_text_en,
    topic = excluded.topic,
    difficulty = excluded.difficulty,
    status = excluded.status,
    source_note = excluded.source_note
  returning id
), new_options as (
  insert into public.math_question_options (question_id, option_order, option_text_ms, option_text_en)
  select new_question.id, v.option_order, v.option_text_ms, v.option_text_en
  from new_question
  cross join (values
    (1, '3:15 p.m.', '3:15 p.m.'),
    (2, '3:20 p.m.', '3:20 p.m.'),
    (3, '3:25 p.m.', '3:25 p.m.'),
    (4, '3:35 p.m.', '3:35 p.m.')
  ) as v(option_order, option_text_ms, option_text_en)
  on conflict (question_id, option_order) do update set
    option_text_ms = excluded.option_text_ms,
    option_text_en = excluded.option_text_en
  returning id, question_id, option_order
)
insert into public.math_question_answer_keys (question_id, correct_option_id, explanation_ms, explanation_en)
select new_options.question_id, new_options.id,
       '1:35 + 1 jam = 2:35; tambah 50 minit = 3:25 petang.', '1:35 + 1 hour = 2:35; add 50 minutes = 3:25 p.m.'
from new_options
where new_options.option_order = 3
on conflict (question_id) do update set
  correct_option_id = excluded.correct_option_id,
  explanation_ms = excluded.explanation_ms,
  explanation_en = excluded.explanation_en;

commit;

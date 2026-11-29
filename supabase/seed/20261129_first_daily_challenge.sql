-- Hahamoments: publish the first five-question daily challenge.
-- Safe to run more than once. Uses the Malaysia calendar date for the MVP.
begin;

-- If a matching prompt already exists from an earlier draft, publish it.
update public.questions
set status = 'published',
    published_at = coalesce(published_at, now())
where prompt in (
  'Which sounds best for a slow morning?',
  'For a weekend escape, what would you pick?',
  'Your ideal movie-night snack?',
  'Which superpower would you borrow?',
  'What makes a trip memorable?'
);

with seed_questions(prompt, option_a, option_b, category, region_tags) as (
  values
    ('Which sounds best for a slow morning?', 'Coffee and a book', 'A long brunch', 'Lifestyle', array['Global']),
    ('For a weekend escape, what would you pick?', 'A cosy mountain stay', 'A lively city break', 'Travel & Places', array['Global']),
    ('Your ideal movie-night snack?', 'Classic popcorn', 'Chocolate treats', 'Food & Culture', array['Global']),
    ('Which superpower would you borrow?', 'The power to fly', 'The ability to pause time', 'Random & Fun', array['Global']),
    ('What makes a trip memorable?', 'The people you meet', 'The places you discover', 'Travel & Places', array['Global'])
),
inserted_questions as (
  insert into public.questions (prompt, options, category, region_tags, status, published_at)
  select
    s.prompt,
    jsonb_build_array(s.option_a, s.option_b),
    s.category,
    s.region_tags,
    'published',
    now()
  from seed_questions s
  where not exists (
    select 1 from public.questions q where q.prompt = s.prompt
  )
  returning id, prompt
),
challenge as (
  insert into public.daily_challenges (challenge_date, timezone, title, status, published_at)
  values (
    (now() at time zone 'Asia/Kuala_Lumpur')::date,
    'Asia/Kuala_Lumpur',
    'Daily Crowd Challenge',
    'published',
    now()
  )
  on conflict (challenge_date, timezone)
  do update set
    title = excluded.title,
    status = 'published',
    published_at = coalesce(public.daily_challenges.published_at, now())
  returning id
),
all_seed_questions as (
  -- Rows inserted by a data-modifying CTE are not visible through the base
  -- table to sibling CTEs in the same statement, so include RETURNING rows.
  select q.id, q.prompt
  from public.questions q
  join seed_questions s on s.prompt = q.prompt
  union all
  select inserted.id, inserted.prompt
  from inserted_questions inserted
)
insert into public.challenge_questions (challenge_id, question_id, position)
select c.id, q.id,
  row_number() over (
    order by array_position(
      array[
        'Which sounds best for a slow morning?',
        'For a weekend escape, what would you pick?',
        'Your ideal movie-night snack?',
        'Which superpower would you borrow?',
        'What makes a trip memorable?'
      ]::text[],
      q.prompt
    )
  )::smallint
from challenge c
cross join all_seed_questions q
on conflict (challenge_id, question_id)
do update set position = excluded.position;

commit;

-- Verify: should return one published challenge with five ordered questions.
select
  c.challenge_date,
  c.timezone,
  c.status,
  cq.position,
  q.prompt,
  q.options
from public.daily_challenges c
join public.challenge_questions cq on cq.challenge_id = c.id
join public.questions q on q.id = cq.question_id
where c.challenge_date = (now() at time zone 'Asia/Kuala_Lumpur')::date
  and c.timezone = 'Asia/Kuala_Lumpur'
order by cq.position;

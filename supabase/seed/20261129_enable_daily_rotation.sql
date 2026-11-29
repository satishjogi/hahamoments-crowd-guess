-- Hahamoments: automate the shared daily challenge.
-- Run once in Supabase SQL Editor.
--
-- Schedule: 00:00 Asia/Kuala_Lumpur daily = 16:00 UTC daily.
-- Supabase pg_cron schedules use GMT/UTC in the hosted examples.
--
-- This function creates tomorrow's/current-day challenge only if it does
-- not already contain five questions. It never replaces a complete challenge.
-- If players have already answered an incomplete challenge, it stops safely.

-- pg_cron must already be enabled in Supabase Dashboard > Integrations > Cron.
-- Do not recreate the managed extension or alter its internal permissions here.

create or replace function public.generate_daily_challenge()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_date date := (now() at time zone 'Asia/Kuala_Lumpur')::date;
  v_challenge_id uuid;
  v_answer_count bigint;
  v_existing_count integer;
  v_selected_count integer;
begin
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtext('hahamoments-daily-challenge')
  );

  insert into public.daily_challenges (
    challenge_date, timezone, title, status, published_at
  )
  values (
    v_date,
    'Asia/Kuala_Lumpur',
    'Daily Challenge',
    'published',
    now()
  )
  on conflict (challenge_date, timezone)
  do update set
    title = excluded.title,
    status = 'published',
    published_at = coalesce(public.daily_challenges.published_at, now())
  returning id into v_challenge_id;

  select count(*)
    into v_existing_count
  from public.challenge_questions
  where challenge_id = v_challenge_id;

  -- Preserve a complete daily challenge, including a manually curated one.
  if v_existing_count = 5 then
    return;
  end if;

  select count(*)
    into v_answer_count
  from public.player_answers
  where challenge_id = v_challenge_id;

  if v_answer_count > 0 then
    raise exception
      'Daily challenge % is incomplete but already has answers; refusing to alter it.',
      v_date;
  end if;

  delete from public.challenge_questions
  where challenge_id = v_challenge_id;

  with candidates as (
    select
      q.id,
      q.category,
      exists (
        select 1
        from public.challenge_questions used_cq
        join public.daily_challenges used_dc
          on used_dc.id = used_cq.challenge_id
        where used_cq.question_id = q.id
          and used_dc.challenge_date >= v_date - 30
          and used_dc.challenge_date < v_date
      ) as used_recently
    from public.questions q
    where q.status = 'published'
  ),
  ranked_by_category as (
    select
      c.id,
      c.category,
      c.used_recently,
      row_number() over (
        partition by c.category
        order by c.used_recently asc, random()
      ) as category_rank
    from candidates c
  ),
  first_from_each_category as (
    select id, used_recently
    from ranked_by_category
    where category_rank = 1
  ),
  primary_pick as (
    select id, used_recently
    from first_from_each_category
    order by used_recently asc, random()
    limit 5
  ),
  fallback_pick as (
    select c.id, c.used_recently
    from candidates c
    where not exists (
      select 1 from primary_pick p where p.id = c.id
    )
    order by c.used_recently asc, random()
    limit greatest(0, 5 - (select count(*) from primary_pick))
  ),
  chosen as (
    select id from primary_pick
    union all
    select id from fallback_pick
  )
  insert into public.challenge_questions (
    challenge_id, question_id, position
  )
  select
    v_challenge_id,
    chosen.id,
    row_number() over (order by random())::smallint
  from chosen;

  get diagnostics v_selected_count = row_count;

  if v_selected_count <> 5 then
    raise exception
      'Daily challenge generation selected % questions; exactly five are required.',
      v_selected_count;
  end if;
end;
$$;

-- Only the database owner / scheduler should execute this function.
revoke all on function public.generate_daily_challenge()
  from public, anon, authenticated;

-- Test safely now. If today's challenge already has five questions, it is
-- left unchanged. If today's challenge is missing, it will be created.
select public.generate_daily_challenge();

-- Schedule at 16:00 UTC, which is midnight at the start of the next
-- calendar day in Malaysia (UTC+8). Remove any prior job with this name first.
select cron.unschedule(jobid)
from cron.job
where jobname = 'hahamoments-daily-challenge';

select cron.schedule(
  'hahamoments-daily-challenge',
  '0 16 * * *',
  'select public.generate_daily_challenge();'
);

-- Verify the job is registered.
select jobid, jobname, schedule, active
from cron.job
where jobname = 'hahamoments-daily-challenge';

-- Verify today's five questions.
select
  dc.challenge_date,
  dc.title,
  q.category,
  q.region_tags,
  q.prompt,
  q.options,
  cq.position
from public.daily_challenges dc
join public.challenge_questions cq on cq.challenge_id = dc.id
join public.questions q on q.id = cq.question_id
where dc.challenge_date = (now() at time zone 'Asia/Kuala_Lumpur')::date
  and dc.timezone = 'Asia/Kuala_Lumpur'
  and dc.status = 'published'
order by cq.position;

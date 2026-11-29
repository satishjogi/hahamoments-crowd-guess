-- Hahamoments: refresh today's published Daily Challenge from the question bank.
-- Run once in Supabase SQL Editor. Uses Malaysia's calendar date.
-- Safety: refuses to replace the challenge if player answers already exist.
-- Selects up to five different categories and avoids questions used in the
-- previous 30 days where possible.

begin;

do $$
declare
  v_challenge_id uuid;
  v_answer_count bigint;
  v_inserted_count integer;
begin
  select id
    into v_challenge_id
  from public.daily_challenges
  where challenge_date = (now() at time zone 'Asia/Kuala_Lumpur')::date
    and timezone = 'Asia/Kuala_Lumpur'
    and status = 'published'
  for update;

  if v_challenge_id is null then
    raise exception 'No published Daily Challenge exists for today in Asia/Kuala_Lumpur.';
  end if;

  select count(*)
    into v_answer_count
  from public.player_answers
  where challenge_id = v_challenge_id;

  if v_answer_count > 0 then
    raise exception 'This challenge already has player answers. It was not changed.';
  end if;

  delete from public.challenge_questions
  where challenge_id = v_challenge_id;

  with eligible as (
    select
      q.id,
      q.category,
      row_number() over (
        partition by q.category
        order by random()
      ) as category_pick
    from public.questions q
    where q.status = 'published'
      and not exists (
        select 1
        from public.challenge_questions old_cq
        join public.daily_challenges old_dc
          on old_dc.id = old_cq.challenge_id
        where old_cq.question_id = q.id
          and old_dc.challenge_date >=
              (now() at time zone 'Asia/Kuala_Lumpur')::date - 30
          and old_dc.challenge_date <
              (now() at time zone 'Asia/Kuala_Lumpur')::date
      )
  ),
  chosen as (
    select id
    from eligible
    where category_pick = 1
    order by random()
    limit 5
  )
  insert into public.challenge_questions (challenge_id, question_id, position)
  select
    v_challenge_id,
    chosen.id,
    row_number() over (order by random())::smallint
  from chosen;

  get diagnostics v_inserted_count = row_count;

  if v_inserted_count < 5 then
    raise exception 'Only % eligible questions were available. Challenge changes rolled back.', v_inserted_count;
  end if;
end;
$$;

commit;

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

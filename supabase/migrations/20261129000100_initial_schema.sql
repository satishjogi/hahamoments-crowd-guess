-- Hahamoments initial schema.
-- This migration creates the data foundation only. Answer submission and
-- scoring are intentionally reserved for a trusted Edge Function.

create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text check (
    display_name is null or char_length(display_name) between 1 and 40
  ),
  created_at timestamptz not null default now()
);

create table public.questions (
  id uuid primary key default gen_random_uuid(),
  prompt text not null check (char_length(prompt) between 5 and 240),
  options jsonb not null check (
    case
      when jsonb_typeof(options) = 'array'
        then jsonb_array_length(options) = 2
      else false
    end
  ),
  category text not null,
  region_tags text[] not null default '{}',
  status text not null default 'draft'
    check (status in ('draft', 'published', 'archived')),
  created_at timestamptz not null default now(),
  published_at timestamptz
);

create table public.daily_challenges (
  id uuid primary key default gen_random_uuid(),
  challenge_date date not null,
  timezone text not null default 'UTC',
  title text not null default 'Daily Crowd Challenge',
  status text not null default 'draft'
    check (status in ('draft', 'published', 'archived')),
  created_at timestamptz not null default now(),
  published_at timestamptz,
  unique (challenge_date, timezone)
);

create table public.challenge_questions (
  challenge_id uuid not null
    references public.daily_challenges (id) on delete cascade,
  question_id uuid not null
    references public.questions (id) on delete restrict,
  position smallint not null check (position between 1 and 5),
  primary key (challenge_id, question_id),
  unique (challenge_id, position)
);

create table public.player_answers (
  id uuid primary key default gen_random_uuid(),
  player_id uuid not null references public.profiles (id) on delete cascade,
  challenge_id uuid not null,
  question_id uuid not null,
  selected_option smallint not null check (selected_option in (0, 1)),
  submitted_at timestamptz not null default now(),
  foreign key (challenge_id, question_id)
    references public.challenge_questions (challenge_id, question_id)
    on delete cascade,
  unique (player_id, challenge_id, question_id)
);

create index questions_status_idx
  on public.questions (status, published_at desc);
create index daily_challenges_status_date_idx
  on public.daily_challenges (status, challenge_date desc);
create index challenge_questions_question_idx
  on public.challenge_questions (question_id);
create index player_answers_player_challenge_idx
  on public.player_answers (player_id, challenge_id);

-- Create a minimal profile automatically for every new Auth user, including
-- anonymous guest users. The function uses a fixed empty search_path and
-- fully-qualified object names.
create function public.handle_new_auth_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id)
  values (new.id)
  on conflict (id) do nothing;
  return new;
end;
$$;

revoke all on function public.handle_new_auth_user() from public, anon, authenticated;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_auth_user();

-- Enable RLS on every table exposed in the public schema.
alter table public.profiles enable row level security;
alter table public.questions enable row level security;
alter table public.daily_challenges enable row level security;
alter table public.challenge_questions enable row level security;
alter table public.player_answers enable row level security;

-- Explicit least-privilege grants. No direct client writes to game content or
-- answers; those will be mediated by trusted server-side functions.
revoke all on table public.profiles from anon, authenticated;
revoke all on table public.questions from anon, authenticated;
revoke all on table public.daily_challenges from anon, authenticated;
revoke all on table public.challenge_questions from anon, authenticated;
revoke all on table public.player_answers from anon, authenticated;

grant select on table public.profiles to authenticated;
grant update (display_name) on table public.profiles to authenticated;
grant select on table public.questions to authenticated;
grant select on table public.daily_challenges to authenticated;
grant select on table public.challenge_questions to authenticated;
grant select on table public.player_answers to authenticated;

grant all on table public.profiles to service_role;
grant all on table public.questions to service_role;
grant all on table public.daily_challenges to service_role;
grant all on table public.challenge_questions to service_role;
grant all on table public.player_answers to service_role;

create policy "Players can read their own profile"
  on public.profiles for select
  to authenticated
  using ((select auth.uid()) = id);

create policy "Players can update their own display name"
  on public.profiles for update
  to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

create policy "Authenticated players can read published questions"
  on public.questions for select
  to authenticated
  using (status = 'published');

create policy "Authenticated players can read published challenges"
  on public.daily_challenges for select
  to authenticated
  using (status = 'published');

create policy "Players can read questions in published challenges"
  on public.challenge_questions for select
  to authenticated
  using (
    exists (
      select 1
      from public.daily_challenges as challenge
      join public.questions as question
        on question.id = challenge_questions.question_id
      where challenge.id = challenge_questions.challenge_id
        and challenge.status = 'published'
        and question.status = 'published'
    )
  );

create policy "Players can read their own submitted answers"
  on public.player_answers for select
  to authenticated
  using ((select auth.uid()) = player_id);

-- There are deliberately no client INSERT/UPDATE/DELETE policies or grants
-- for player_answers. A later Edge Function must validate the user's JWT,
-- challenge membership, duplicate submissions and selected option, then
-- write using a server-only credential. Raw answers must never be public.

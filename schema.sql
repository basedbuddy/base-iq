/* Base IQ database schema (Supabase Postgres). Scoring runs server side with the service role key. */

create table public.players (
  id uuid primary key,
  x_handle text not null,
  avatar_url text,
  created_at timestamptz not null default now()
);

create table public.questions (
  id text primary key,
  category text not null,
  difficulty text not null check (difficulty in ('easy','medium','hard')),
  question text not null,
  options jsonb not null,
  explanation text not null
);

create table public.rounds (
  id uuid primary key default gen_random_uuid(),
  player_id uuid not null references public.players(id),
  mode text not null check (mode in ('normal','daily')),
  daily_date date,
  status text not null default 'active',
  lives int not null default 3,
  score int not null default 0,
  correct_count int not null default 0,
  answered_count int not null default 0,
  total_time_ms bigint not null default 0,
  question_index int not null default 0,
  current_question_id text,
  current_options jsonb,
  question_sent_at timestamptz,
  asked_ids text[] not null default '{}',
  started_at timestamptz not null default now(),
  finished_at timestamptz
);

/* One Daily Challenge attempt per player per Central date. */
create unique index one_daily_per_player
  on public.rounds (player_id, daily_date) where mode = 'daily';

create index rounds_player_mode on public.rounds (player_id, mode);

alter table public.players enable row level security;
alter table public.questions enable row level security;
alter table public.rounds enable row level security;

revoke all on public.players, public.questions, public.rounds from anon, authenticated;

grant usage on schema public to service_role;
grant select, insert, update, delete on public.players, public.questions, public.rounds to service_role;

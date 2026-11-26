-- RinggitSavvy Supabase schema
-- Enable Email and optionally Google in Authentication > Providers for account saves.

create table if not exists public.game_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.month_history (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  month_number integer not null check (month_number > 0),
  tier text not null check (tier in ('B40', 'M40', 'T20')),
  income numeric(12,2) not null,
  balance_change numeric(12,2) not null,
  health_score integer not null check (health_score between 0 and 100),
  xp_gained integer not null check (xp_gained >= 0),
  event_title text not null,
  actual_expenses jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists month_history_user_month_idx
  on public.month_history (user_id, month_number desc);

alter table public.game_saves enable row level security;
alter table public.month_history enable row level security;

drop policy if exists "Players read own save" on public.game_saves;
create policy "Players read own save"
  on public.game_saves for select
  using (auth.uid() = user_id);

drop policy if exists "Players create own save" on public.game_saves;
create policy "Players create own save"
  on public.game_saves for insert
  with check (auth.uid() = user_id);

drop policy if exists "Players update own save" on public.game_saves;
create policy "Players update own save"
  on public.game_saves for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Players read own history" on public.month_history;
create policy "Players read own history"
  on public.month_history for select
  using (auth.uid() = user_id);

drop policy if exists "Players create own history" on public.month_history;
create policy "Players create own history"
  on public.month_history for insert
  with check (auth.uid() = user_id);

revoke all on public.game_saves from anon, authenticated;
revoke all on public.month_history from anon, authenticated;
grant select, insert, update on public.game_saves to authenticated;
grant select, insert on public.month_history to authenticated;
grant usage, select on sequence public.month_history_id_seq to authenticated;

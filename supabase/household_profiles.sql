-- Run after schema.sql. The existing tables remain the first household.
begin;

create table if not exists public.second_household_saves (
  like public.game_saves including all,
  foreign key (user_id) references auth.users(id) on delete cascade
);

create table if not exists public.second_household_history (
  like public.month_history including all,
  foreign key (user_id) references auth.users(id) on delete cascade
);

alter table public.second_household_saves enable row level security;
alter table public.second_household_history enable row level security;

drop policy if exists "Players manage own second save" on public.second_household_saves;
create policy "Players manage own second save"
  on public.second_household_saves for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Players read own second history" on public.second_household_history;
create policy "Players read own second history"
  on public.second_household_history for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Players append own second history" on public.second_household_history;
create policy "Players append own second history"
  on public.second_household_history for insert to authenticated
  with check ((select auth.uid()) = user_id);

revoke all on public.second_household_saves, public.second_household_history from anon, authenticated;
grant select, insert, update on public.second_household_saves to authenticated;
grant select, insert on public.second_household_history to authenticated;
grant usage, select on sequence public.second_household_history_id_seq to authenticated;

commit;

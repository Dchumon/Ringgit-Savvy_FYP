-- Run once before deploying sync-dosm-cpi. Preserves existing rows and types.
-- If duplicates exist, this index fails without deleting records. Inspect and
-- resolve those duplicate keys before retrying; do not drop the existing table.
create unique index if not exists cpi_monthly_date_division_sync_key
  on public.cpi_monthly (date, division);

alter table public.cpi_monthly enable row level security;
drop policy if exists "Anyone can read CPI" on public.cpi_monthly;
create policy "Anyone can read CPI" on public.cpi_monthly
  for select to anon, authenticated using (true);
grant select on public.cpi_monthly to anon, authenticated;
-- Bypassing RLS does not bypass table-level privileges.
grant usage on schema public to service_role;
grant select, insert, update on public.cpi_monthly to service_role;

-- Verify separately after a successful function invocation:
-- select date, count(distinct division) as available_categories
-- from public.cpi_monthly where "index" > 0
-- group by date order by date desc limit 5;

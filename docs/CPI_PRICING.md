# Consumer Price Index pricing

[Project overview](../README.md) · [Database](DATABASE.md) · [Pricing code](../lib/src/cpi_pricing.dart)

## How a price is calculated

The catalogue uses September 2026 as its base month. Each mapped item starts at a game-defined price in ringgit. The game multiplies that price by the ratio of the selected month's division index to the base month's index and rounds to the nearest sen.

```text
price = base price × selected division index / September 2026 division index
```

For example, if a division index moves from 100 to 105, an item priced at RM 28 becomes RM 29.40. The same factors apply to B40, M40 and T20. The inflation screen separately compares each index with the same month a year earlier.

The [bundled data](../assets/data/cpi_2d.json) contains 6,390 positive observations through September 2026. The original conversion excluded 1,464 missing historical indices. The source data and category lookup use CC BY 4.0. [DOSM monthly CPI by division](https://open.dosm.gov.my/data-catalogue/cpi_headline) · [MCOICOP lookup](https://open.dosm.gov.my/data-catalogue/mcoicop)

## Monthly snapshots

The app selects the newest month with all 11 required divisions, starting in September 2026. The codes are `01`, `03` through `11`, and `13`. A household saves the month and its multipliers so checkout, receipts and essential targets use the same prices throughout the game month.

At rollover, the engine applies the latest complete snapshot loaded for the session. If a newer month is incomplete, prices hold steady. An older offline bundle cannot roll back a newer saved snapshot. Legacy saves use base prices until their next rollover.

The [shop catalogue](../lib/src/screens/shop_screen.dart) assigns `cpiDivision` independently of the categories shown in the shop. For example, groceries use `01`, health uses `06` and restaurant meals use `11`. Utility receipts sum the separately rounded electricity, water and gas amounts under `04`. Existing financing and rental agreements retain their saved amounts. See the [utility fee table](../outputs/home_utility_fees.md) and [pricing tests](../test/cpi_pricing_test.dart).

## Optional cloud data

The [repository](../lib/src/services/repository.dart) requests up to 1,000 recent rows from `public.cpi_monthly` from September 2026 onwards. It merges them with the bundle. Dates use `YYYY-MM-DD` and division codes retain leading zeros. The loader skips missing and non-positive indices.

### Prepare a CSV or initialise a missing table

From the repository root, pass the downloaded CSV path to the [preparation script](../outputs/prepare_cpi.ps1). Keep September 2026 in the data.

```powershell
./outputs/prepare_cpi.ps1 -Source 'C:\path\to\cpi_2d.csv'
```

The script rewrites the bundled JSON, updates missing division mappings in the shop source and generates `supabase/cpi_import.sql`. Review the changes before committing. Run the generated SQL in the SQL Editor to create a missing table and upsert the observations. For an existing table, check the column types and unique key on `(date, division)` first. Skip this import if the required observations are already present.

### Check the stored months

```sql
select date,
       count(distinct division) as available_categories
from public.cpi_monthly
where "index" > 0
group by date
order by date desc
limit 5;
```

A full source month has 13 divisions and `overall`. To check app readiness, confirm that all 11 required codes are present and that anonymous and authenticated clients have SELECT permission and a matching row-level security policy.

### Schedule updates

The [Edge Function](../supabase/functions/sync-dosm-cpi/index.ts) downloads and validates the official CSV, skips missing indices and upserts batches without deleting older observations. Set up the table before deploying it.

1. Run [cpi_sync_setup.sql](../supabase/cpi_sync_setup.sql) to create the unique index and configure access. Resolve any duplicate keys before retrying an unsuccessful index creation.
2. Deploy the function as `sync-dosm-cpi` with the settings in [config.toml](../supabase/config.toml). It uses `withSupabase({ auth: "secret" })` to authenticate calls.
3. Invoke it from a trusted server with POST, an empty JSON object and the project's secret API key in the `apikey` header. Keep the secret in server-side storage.
4. Check `success`, `processed_rows` and `latest_complete_month`, then repeat the query above. Processed rows include updates. A retry can repeat the upserts after partial progress.
5. For daily updates at 09:00 Malaysia time, follow the extension and Vault prerequisites in [cpi_schedule.sql](../supabase/cpi_schedule.sql). Run that script and verify a scheduled invocation in the function logs.

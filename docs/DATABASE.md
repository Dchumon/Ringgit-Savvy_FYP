# Supabase and saved households

[Project overview](../README.md) · [Launch modes](INSTALLATION.md) · [CPI pricing](CPI_PRICING.md)

For a local demonstration, use [guest mode](INSTALLATION.md#guest-only). Set up Supabase to test accounts, persistent progress and household switching.

## Set up an account database

1. In a new Supabase project, run [schema.sql](../supabase/schema.sql) in the SQL Editor to create the primary household tables and their access policies.
2. Run [household_profiles.sql](../supabase/household_profiles.sql) to add a second household. An existing project with the primary schema only needs this second script.
3. Under **Authentication → Providers**, enable email and choose whether to require email confirmation. Under **URL Configuration**, set the site URL and allow the app's redirect URLs. For the documented local commands the app runs at `http://localhost:53332/`.
4. For Google sign-in, enable Google in Supabase and enter the provider's client ID and secret there. Register `https://YOUR_PROJECT.supabase.co/auth/v1/callback` as an authorised redirect URI in the Google OAuth client, replacing `YOUR_PROJECT` with the project reference.
5. Launch with [your project's URL and public key](INSTALLATION.md#your-own-supabase-project). Check account creation, sign-in and both household slots using the [manual checks](TESTING.md#cloud-saves).

## Storage and recovery

| Household | Current state | Monthly history |
| --- | --- | --- |
| First | `game_saves` | `month_history` |
| Second | `second_household_saves` | `second_household_history` |

Each save holds a JSONB game state and an `updated_at` timestamp keyed by the authenticated user ID. Each history row records the month, tier, income, balance change, Budget Score (`health_score`), XP, event title and expense breakdown. The SQL scripts enable row-level security and restrict household records to their owner.

The [repository](../lib/src/services/repository.dart) checks the version it loaded before updating a save. A pending monthly result travels with the household state so the app can retry the history insert after a connection failure. If a save fails, select **Retry cloud save** before refreshing. If loading fails, select **Retry loading**.

## Password recovery

Enter your registered email on the login screen and select **Forgot password?**. Supabase sends a reset link to that address. Open the link in the same browser used to request it, enter and confirm a new password, then select **Continue to RinggitSavvy** to load your account's progress.

Add `http://localhost:53332/?reset_password=true` to **Authentication → URL Configuration → Redirect URLs**. For deployment, add the equivalent HTTPS URL with the app's path and the same query string. Keep `{{ .ConfirmationURL }}` in the password reset template. For delivery to addresses outside the project team, see the [Supabase SMTP guide](https://supabase.com/docs/guides/auth/auth-smtp).

## Optional economic data

The two household scripts create the save and history tables. The app can also read these additional data sources.

- `household_income_by_tier` supplies the survey date. `dosm_household_income` supplies percentiles for that date. The [income loader](../lib/src/income_data.dart) expects one positive observation for each percentile from 1 through 100. When these sources are unavailable, the engine uses its built-in ranges for starting adult savings.
- `cpi_monthly` holds monthly Consumer Price Index observations. The bundled file supports play without this table. See [CPI import and synchronisation](CPI_PRICING.md#optional-cloud-data).

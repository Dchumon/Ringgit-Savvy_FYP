# RinggitSavvy

A Flutter + Supabase Malaysian household finance simulation game. Players budget a randomized household income, respond to life events, buy goods and services, manage financed assets, complete tier-specific quests and grow from *Rumah Papan* to *Banglo Mewah*.

## Included features

- B40, M40 and T20 incomes based on DOSM 2022 household thresholds
- Under-18 allowance mode with youth expenses and quests
- Numeric monthly budget fields initialized to `0`
- Random expense variation and life events every month
- Household Health Score, XP, levels, class promotion and demotion
- Large catalog across homes, cars, groceries, transit, healthcare and services
- Interactive home/car assets: settle financing, sell, or end tenancy
- Dynamic home icon in the top app bar
- Automatic quest tracking from budgets, catalog views, purchases, asset actions and month-end results
- Positive/negative month sound effects, dark mode and game-over guidance
- Supabase JSON save state plus normalized monthly history and RLS
- Guest play, email/password registration and login, and Google sign-in
- Monthly spending history with category breakdowns, events and asset payments

## Update: 31 October 2026 — spending history

After ending a month, open **View spending history** on the home screen or the history icon in the top bar. Expand a month to see the amount spent in each expenditure category, the life event cost, asset payments, total tracked spending, income, balance change, and health score. Guest history lasts for the current session. Signed-in history is loaded from the existing `month_history` table. Older history rows contain category spending only because event and asset costs were not previously recorded in the breakdown.

## Update: 31 October 2026 — account options

The opening screen now offers **Play as guest**, **Register**, **Log in**, and **Continue with Google**. Guest progress is kept in memory for the current app session and is lost when the app closes or the guest exits. Signed-in players have a separate Supabase save for each account. The account menu in the top bar lets players log out or exit a guest game.

Email registration may require the player to confirm a link sent to their inbox before logging in, depending on the Supabase email confirmation setting. Google sign-in opens the provider flow in a browser and returns to the app after authentication. The account buttons appear only when Supabase is configured; guest play remains available without Supabase.

## Supabase setup

1. Create a Supabase project.
2. Open the SQL Editor and execute `supabase/schema.sql`.
3. Enable the **Email** provider under Authentication → Providers. Configure email confirmation to suit your project.
4. To enable Google sign-in, enable **Google** under Authentication → Providers and enter the OAuth client ID and secret from Google Cloud. In the Google OAuth client, add `https://YOUR_PROJECT.supabase.co/auth/v1/callback` as an authorized redirect URI. In Supabase Authentication → URL Configuration, set your web app's site URL and allowed redirect URLs.
5. Start Flutter with public project values supplied at build time:

```powershell
flutter pub get
flutter run --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLIC_ANON_KEY
```

Use only a public publishable/anon key in the Flutter app. Do not embed the service-role key. If the two values are omitted, RinggitSavvy offers guest mode without persistence. Google sign-in on native mobile builds also requires a platform deep-link callback; the current project includes a web target only.

## Project structure

```text
lib/
  main.dart                  Supabase bootstrapping
  src/app.dart               Theme and game controller
  src/game_engine.dart       Scoring, income, quests and month simulation
  src/models.dart            Serializable game models
  src/screens/               User-facing pages
  src/screens/auth_screen.dart Guest, email and Google entry screen
  src/screens/history_screen.dart Monthly expenditure breakdown
  src/services/repository.dart  Supabase persistence
  src/widgets/common.dart    Shared visual components
supabase/schema.sql          Tables, constraints and row-level security
assets/audio/                Happy and sad month-result sounds
```

## Rules summary

- Health Score considers budget coverage, adherence, savings and completed quests.
- Every 500 XP advances the household avatar one level.
- Three consecutive scores of 80 or higher can promote the household class.
- Three consecutive scores below 35 can demote the household class.
- A bank balance below RM 0 ends the run.

This game is educational and is not financial advice.

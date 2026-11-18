# RinggitSavvy

A Flutter + Supabase Malaysian household finance simulation game. Players manage a randomized household income, respond to life events, buy goods and services, manage financed assets, complete tier-specific quests and grow from *Rumah Papan* to *Banglo Mewah*.

## Included features

- B40, M40 and T20 incomes sampled from DOSM percentile data in Supabase, with DOSM 2022 ranges as a fallback
- Under-18 allowance mode with youth expenses and quests
- Automatic monthly spending totals by category
- Random life events and scheduled asset payments at month end
- Household Health Score, XP, levels, class promotion and demotion
- Compact shop pages with up to nine items in three columns and category filters
- Interactive home/car assets: settle financing, sell, or end tenancy
- Custom Ringgit Savvy logo in the game header, browser tab and web app install icons
- Selectable yellow, green, blue, red and black themes, compact dashboard tiles and light/dark mode
- Automatic quest tracking from catalog views, purchases, asset actions and month-end results
- Positive/negative month sound effects, dark mode and game-over guidance
- Supabase JSON save state plus normalized monthly history and RLS
- Guest play, email/password registration and login, and Google sign-in
- Monthly spending history with category breakdowns, events and asset payments

## Update — 18 November 2026

- **Personal color themes.** Select the palette icon in the game top bar to choose **Yellow**, **Green**, **Blue**, **Red** or **Black**. The current selection has a checkmark. **Dark mode** is available in the same menu and works independently of the color choice. Changes apply immediately across the app and are included in signed-in players' saved progress; guest preferences last for the session. Older saves default to yellow.
- **Custom game branding.** The game header now displays the Ringgit Savvy logo above the current month and household class. The supplied transparent logo is cropped to remove empty space and bundled as `assets/images/ringgit_savvy_logo.png`. It replaces the previous home icon and text title in the header.
- **Browser and install icons.** The default Flutter favicon and web app icons have been replaced with the game logo, including maskable icons. The browser title and web app name now read **Ringgit Savvy**, and the web description identifies the household finance game.
- **Yellow visual theme.** Warm cream backgrounds, a golden bank balance card, pale yellow header and navigation, and yellow action buttons match the logo. Blue accents highlight dashboard icons, while health score status colors remain distinct. Form fields, progress bars and card borders use the same warm palette throughout the app.
- **Dark mode and dashboard layout.** Dark mode uses warm charcoal surfaces with gold highlights. Dashboard metric tiles have a consistent compact height and tinted icon backgrounds. The taller game header gives the logo and month label more room.
- **Validation.** Flutter analysis reported no issues, and all 64 existing tests passed after the branding and theme updates.

Restart the running app to load the theme and newly bundled logo. If the browser still shows the old Flutter tab icon, perform a hard refresh to clear the cached icon.

## Update — 16 November 2026

- **DOSM household income integration.** The game reads the latest complete survey imported into Supabase through `household_income_by_tier` and `dosm_household_income`. Income data is loaded before adult household creation and reused during the app session.
- **Tier-based randomization.** B40 households sample percentile means 1–40, M40 households sample 41–80, and T20 households sample 81–100. Each percentile within the selected tier has an equal chance of being chosen. The sampled amount is gross monthly household income.
- **Income source and averages.** The household setup screen displays the DOSM survey year and the selected tier's average monthly income. The How to play screen also identifies the active income source.
- **Saved households and fallback income.** New adult households use the loaded DOSM data immediately. Existing saves retain their current month's income and use the loaded data for subsequent months. Empty, incomplete or invalid data, failed requests and requests exceeding ten seconds use the existing DOSM 2022 game ranges. Under-18 players receive the RM150–RM600 allowance.
- **Validation.** All 100 percentile records were verified against the connected Supabase project. The integration passed 61 checks, including a check using the retrieved records, along with static analysis and a web build.

The verified 2024 survey produced these tier averages, calculated from percentile means and rounded to sen.

| Household tier | Average gross monthly household income |
| --- | --- |
| B40 | RM3,814.48 |
| M40 | RM8,743.88 |
| T20 | RM20,667.65 |

Restart the app after updating the imported DOSM data so it loads the latest available survey for the new session.

## Update — 14 November 2026

- **Essential spending and health scores.** Monthly grocery, healthcare and utility coverage now drives the Household Health Score. Skipping all essentials scores 0, and extra spending in one category cannot cover another category's target. Saving, staying within income and completing quests add bonuses. Monthly savings quests require all essential targets to be met.
- **Monthly essential targets.** Adult targets are RM130 for groceries, RM85 for healthcare and RM150 for utilities. Under-18 targets scale with allowance and exclude utility bills. Month-end results identify essential targets that remain unmet.
- **Coloured spending cards.** Every category has a coloured box and an icon. Essential categories appear first, with progress bars and the amount still needed. The layout adapts to narrow and wide screens and supports light and dark mode.
- **More essential purchases.** The shop now includes grocery top-ups, first-aid supplies and electricity/water bills. Home Internet is grouped under Utilities, and Utilities has a lightning-bolt icon in the shop.
- **Personal loans and repayments.** Open **Spending → View loans** to compare Maybank, CIMB and Hong Leong simulations and review costs before borrowing. One personal loan can be active at a time. Under-18 players cannot take personal loans or use shop instalment financing. Repayments begin next game month, reduce monthly net cash flow and appear separately in spending history. Loan balances are included in saved progress. The Personal loans section below explains the simulation assumptions and reference terms.
- **Password recovery.** Select **Forgot password?** after entering a registered email to request a Supabase reset link. The link opens a screen to enter and confirm a new password. The Password recovery section below covers redirect URLs and email delivery setup.

## Update — 5 November 2026

The shop displays up to nine products per page in a three-column grid with image placeholders. Browse Tech Accessories, Fashion & Apparel, Beauty & Skincare, Food & Snacks, Subscription Services, Food Delivery, Entertainment & Experiences, and Services alongside the existing household categories.

The Spending tab replaces manual budget fields. Checkout charges the amount due and records it under the item's category. Month end applies income, the life event cost, and any rent and instalments due, then saves the full spending breakdown and resets the current totals. The first month's rent is collected at checkout. An instalment is capped at the remaining principal.

Older saves start with empty purchase totals because their budget fields stored planned amounts. Existing monthly spending history remains available.

## Update: 31 October 2026 — spending history

After ending a month, open **View spending history** on the home screen or the history icon in the top bar. Expand a month to see the amount spent in each expenditure category, the life event cost, asset payments, total tracked spending, income, balance change, and health score. Guest history lasts for the current session. Signed-in history is loaded from the existing `month_history` table. Older history rows contain category spending only because event and asset costs were not previously recorded in the breakdown.

## Update: 31 October 2026 — account options

The opening screen now offers **Play as guest**, **Register**, **Log in**, and **Continue with Google**. Guest progress is kept in memory for the current app session and is lost when the app closes or the guest exits. Signed-in players have a separate Supabase save for each account. The account menu in the top bar lets players log out or exit a guest game.

Email registration may require the player to confirm a link sent to their inbox before logging in, depending on the Supabase email confirmation setting. Google sign-in opens the provider flow in a browser and returns to the app after authentication. The account buttons appear only when Supabase is configured; guest play remains available without Supabase.

### Password recovery

Enter your registered email on the login screen and select **Forgot password?**. Supabase sends a reset link to that address. Open the link in the same browser used to request it, enter and confirm a new password, then select **Continue to RinggitSavvy** to load your account's progress.

In Supabase **Authentication → URL Configuration**, add your app's reset redirect URL to **Redirect URLs**. For local development on port 3000, add `http://localhost:3000/?reset_password=true`. For deployment, add the corresponding HTTPS URL, including any path where the app is hosted, followed by `?reset_password=true`. Set **Site URL** to your app's main URL and keep the reset password email template's default `{{ .ConfirmationURL }}` link.

Configure custom SMTP in Supabase to deliver reset emails to users outside your project's team. Supabase's built-in email sender is restricted to team addresses and has low sending limits. See the [Supabase SMTP guide](https://supabase.com/docs/guides/auth/auth-smtp). Expired or already-used links can be replaced by requesting another email from the login screen.

## Supabase setup

1. Create a Supabase project.
2. Open the SQL Editor and execute `supabase/schema.sql`.
3. Enable the **Email** provider under Authentication → Providers. Configure email confirmation to suit your project.
4. To enable Google sign-in, enable **Google** under Authentication → Providers and enter the OAuth client ID and secret from Google Cloud. In the Google OAuth client, add `https://YOUR_PROJECT.supabase.co/auth/v1/callback` as an authorized redirect URI. In Supabase Authentication → URL Configuration, set your web app's site URL and allowed redirect URLs.
5. Start Flutter. The app uses the public project settings in `lib/main.dart` by default.

```powershell
flutter pub get
flutter run -d chrome --web-port=3000
```

To use a different Supabase project, supply its URL and publishable key at build time.

```powershell
flutter run -d chrome --web-port=3000 --dart-define=SUPABASE_URL=https://YOUR_PROJECT.supabase.co --dart-define=SUPABASE_ANON_KEY=YOUR_PUBLISHABLE_KEY
```

Use only a public publishable or anon key in the Flutter app. To start in guest-only mode, pass `--dart-define=SUPABASE_URL=`. The current project targets web. Native mobile builds also need a deep-link callback for Google sign-in.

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
assets/images/               Transparent Ringgit Savvy logo
web/favicon.png              Browser tab icon
web/icons/                   Standard and maskable web app install icons
web/manifest.json            Web app name, colors and icon configuration
```

## Rules summary

### Personal loans

Open **Spending → View loans** to compare simulated personal loans, choose an amount and term, and review monthly instalments and total repayment before borrowing. The game allows one active personal loan at a time from age 18. It uses household income as the eligibility proxy. Under-18 players are also blocked from shop instalment financing.

Loan proceeds increase bank balance without changing earned monthly income or spending. The first instalment is due at the end of the next game month. Later repayments reduce monthly net cash flow and savings, and appear separately as **Loan repayments** in spending history. Loans are included in the existing Supabase JSON save, and older saves default to an empty loan list. Scheduled repayments are tracked in sen, with the last instalment adjusted to clear the exact total. A failed loan save keeps the local loan and offers **Retry cloud save** without borrowing again.

The simulation uses flat-rate interest/profit, excludes fees, insurance and rebates, and uses the following reference values. Real bank eligibility generally starts at 21 and includes additional checks. CIMB's lowest advertised rate depends on segment and approval. The Hong Leong 6.50% rate is the supplied game assumption.

| Reference offer | Minimum monthly game income | Amount | Term | Annual flat game rate |
| --- | --- | --- | --- | --- |
| Maybank Personal Loan / Financing-i | RM3,500 | RM5,000–RM100,000 | 2–6 years | 8% up to RM20,000, 7% up to RM50,000, then 6.50% |
| CIMB Cash Plus | RM2,000 | RM2,000–RM200,000 | 2–7 years | 4.38% |
| Hong Leong Personal Loan / Financing-i | RM2,000 | RM5,000–RM250,000 | 2–5 years | 6.50% |

Reference pages checked on 14 November 2026. [Maybank](https://www.maybank2u.com.my/maybank2u/malaysia/en/personal/loans/personal/personal_loan.page), [CIMB](https://www.cimb.com.my/en/personal/day-to-day-banking/financing/personal-financing/cash-plus-personal-loan.html), [Hong Leong](https://www.hlb.com.my/en/personal-banking/loans/personal-loan/personal-loan.html).

### Household progression

- Health Score is driven by monthly essential coverage, with bonuses for staying within income, savings and completed quests. Adult game targets are RM130 groceries, RM85 healthcare and RM150 utilities. Under-18 targets are 20% of allowance for groceries (capped at RM130) and 10% for healthcare (capped at RM85), with no utility target. Skipping all essentials scores 0. Spending above an essential target gives no extra coverage, and monthly savings quests require all essential targets to be met.
- Every 500 XP advances the household avatar one level.
- Three consecutive scores of 80 or higher can promote the household class.
- Three consecutive scores below 35 can demote the household class.
- A bank balance below RM 0 ends the run.

This game is educational and is not financial advice.

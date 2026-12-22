# Architecture

[Project overview](../README.md) · [Game mechanics](GAME_MECHANICS.md) · [Database](DATABASE.md)

RinggitSavvy runs as a Flutter web app. The browser runs the simulation. Supabase provides optional authentication, cloud saves, spending history and data updates.

## How a month closes

1. [Home](../lib/src/screens/home_screen.dart) exposes the end-of-month action. The [screen shell](../lib/src/screens/shell_screen.dart) handles the interaction, including the event choice and results dialog.
2. [GameController](../lib/src/app.dart) passes the current household and resolved event to [GameEngine.endMonth](../lib/src/game_engine.dart).
3. The engine calculates cash flow, essential coverage, quests, wellbeing and progression. It returns a new `PlayerState` and a `MonthResult`. The [models](../lib/src/models.dart) define these records and the saved household format.
4. The controller updates the active household and monthly history. Guest state lives in memory. For an account, the [repository](../lib/src/services/repository.dart) saves the household and then records the month.
5. The [recap](../lib/src/widgets/month_recap.dart) displays the result. [Financial insights](../lib/src/widgets/financial_insights.dart) use the household's history to explain patterns such as recurring deficits.

## Source map

| Area | Entry points |
| --- | --- |
| Startup and app state | [main.dart](../lib/main.dart) reads build settings. [app.dart](../lib/src/app.dart) manages sessions, theme, language and the active household. |
| Interface | [Screens](../lib/src/screens/) contain pages and dialogs. [Widgets](../lib/src/widgets/) contain reusable components such as the [dashboard](../lib/src/widgets/home_dashboard.dart) and [spending chart](../lib/src/widgets/spending_pie.dart). |
| Shop and goals | [Catalogue](../lib/src/screens/shop_screen.dart), [purchase effects](../lib/src/shopping_effects.dart), [monthly quests](../lib/src/monthly_quests.dart) and [milestones](../lib/src/milestones.dart) |
| Work and study | [Career rules](../lib/src/career_rules.dart), [education](../lib/src/education.dart) and [payroll](../lib/src/payroll.dart) |
| Household finance | [Loans](../lib/src/loans.dart), [insurance](../lib/src/insurance.dart), [income data](../lib/src/income_data.dart) and [CPI pricing](../lib/src/cpi_pricing.dart) |
| Resources | [Assets](../assets/) include avatars, shop images, audio and bundled CPI data. [Localisation files](../lib/l10n/) supply both languages. |
| Web and cloud | [Web shell and icons](../web/), [SQL and Edge Function](../supabase/) |
| Verification | [Flutter tests](../test/) and [translation tools](../tools/) |

## Following a price through the app

The controller reads the [bundled CPI data](../assets/data/cpi_2d.json) and merges available cloud observations. A household keeps a snapshot of the selected month and category factors. The shop uses it to quote items and the engine uses it to calculate essential targets. This keeps a purchase and its receipt consistent across a save and reload. See [CPI pricing](CPI_PRICING.md) for the formula and import steps.

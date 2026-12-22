# RinggitSavvy

RinggitSavvy is a Malaysian household finance game built with Flutter and Dart for the web. Players manage a household one month at a time in English or Bahasa Melayu. A student might be saving for headphones on an allowance. A working adult might be deciding whether a higher salary will cover the cost of studying part-time.

The aim of this capstone project is to help players practise budgeting and see the consequences of their choices. At the end of each month, the game shows where the money went, which needs went unmet and how the household's wellbeing changed.

[Run locally](#run-locally) · [Game mechanics](docs/GAME_MECHANICS.md) · [Technical documentation](#technical-documentation) · [Changelog](CHANGELOG.md)

| Home | Shopping street | Utility receipt |
| :---: | :---: | :---: |
| ![Home showing income, projected monthly net and wellbeing](docs/images/home.png) | ![Shopping street showing a grocery target and a rice price comparison quest](docs/images/shop.png) | ![Itemised electricity, water and cooking gas charges for a Rumah Teres](docs/images/bills.png) |

## Run locally

Use Chrome and a Flutter installation with web support. The [locked dependencies](pubspec.lock) require Flutter 3.44 or later and Dart 3.13 or later within Dart 3. From the repository root, run the following commands for a guest session.

```sh
flutter pub get
flutter run -d chrome --web-port=53332 --dart-define=SUPABASE_URL=
```

Select **Play as guest**. The empty URL disables Supabase, so you can try the game without setting up an account or database. Guest progress ends when you reload or leave the session. For sign-in and cloud saves, follow the [installation guide](docs/INSTALLATION.md).

## Play your first month

1. **Create a household.** Choose **Randomise household** for a starting scenario or **Customise your life** to select an age and household tier. Enable **Play tutorial** on the review screen to try a practice month.
2. **Plan your spending.** Tap the balance on **Home** to see the projected amount left after bills. Check **Spending** for essential targets before visiting the **Shop**.
3. **Compare purchases.** For an adult household, compare the price per kilogram of two rice packs and see how a purchase affects your grocery target. For a school student, compare lunch options. Open **Quests** for other goals.
4. **Close the month.** Settle any outstanding utility bill, then select **End month & calculate results** on **Home**. Respond to the event and use the recap to plan the next month.

## What changes as you play

- **Income and education.** B40, M40 and T20 households start with different resources. Players can explore school allowances, tuition, job offers and career progression.
- **Prices and commitments.** The game uses Consumer Price Index data from the Department of Statistics Malaysia (DOSM) to adjust selected prices. Rent, instalments and insurance can affect several months of spending.
- **Progress and wellbeing.** The Budget Score rewards different decisions for students under 18 and adults. Players earn experience points (XP) and can track Health, Stress and Joy alongside their balance.

## Technical documentation

| Guide | What it covers |
| --- | --- |
| [Installation](docs/INSTALLATION.md) | Run in Chrome, configure cloud access or build for the web |
| [Architecture](docs/ARCHITECTURE.md) | Trace a decision from the interface to the game engine and saved state |
| [Database](docs/DATABASE.md) | Set up Supabase authentication, household saves and monthly history |
| [CPI pricing](docs/CPI_PRICING.md) | Reproduce price calculations and update DOSM data |
| [Localisation](docs/LOCALIZATION.md) | Maintain English and Bahasa Melayu text |
| [Testing](docs/TESTING.md) | Run automated tests and check the game manually |

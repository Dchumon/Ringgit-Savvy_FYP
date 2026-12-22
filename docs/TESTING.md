# Testing RinggitSavvy

[Project overview](../README.md) · [Installation](INSTALLATION.md) · [Development history](../CHANGELOG.md)

## Automated checks

From the repository root, resolve dependencies, run static analysis and execute the Flutter test suite.

```sh
flutter pub get
flutter analyze
flutter test
```

For a narrower check, run any of these commands from the same directory.

| Behaviour | Command |
| --- | --- |
| Budget Score, cash flow and essential targets | `flutter test test/game_balance_test.dart test/essential_spending_test.dart` |
| Savings, interest and loan repayments | `flutter test test/bank_test.dart test/personal_loans_test.dart` |
| Price snapshots and utility bills | `flutter test test/cpi_pricing_test.dart test/utility_receipt_test.dart` |
| Household saves, retries and conflicts | `flutter test test/cloud_save_test.dart test/supabase_save_test.dart` |
| Languages and screen sizes | `flutter test test/localization_test.dart test/screen_sizes_test.dart` |
| Ten-year household scenarios | `flutter test test/long_run_test.dart -r expanded` |

The [long-run tests](../test/long_run_test.dart) use scripted decisions and fixed random seeds to check game behaviour across changes in income, study and prices. The [cloud controller tests](../test/cloud_save_test.dart) use a test repository and the [Supabase save tests](../test/supabase_save_test.dart) simulate HTTP responses. Live access policies and cross-device restoration need a separate check.

## Guest walkthrough

1. Start [guest mode](INSTALLATION.md#guest-only), choose **Play as guest** and enable **Play tutorial** during setup. Complete the practice month and check that the new household starts separately.
2. Open **Spending** and note an essential target. Buy a grocery item and check the receipt, remaining target and cash balance. For an eligible item, refund it and check the restored amount.
3. In an adult household with a home, review the utility receipt, settle the amount due and confirm the outstanding total reaches zero.
4. End the month and compare the recap with the corresponding entry in **History**. Check the event cost, net change and Budget Score.
5. Switch to Bahasa Melayu in **Settings**. Check that the same household values appear with translated labels. Reload the page to verify that the language preference persists and the guest game ends.

## Cloud saves

Use a configured [test project](DATABASE.md) and a test account. Create distinct households in both slots, complete a month and wait for saving to finish. Sign out and back in on a second browser. Verify each slot's name, balance and history independently. Repeat with a second account to check that each account sees only its own records.

## User acceptance testing

The project recorded the close of participant feedback collection on 22 December 2026. The [dated entry](../CHANGELOG.md#update---22-december-2026) describes the scope of that milestone. Earlier entries record automated test results for individual versions.

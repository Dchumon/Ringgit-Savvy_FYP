# RinggitSavvy

A Flutter + Supabase Malaysian household finance simulation game. Players manage a randomized household income, respond to life events, buy goods and services, manage financed assets, complete tier-specific quests and grow from *Rumah Papan* to *Banglo Mewah*.

Choose **English** or **Bahasa Melayu** from the translate icon on the sign-in and household setup screens, or from **Settings** during play. The choice is stored on the current device, including for guests. Bundled translations cover screens, validation, shop descriptions, careers, quests, events, receipts, history, and help; no translation service or API key is needed. Existing Malay product names and branding are retained. Unknown messages supplied by an authentication provider remain in their original wording. Language changes leave saved game data and category identifiers intact.

Maintain English in `lib/l10n/app_en.arb` and Malay in `lib/l10n/app_ms.arb`, using the same message keys. New UI code uses generated accessors, for example `Text(appStrings(context).householdName)`. Messages with values use typed functions such as `appStrings(context).welcome(player.name)`; placeholders are declared in the English ARB metadata. Flutter handles ICU message escaping through `l10n.yaml`.

After editing translations, run `./tools/update_localizations.ps1`. This runs Flutter's `gen-l10n`, refreshes the compatibility lookup, and checks coverage. `untranslated_messages.json` reports missing translations. Generated files in `lib/l10n/generated` are output, not files to maintain by hand. `AppText` and `translate(context, text)` retain exact lookups for existing screen labels and saved English catalogue/quest/event values; dynamic UI sentences use generated functions with explicit arguments, without runtime sentence parsing. Saved category identifiers remain unchanged.

Run `flutter test test/localization_test.dart` to verify ARB coverage, placeholders, saved-text compatibility, preference persistence, and Malay screens. No automatic translation API is configured; new Malay wording is still supplied or reviewed during development.

## Update - 22 December 2026

### Update 4.0D - User acceptance testing completed

User acceptance testing is complete. Feedback collection through Google Forms has closed. The final capstone report will use the responses already collected.

Live Supabase access, cross-device saves and production deployment are tracked separately from participant testing.

## Update - 18 December 2026

### Update 6.5F - Final household setup refinements

- Choose between two setup cards with a refreshed Malaysian neighbourhood illustration. The recommended random mode keeps its three steps and the same odds on every roll (80% B40, 18% M40, 2% T20).
- Custom setup combines avatar and age into one character screen. It takes five steps, or four at age 18 when the game handles the next decision separately.
- Income labels explain B40, M40 and T20. The savings benchmark is separate from the salary range shown for each occupation.
- Edit the name or avatar from review without rerolling. Custom households can also revisit age, tier and school or work choices. Back cancels an edit. The review retains the starting budget and education details.
- Includes English and Bahasa Melayu, light and dark themes, and the existing 6.5 in-game release notes. No changes to saved data or financial calculations.

### Update 6.5E - Help Centre

- Open Help to replay the tutorial, search the Financial Glossary or follow six monthly steps. The layout adapts from a single column on phones to a three-column guide on desktop.
- Expand a feature or question for details. Student and adult Budget Score guidance follows the active household. The guide also covers Bank Seri Makmur, education, careers, wellbeing, housing, insurance, flights, bankruptcy and household income data.
- Available in English and Bahasa Melayu with light and dark themes. Gameplay and saved data are unchanged.

### Level and glossary improvements

- The Home level dialog shows rank, progress towards the next 500 XP level, age, birthday countdown and household tier. It displays active Budget Score streaks without promising an automatic tier change.
- The English and Bahasa Melayu glossary explains monthly shortfall and deficit with a shared RM 150 example. Both definitions open directly from Financial Insights after a negative month.

## Update - 17 December 2026

### Update 6.5A–6.5D - Bank Seri Makmur

- **6.5A – Shopping Street.** Bank Seri Makmur joins the street and shop directory with a matching illustrated storefront, Malaysian flag, coin emblem and two ATMs.
- **6.5B – Banking dashboard.** Review spending cash, savings and estimated monthly interest. Adults can open the existing loan comparison, repayment and early settlement screen at Bank Seri Makmur. The duplicate Loans card was removed from Spending. Under-18 players can save but cannot borrow.
- **6.5C – ATM transfers.** Each household has one savings account. Deposits start at RM 10 and withdrawals at RM 0.01. Transfers are free and move existing cash without recording income, spending or Budget Score points. Older saves start with zero savings. The balance travels in the existing household JSON, with no schema change.
- **6.5D – Monthly interest.** The game applies a simulated nominal rate of 2% per year divided by 12 to the savings balance at month-end, rounded to the nearest sen. RM 5,000 earns RM 8.33 in month one. The interest stays in savings and appears in monthly net and history. If cash falls below zero at close, the game automatically draws only the required amount from savings, including that month's interest. Bankruptcy occurs only if cash is still negative. Ordinary purchases require spending cash.
- English and Bahasa Melayu release notes include the bank. The previous 6.4F notes remain accessible in recent updates.

### Updates 6.4D and 6.4E - Student scoring and financial insights

- **6.4D – Under 18.** Staying within the allowance after month-end costs earns 30 points. Saving 20% earns 25 points, with proportional credit below 20%. The Shop practice lesson earns 25 points. Two other completed learning quests earn 10 each. Allowance and savings quests still award XP but never count twice towards the score. An idle month without expenses earns 55/100. Students can reach 100 without a purchase. Adult scoring is unchanged.
- Nine student lessons rotate monthly. Four additions cover saving RM150 for headphones over three months, repairing a phone, budgeting for an unexpected school trip and dividing an allowance over four weeks. These are practice decisions with no charge to the game balance. The game now has 58 reachable quests across profiles.
- **6.4E – Monthly recap.** Up to three insights highlight shortfalls, three consecutive deficit months, recovery, uncovered essentials, savings or a missed learning opportunity. Restaurant spending at 25% of available income and personal loan plus PTPTN payments at 30% trigger reminders. These thresholds are gameplay choices. The recap skips percentages without income and checks consecutive months in the current household's history.
- English and Bahasa Melayu are included in the same 6.4F release. No new penalties, external services or database changes are required.

**Verification for 6.4D and 6.4E** — All 342 tests passed, including student scoring, lesson rotation, saved progress, deficit streaks, recovery and a narrow Malay recap. Dart analysis found no issues. Translation coverage passed for 1,831 bundled entries and the local release web build succeeded.

### Updates 6.4A–6.4C - Spending, purchase details and avatars

- **6.4A – Monthly spending.** The dashboard shows available income (including any education reimbursement due), spending so far, tuition while studying and the same projected monthly net as Home. Tap the projection to review the monthly plan. The bar compares recorded spending with available income. The label can exceed 100% and a month without income shows a message instead of a percentage.
- **6.4B – This month's purchases.** Review product images, categories, quantities, paid unit prices and totals. Filter by category or sort by the newest purchase lines, highest or lowest total, or name. Expand a purchase for payment details, including restaurant charges. Refund eligible quantities at the original price. Home and vehicle payments stay under Assets. Spending without an itemised purchase, such as a utility receipt, appears separately when viewing all categories.
- **6.4C – Change avatar.** Tap the pencil on the Home portrait or choose **Settings → Change avatar**. Save applies to the selected household only. Cancelling leaves the existing portrait in place.
- These changes share the 6.4F release announcement and include English and Bahasa Melayu text. Existing saves, Budget Score rules and refund eligibility are unchanged.

### Update 6.4F - Bankruptcy and household restarts

- A negative balance at month-end ends that household's run. After the recap, players can review their final balance, income, net change, Budget Score, wellbeing and uncovered essentials. They can also open spending history, switch households or leave the session.
- Reopening a bankrupt household shows its final results again. For older saves, the game checks the balance before current purchases so an unpaid salary and an early utility payment do not trigger a false game over. If the last month's income and net are unavailable, those rows are omitted.
- **Start again** asks for confirmation. For accounts, the game waits for the cloud to mark just that household empty before opening setup. Leaving setup and returning still opens setup. The other household and existing spending history stay intact. Guest restarts clear the session's household and history.
- The reset reuses the existing save tables, version checks and write IDs. No Supabase schema changes are required. Failed or conflicting writes keep gameplay locked until a retry or reload.
- Added English and Bahasa Melayu release notes and regression tests for switching, cancelling, cloud failures, stale saves and narrow screens.

### Update archive

- Open **Settings → What’s new → Update archive** and expand a version group to see dated highlights in English or Bahasa Melayu. Recent updates 6.3, 6.2, 6.1 and 6.0 appear above the archive.
- The archive covers 1.0 through 5.6 using the dates in this changelog. It displays Update 1 and Update 2 as 1.0 and 2.0, keeps 2.1 and 2.3 together, and lists 4.0A, 4.0B and 4.0C individually. Planned work is excluded.
- Opening the archive leaves the saved announcement preference unchanged.

## Update - 16 December 2026

### Monthly recap

The money card groups available income and expenses with colour-coded icons. Payroll deductions appear under available income. Featured items and dining charges appear under purchases because those amounts are already included. A progress bar shows the monthly savings goal, with a trophy when reached or the amount still needed. Deficit months show how much came from savings.

### Insurance screen

**Assets → Insurance** shows each monthly price, covered event and payout limit. The monthly cost and projected net update as you select cover. Open **Details & examples** for exclusions, sample bills, a comparison with no cover and the source of the simulated figures. The premiums and payout rules are unchanged.

### Update 6.3 — What’s new

- The first regular Home visit for this release shows three highlights covering study after job loss, Seri Bayu Airport and loan repayments. The announcement waits until the tutorial and any required education choice are complete.
- Choose **Got it** or close the popup to play. **View all updates** and **Settings → What’s new** open the same page with the latest changes, recent releases and an expandable archive.
- English and Bahasa Melayu follow the selected language and theme. The app remembers the last announcement in local preferences across households. A different browser or cleared app storage can show it again. No Supabase writes or household save changes are needed.
- For a new release, update `releaseVersion`, highlights and history in `lib/src/screens/release_notes.dart`, then update both ARB files and regenerate translations.

### Update 6.0E - Education after job loss

- Open **Home → Education → Pursue tertiary studies** while looking for work. Dismissal still pauses an existing work-study programme so tuition does not restart unexpectedly. Select **Resume studies** to continue with the same completed months, qualification, fees and eligible funding.
- Adult enrolment keeps the current job search and income. It grants no salary or student allowance. KWSP and PTPTN remain available where eligible. Employer support requires full-time employment at enrolment. Losing a job ends future employer support and preserves any reimbursement already due.
- Studying alone adds no workload Stress. Combining study with part-time shifts or a full-time job adds 2 Stress per month. Leaving shifts keeps the programme active. To move from shifts and study into full-time work, pause study or leave the shifts first.

### Update 6.2 - Balance, saves and interface checks

- A new ten-year scenario follows one household through dismissal, resuming a degree, taking and leaving shifts, rehiring, graduation and ten annual trips across all nine route and cabin combinations. It reloads the household each month, checks the bank balance against the monthly result and verifies total tuition.
- Home-to-enrolment tests cover English at 1,100 logical pixels and Bahasa Melayu at 320 logical pixels in dark mode with 30% larger text. They check employer support restrictions, PTPTN selection, pausing and resuming.
- Month-end budget quests reuse the household's essential spending gaps and take-home pay. Score thresholds and insurance premiums remain unchanged.
- All 54 households in the balance simulation completed ten years each. Careful households had zero deficit months across 1,080 months. Frequent overspenders had 561 across 1,080 months. The separate renter and interrupted-study scenarios each cover another ten years.
- All 319 automated tests passed. Dart analysis found no issues and translation coverage passed for 1,715 bundled entries. Save tests use local data and simulated services. This test run did not cover live Supabase access or physical devices.

### View Loans and household arrangements

- **Assets → Household arrangements** now describes the current **Staying with family** setting. When it is on, the player has a stable place with family. When it is off, the player needs to arrange accommodation. This switch only appears when the household has no owned or rented home.
- **Shop → Bank Seri Makmur → Personal loans** shows the amount due at month-end and the total outstanding for personal loans, PTPTN and financed homes and vehicles. Rent is a separate expense. A new personal loan counts towards the outstanding balance immediately, with the first payment due the following game month.
- Active personal loans show repayment progress and the number of instalments left. Expand **Repayment details** for the original amount, annual flat rate and total repayment. Paid-off loans and financing appear together.
- Loan options appear side by side on wide screens and stack on small screens. While a personal loan is active, expand **Loan options** to compare the offers.

### Updates 6.1A and 6.1B - Seri Bayu Airport

Open **Shop → All shops → Lapangan Terbang Seri Bayu** to plan a return trip from Kuala Lumpur. Choose a destination, cabin and number of travellers up to your household size. Anyone can explore the planner. Booking starts at age 18.

These simulated return fares are in RM per traveller before the monthly transport CPI adjustment.

| Destination | Economy | Business | First Class |
| --- | ---: | ---: | ---: |
| Langkawi (LGK) | 240 | 680 | 1,250 |
| Kota Kinabalu (BKI) | 420 | 1,050 | 1,880 |
| Tokyo (HND) | 1,650 | 4,650 | 8,900 |

- **Check your budget.** The boarding pass shows what remains after bills, essential targets and fares. Random events and unpaid basket items are excluded. You can have enough money in the bank to buy a ticket and still face a monthly shortfall.
- **Review and confirm.** Reviewing a fare is free. Confirmation debits your bank balance once and records the fare under Services. Each household can keep one return trip per month. Remove tickets in Spending before month-end for a refund at the original price. Remove all tickets to change trips.
- **Wellbeing.** The preview shows the extra Joy and Stress effects within the monthly shopping limits. They apply once per retained trip at month-end. Other household decisions and events also affect the final scores.
- **Travel quests.** Adults can earn 45 XP for reviewing two destinations or 50 XP for solving a travel budget question. Neither requires buying a flight. Five monthly slots now draw from 54 reachable quests across player profiles.

**Verification for 6.1A and 6.1B** - All nine airport tests passed, including mobile and desktop booking, partial refunds, save restoration and month-end accounting. All 310 project tests passed. Dart analysis, translation coverage (1,690 entries) and the local release web build passed.

### Work-study planner

1. **Programme** shows the courses you can enter. Select a field and institution to compare monthly tuition, total fees, duration and workload. Expand **Entry requirements** to see how to unlock other courses, or **After graduation** to compare career options.
2. **Funding** lets you request employer support, KWSP savings or PTPTN where eligible. The preview separates your first payment, any later reimbursement and new loan debt. Funding decisions happen only when you select **Enrol**.

Use **Back** to adjust the programme without losing your selections. The planner excludes ineligible requests from the estimate and enrolment. The layout stacks on phones and uses a side-by-side cost summary on wider screens.

**Planner verification** - All 301 tests passed, including enlarged English and Malay phone layouts, reimbursement timing, back navigation and enrolment. Dart analysis, translation coverage (1,645 entries) and the release web build passed.

### Updates 6.0C and 6.0D - Qualifications and career planning

Expand the career preview in either study planner to compare job titles, salary ranges and hiring bonuses before enrolling. Only completed qualifications count. The game keeps a higher career level already earned through work.

| Highest completed qualification | Minimum job level | Hiring bonus (percentage points) |
| --- | --- | ---: |
| Foundation or A-Levels | Entry | +5 |
| Diploma | Entry (junior) | +10 |
| Degree | Experienced | +15 |
| Master's | Advanced | +20 |
| Master's with 36 paid months in the matching career | Lead in that career | +25 |

A matching field adds another 10 percentage points. Business & Finance matches business, Arts & Communication matches service, and IT, science and engineering match technical careers. These are game balance rules. Later job applications still require both interview answers to be correct. The displayed chance includes both correct answers and caps at 100%. Rejection blocks that specific role for the next three months.

Choosing work after full-time study uses the new starting level. Work-study graduates keep their salary until they accept a promotion or secure another role, including a higher position in their current career. Players can reach executive through promotions without tertiary study.

**Verification for 6.0C and 6.0D** - All 300 tests passed, including career previews in English and Malay, qualification bonuses, saved experience and a ten-year simulation for each of 54 households. Dart analysis, translation coverage (1,629 entries) and the local release web build passed.

### Updates 6.0A and 6.0B - Education pathways and tuition

At age 18 choose **Diploma**, **Pre-university** or **Work**. Pre-university offers Foundation (12 months) and A-Levels (18 months). Finishing either unlocks a degree, a diploma or work. Diploma holders can enter the workforce or continue to a degree. A degree unlocks a master's through work-study.

- **Credit transfer.** With a diploma in the same field, the game shortens a 36-month degree to 24 months and charges two thirds of the full tuition, rounded to the nearest sen. For example, a private IT degree costs RM 30,000 with the transfer and RM 45,000 without it. A field change or an older diploma with no recorded field keeps the full 36 months. This is a gameplay shortcut. Actual credit transfers depend on course mapping and institutional rules. See the [MQA credit transfer FAQ](https://www.mqa.gov.my/new/faq_credittransfers.cfm).
- **Before enrolling.** Open the field selector to compare total fees at your chosen institution. Review the monthly cost and funding limit before committing. The first-month preview includes any chosen shifts and estimates the shortfall if aid is declined.
- **Working adults.** The same degree prerequisites apply while working. Pre-university work-study only offers employer support. The full-time game offers PTPTN for private Foundation, but excludes public Foundation and A-Levels. These are simplified game settings.
- **Saved households.** Existing students keep their fees, duration, funding decisions and progress. The game records the active field separately from the completed qualification and its field. Random households can have no education history or start partway through a valid pathway. Hiring and promotion rules are unchanged.

The education section below contains the complete fee table. Run `flutter test test/education_pathways_test.dart test/education_test.dart` to check progression, funding and the English and Bahasa Melayu layouts.

**Verification for 6.0A and 6.0B** - All 295 tests passed, including ten years of simulation for each of 54 households, field-specific fee calculations, credit transfer, saved progress, English desktop and enlarged Malay mobile layouts. Dart analysis found no issues, the translation audit passed for 1,618 entries and the local release web build succeeded.

### Choosing a path at 18

- Players can compare three illustrated paths. The available choices change after graduation. Switching between public and private institutions updates the fees and duration.
- The first-month preview shows how much of the RM 900 allowance and any take-home shift pay will remain after tuition, before living costs. If tuition is higher, the preview shows the shortfall.
- Selecting funding compares the outcome if all requests succeed with the amount left without funding. The preview separates PTPTN debt from family support and scholarships. Actual approvals still happen at enrolment.
- The page uses a single column on phones and puts the preview beside the choices on wider screens. Funding details and glossary explanations are available from the information buttons.

### Update 5.6 - Monthly price challenges

The Shop now rotates the **+40 XP** comparison quest through ten topics. Open the highlighted challenge to see eligible items together, even if they come from different shops. Inspect any two different products on that list to earn XP immediately. No purchase is needed. The progress button opens the next unchecked item.

| Month in cycle | What to compare |
| --- | --- |
| 1 | Rice prices per kg for adults, lunch choices for younger players |
| 2 | Nasi lemak and roti canai |
| 3 | Bus, train or ride-hailing fares |
| 4 | Teh tarik, bubble tea or lemon tea |
| 5 | A first-aid kit and a thermometer |
| 6 | Final restaurant prices for a chicken burger and chicken chop |
| 7 | Shampoo and body wash |
| 8 | Kuih and a fruit cup |
| 9 | Monthly music, video or digital book passes |
| 10 | A pack of eggs and ready-made sandwiches |

The cycle moves forward at month-end even if the quest is unfinished. Nine other topics appear before a repeat. A saved rice or lunch quest keeps its current progress and moves to breakfast next month. The existing save format stores the active quest and checked items.

Five slots remain on each board, with 52 reachable quests across player profiles. The game filters out related tasks such as a second fare comparison. General browsing quests ask for items outside the current price challenge. Reopening an item, reloading or closing the month cannot award the same 40 XP twice.

**Verification for 5.6** - All 281 tests passed, including 21 months each for an adult and a younger player, partial progress after reload, a legacy rice quest and the cross-shop breakfast shortcut. Dart analysis found no issues. Translation checks passed for 1,570 entries and the local release web build succeeded.

## Update - 15 December 2026

### Update 5.5 - Long-term gameplay, cloud saves and screen checks

**Batch A · Household budgets**

The game rounds bank transactions, instalment deposits, outstanding principal and event costs to the nearest sen. The deposit preview uses the same calculation as checkout. The payslip simulation also corrects low-wage SOCSO and EIS bands. The payroll assumptions and limitations in 5.2 still apply.

All 54 scripted households finished ten years. The table counts months when spending exceeded income. Each cell covers three runs of 120 months each.

| Household tier | Careful | Typical | Frequent overspending | Frugal | Work and study | Job search |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| B40 | 0 | 6 | 178 | 0 | 2 | 10 |
| M40 | 0 | 1 | 199 | 0 | 0 | 6 |
| T20 | 0 | 0 | 200 | 0 | 0 | 7 |

The simulation uses fixed random seeds, households of one to three people, a paid-off home, 3% annual price growth for selected categories and automatic acceptance of promotions. It checks balances, forecasts, spending history, EPF savings and save restoration every month. Across all 54 households, the original ten-year simulation recorded 162 promotions, 9 returns to work, 9 graduations and 1,253 events with an insurance payout. A separate 120-month renter scenario checks dismissal, unemployment, rehiring and loan payoff.

Careful households had no shortfalls. Frequent overspenders had shortfalls in 577 of 1,080 months. Budget Score thresholds and insurance premiums remain unchanged pending player feedback. These scenarios measure game behaviour under scripted choices and do not predict real household outcomes.

**Batch B · Saves and performance**

- Each household slot checks the cloud version before writing. A stale session warns the player before reloading would discard local changes. Rapid saves for the same slot share the latest waiting snapshot.
- Monthly results travel with the household save until spending history catches up. If the history request fails or its response is lost, the game checks for the original record before retrying. Older saves can load without these extra fields.
- Save and history writes remain separate. Reloading before the household save succeeds can still lose unsynced progress. Tests use a simulated Supabase service for both household slots. These tests did not verify live permissions or simultaneous use across devices.
- The town screen waits for a shop to open before pricing its products. Across 40 town rebuilds, product price requests fell from 5,320 to zero. Opening a shop and changing CPI still refresh prices. Inactive tabs pause animations.

**Batch C · Layout and language**

Home scores wrap on narrow screens. Wider screens keep spending, shopping, assets and history within readable widths. Widget tests cover all five tabs, a restaurant menu, Settings and 120 months of history at 320, 390, 430, 768, 1024, 1366 and 1920 logical pixels. They use English in light mode and Bahasa Melayu in dark mode with 30% larger text.

Run `flutter test test/long_run_test.dart -r expanded` for the simulation table. Run `flutter test test/shop_performance_test.dart test/screen_sizes_test.dart test/supabase_save_test.dart` for focused performance, layout and cloud checks.

**Verification for 5.5** - All 277 tests passed. Dart analysis found no issues, the translation audit passed for 1,552 bundled entries and the local release web build succeeded. The uncompressed main JavaScript file grew from 4,246,214 to 4,255,261 bytes. The shop measurement counts work avoided during play and does not measure device frame rates or download speed.

### Update 5.4 - Financial literacy in everyday decisions

- The adult tutorial now highlights the payslip when the practice household has wages. Players can compare gross wages and available income, then try insurance in Assets and watch the budget change. Both steps can be skipped. Retrying restores the practice household without changing the real save.
- Three new rotating XP quests bring the pool to 43. Compare final prices at two different restaurants, open a payslip or solve a clinic bill that includes the premium. None requires buying a product or signing up for cover. Eligible quests still rotate across five slots each month.
- The searchable English and Bahasa Melayu glossary now explains SST, PCB, SOCSO/PERKESO, EIS/SIP and insurance premiums. Open the explanations from restaurant receipts, the payslip calculation or the insurance screen.
- The monthly recap identifies restaurant charges already included in spending. When insurance pays, players see the original event bill, the amount covered and their share. The preview for each repair option uses the same calculation as the final bill.

### Update 5.3 - Optional household insurance

Adult players can open **Assets → Insurance** to compare monthly net with and without cover. Select a plan and save before ending the month. Both plans start off, including on older saves. Closing the sheet discards unconfirmed changes.

| Fictional plan | Monthly premium | Covered event | Maximum payment per event |
| --- | --- | --- | --- |
| Medical | RM 30 | 80% of an unexpected clinic bill | RM 500 |
| Vehicle | RM 25 | 60% of either car breakdown option | RM 750 |

Premiums are deducted once at month-end, even in quiet months. The selection renews until changed. Vehicle cover requires a car and ends when the household sells its last car. Adult students can also encounter these events. Routine healthcare, shopping and other transport events are excluded.

For a RM 200 clinic visit, medical cover pays RM 160. Spending history records the remaining RM 40 as the life event and RM 30 as the premium. Buying a policy does not count towards a healthcare target.

**Source of insurance figures** — Ringgit Savvy uses fictional premiums, coverage percentages and payout limits chosen for playtesting. The values are defined in the `Cover` enum in `lib/src/insurance.dart`. They do not come from insurer quotes, official rate tables or the monthly CPI data. Players can see this explanation in **Assets → Insurance** and the glossary.

**Verification for 5.3 and 5.4** - All 263 tests passed and Dart analysis found no issues. The translation audit passed for 1,549 bundled entries. Checks covered monthly charges, cancellation, payout caps, older saves, selling the last vehicle, repair previews and spending history, tutorial retries, 43 reachable quests, and the insurance screen at 320, 390 and 1040 pixels. The local release web build passed. This verification excluded live account checks and production deployment.

### Update 5.2 - Monthly payslip and take-home pay

- Tap the income amount on **Home** or open the payslip from the monthly plan. Players can see their main salary, part-time wages, allowance, employee EPF, SOCSO, EIS and estimated income tax (PCB). Expand the calculation to see how the game estimates tax.
- The monthly budget, spending history, savings quests and Budget Score use take-home pay. Job offers, career earnings and income eligibility for loans still use gross pay. An offer or change of shifts previews how much the player could spend.
- The game estimates contributions for each job separately. It combines wages for tax and excludes school and student allowances. At month-end, both EPF shares go into savings. The existing education allocation of 3% of wages comes from that total, with the remainder going to retirement. Older saves start with zero in the new retirement balance and keep their existing education balance.
- The estimate annualises the current month's wages and uses YA 2025 resident bands, individual relief, capped EPF and social security relief, and the individual rebate. It omits year-to-date adjustments, bonuses and household-specific reliefs. Actual payroll deductions can differ.

Reference material for the simulation includes [HASiL tax rates](https://www.hasil.gov.my/en/individu/kadar-cukai/), [tax reliefs](https://www.hasil.gov.my/en/individu/pelepasan-cukai/), [KWSP contributions](https://www.kwsp.gov.my/en/member/overview/contribution) and [PERKESO contributions](https://www.perkeso.gov.my/en/uncategorised/778-contributions.html).

### Update 5.1 - Malaysian restaurants and itemised receipts

The town has two new illustrated storefronts and 16 new food and drink illustrations across three menus. The menus use the existing product cards, comparison tools and basket controls. Each card shows the final price including applicable charges.

| Restaurant | Charges in the game | Monthly effect before shopping caps |
| --- | --- | --- |
| Warung Sudut Kita | Menu price only | +1 Health, −1 Stress, +1 Joy |
| Ayam Express | 6% service tax | −1 Health, −1 Stress, +2 Joy |
| Dapur Seri | 10% service charge and 6% service tax | −2 Stress, +3 Joy |

- Each restaurant affects wellbeing once per month when the player keeps at least one item from it. Buying more portions still costs money.
- Both percentages use the CPI-adjusted menu price. Each charge rounds to the nearest sen per item. A RM 28.00 meal at Dapur Seri costs RM 32.48, including RM 2.80 in service charge and RM 1.68 in service tax. The tax excludes the service charge. See the [Royal Malaysian Customs service tax FAQ](https://mysst.customs.gov.my/faq-services-tax/).
- Dish details and the basket show paper-style receipts with dot-matrix amounts. A mixed basket separates the receipts by restaurant. Players can reopen individual receipts in **Monthly purchases** and refund quantities at the amount actually paid. Older purchases keep their original prices.
- Both updates support English and Bahasa Melayu.

**Verification for 5.1 and 5.2** - All 250 tests passed, Dart analysis found no issues and the release web build included all 18 new images. Checks covered mixed baskets, partial refunds, receipts after reloading a save, deductions, EPF balances and 12 quiet months per household tier. Layout checks covered 320, 390 and 1040 pixel widths in English light mode and Malay dark mode.

### Update 4.0B - Household setup and review

- **Review your household** shows the first month's income, essential costs, tuition where applicable and the amount left or short. Starting savings appear separately. The estimate uses current game prices when available and excludes optional purchases and life events.
- Random households show the actual starting home, vehicle, job, qualifications and study progress. A second job shows its share of monthly income and its Stress cost. Tap the portrait to change avatars without rerolling. Expand the career chances section to see the odds.
- Custom households show a salary range or the selected part-time pay. Younger players see their school and allowance, and 18-year-olds see the upcoming work or study decision.
- The budget and background sit side by side on wider screens and stack on phones. The tutorial switch and start button stay visible as you scroll. The setup steps, avatar picker and review support English and Bahasa Melayu.

### Update 4.0A - Budgeting, wellbeing and progression

- Every essential must be covered for a Budget Score of 80 or higher. Missing a target caps the score at 79. Larger routine shortfalls carry a steeper penalty up to 50% of income. The game rounds monthly net to the nearest sen before scoring and keeps early debt settlements separate from routine spending.
- A missed target or routine deficit adds at least 1 Stress before workload. Scores below 35 add at least 2 and dismissal adds at least 8. These minimums do not stack. Stress is capped at 100 and recovery choices remain available. Work and study still add 2 Stress together, and combining a full-time job with a side job adds 4.
- A job warning pauses new promotion offers until the player recovers. Skipping essentials no longer earns controlled-spending credit in hiring history. Job seekers can still use savings to cover essentials.
- Randomly assigned homes use the same utility rates as purchased homes. New quests use the upcoming month's prices, available cash and work or study commitments. The monthly recap explains missed targets, deficits and job warnings.

**Verification for 4.0A and 4.0B** — All 240 tests passed, Dart analysis found no issues and the web release build succeeded. Tests compared estimates with quiet first months across 300 random starts and followed each household tier for 36 months. Visual checks covered 320, 390 and 1280 pixel layouts, English and Bahasa Melayu, and light and dark themes.

### Update 3.1 - Avatar expressions and reactions

All eight portraits react to the household's wellbeing on Home, in Settings and in the practice guide. Tap the wellbeing meters on Home to see the current mood and a short tip in English or Bahasa Melayu. Tap the portrait to change your avatar as before.

| Expression | When it appears |
| --- | --- |
| Tired | Health is 20 or below. |
| Worried | Stress is 80 or above. |
| Feeling down | Joy is 20 or below. |
| Cheerful | Joy reaches 80, or Health and Joy both reach 60 with Stress at 40 or below. |
| Steady | The scores fall outside those ranges. |

Recovery thresholds take priority. When more than one score needs attention at the same level, the portrait checks Health first, then Stress, then Joy.

The monthly and practice recaps show a short reaction to the result. A dismissal takes priority over other events. Graduation gets a proud smile for each qualification, including work-study. A job warning causes concern and a new achievement gets a celebration. Accepting a promotion triggers an excited reaction. Home continues to reflect the current scores.

The portrait blinks and moves briefly on entry or a mood change. Reduced motion keeps it still. Expressions use the existing avatar ID and wellbeing scores, so no save migration or scoring changes are needed.

All 227 automated tests passed, Dart analysis found no issues and the web release build succeeded. Visual checks covered all 72 avatar and expression combinations.

### Update 3.0 - The Home scene

- The balance card shows the current home, including homes from randomised starts and the practice month. Each of the nine housing options has its own illustration. Living with family and having no stable housing have separate scenes.
- The most recently acquired car appears outside. Selling it reveals the previous car if the household still owns one. The scene uses the existing asset list, so older saves need no migration.
- Tap the lighting icon to preview **Daytime**, **Sunset** or **Night**. **Follow device time** switches at 06:00, 18:00 and 20:00 local time. A manual preview lasts while the dashboard is open and leaves game time, scores and account data unchanged. All controls are available in English and Bahasa Melayu.
- Moving home changes the illustration when you return to Home. Clouds, palms and birds move briefly on arrival. The animation stops after seven seconds, pauses off the Home tab and respects reduced motion. Tap the balance or projected monthly net to open the monthly plan.

### Update 4.0C - Stability and regression checks

- Password recovery tests now use isolated preferences and local economic data fixtures. They exercise the existing password validation and recovery flow.
- Home draws the street separately from the animated sky. Small basket thumbnails request a smaller image decode. The image test opens each bundled storefront and product illustration.
- Save tests cover older household data, moving between rentals, vehicle sales, queued saves and restoring both household slots. The Supabase client test uses simulated HTTP responses. Live account access, database permissions and delivery of recovery emails still need a separate deployment check.
- All 221 automated tests passed, Dart analysis reported no issues and the Flutter web release build succeeded. Dashboard previews were checked at 320, 390 and 1280 pixels wide.

### Updates 2.1 and 2.3 — Shopping street and checkout

- **Storefronts.** Eight shops now have distinct Malaysian building designs and a Jalur Gemilang outside each one. Look for the timber warung at Warung Sudut Kita, the canopy stalls at Bazar Pelangi and the Peranakan shophouse at Kedai Kitar. Stesen Merpati, Hospital Seri Bayu and Motor Kenari keep their original artwork. Open **All shops** beside the map kiosk to browse the directory.
- **Product cards.** The layout adapts to the available width and text size. Use the cart button to add one item and see the quantity change. Tap the product for details and quantity controls. The existing product artwork stays in place for Update 2.2.
- **Compare.** On supported products, compare two options side by side and change the second option from the list. Prices use the household's current CPI snapshot. Basket items show the projected monthly net and extra wellbeing points for adding one unit. Rice also shows the price per kilogram. Viewing the comparison counts towards relevant quests.
- **Checkout.** The basket offers a cheaper swap when available for rice or a school backpack. It preserves quantity and recalculates costs, essentials and wellbeing before payment. The checkout preview shows remaining cash, projected monthly net and progress towards the savings goal.

### Update 2 — Financial decision-making

**Phase 5 · Product choices.** Seri Pagi now stocks instant noodles, fragrant rice, frozen chicken rice, local fruit, tofu and rolled oats. All three 5 kg rice packs cover the same grocery need. Compare the price per kilogram of any two to earn the adult comparison reward. The premium pack adds 1 Joy.

**Phase 7 · Three new destinations.** Use the storefront icon on **Shop** to open **All shops**. The 12 new items across the town have individual illustrations and CPI-adjusted prices.

| Destination | What to try |
| --- | --- |
| Bengkel Maju | Compare laptop and shoe repairs with replacement costs. Phone and home repairs are here too. |
| Kedai Kitar | Browse a used laptop, a second-hand backpack and a denim jacket. The backpack counts towards the school supplies quest. |
| Ria Arena | Compare karaoke, roller skating, bowling, cinema and other outings. Check the cost and wellbeing changes before booking. |

Product cards show the price and any wellbeing effects. Tap **+** on the basket icon to add one item, or open the item for details and quantity controls. The basket previews the combined shopping effects at month-end. Each distinct product counts once, with a maximum gain of 4 Health and 4 Joy and a maximum reduction of 4 Stress per month. Refunding the last unit removes its effect. Financial pressure and workload still influence the final scores.

**Phase 9 · Life events across months.** Check the projected monthly net for each choice before deciding. A laptop breakdown lets adults repair, buy used, buy new with a warranty or borrow a laptop for one month. Postponing schedules a RM240 callout and a wellbeing penalty, with extra Stress for students. Keep a laptop repair or used laptop purchase through the following month-end to avoid both. The fridge event also carries over to the next month, with less Stress after an urgent repair or an extra trip after waiting.

Home shows any pending consequence. Its cost is included in the monthly plan, basket forecast and spending history. Each consequence applies once, survives reloading and can be followed by another event. Older saves start with no pending consequence.

## Update - 14 December 2026

### Home, utility receipts and tutorial (Phases 1–3)

- **Home** now uses a compact layout on phones and two columns on wider screens. The illustrated dashboard separates the current **Bank balance** from **Monthly net before event**. Open **Monthly plan** to see how income, spending and bills affect that projection. Budget Score, Health, Stress, Joy and outstanding needs are visible alongside shortcuts to Career, Education, Bills and History.
- **Utility receipts** now resemble printed bills, with serrated edges, dot-matrix lettering and amounts, dotted dividers, a barcode and a paid stamp. Itemised charges and credits for earlier utility purchases explain the remaining amount due.
- **Practice month** advances as players use the controls. A pointer and **Show me** help them find the next action. Players tap their bank balance to review the plan, compare prices, check out, review purchases, check wellbeing, complete a quest and respond to a life event. They can also try a refund. Adults practise paying a utility bill. Younger players work with an allowance.
- **Feature guides** explain how to compare part-time pay and workload, check study funding, review loan repayments and understand the monthly cost of an asset.
- Players can go back, skip a step, exit at any time or select **Replay tutorial** in Settings or Help. Retrying the same event lets them compare how different decisions affect their balance, Budget Score and wellbeing without changing their saved household.

### Update 1 — Gameplay engagement (Phases 4 and 8)

- **Monthly Quests** draws five distinct goals each month from 40 possible objectives. Three reflect the household's circumstances, including age, income, education, employment and debt. The other two are a Shop price comparison and a rotating shopping lesson.
- Comparing rice packs or school lunches earns XP immediately. Other rewards are settled at month-end. Progress updates as players act, and refunding an item can undo progress on a purchase goal. Practice challenges let players compare baskets, study funding gaps and total repayments without spending money.
- **Achievements** tracks eight milestones across months. Each awards bonus XP once per household. Older saves start with empty achievement progress. The month-end recap highlights new unlocks.
- **Workload Stress** now applies once after the minimum Stress increase for a poor month or dismissal. A stress-relieving event can no longer erase the extra pressure of juggling commitments in those months.

| Achievement | How to unlock | Bonus XP |
| --- | --- | ---: |
| First Thousand | Build RM1,000 in savings from completed months | 100 |
| Five figures | Build RM10,000 in savings from completed months | 300 |
| Debt Free | Pay off the last outstanding loan, asset instalment or PTPTN balance | 150 |
| Graduate | Complete a tertiary programme during play | 200 |
| Climbing the Ladder | Accept a promotion | 150 |
| Balanced Life | Finish three consecutive months with Health and Joy each at least 60 and Stress at most 40 | 150 |
| Financial Survivor | Get hired while looking for work after losing a job | 120 |
| Emergency Ready | Hold three months of current essentials in both tracked savings and available bank balance | 200 |

Savings progress grows by the monthly surplus only when all essentials are covered. Deficits reduce progress to a minimum of RM0. Starting cash, borrowing and asset sales do not count towards savings milestones.

**Test coverage.** Quest tests simulate 900 household-months across B40, M40 and T20 profiles, check that all 40 objectives can appear and verify that reloading preserves the five assigned quests. Widget tests cover English and Bahasa Melayu on phone and desktop layouts.

## Planned updates

**Update 2.2** will refresh product illustrations in batches. The storefront and interface changes can be used independently.

A food court, fitness centre and bookstore remain possible additions after the first three new shops.

## Update - 9 December 2026

### Quests redesign

- The **Quests** tab shows monthly completion in a banner and highlights each XP reward on a colour-coded card. Cards display in two columns on wide screens and stack on phones.
- Budget quests list remaining requirements and show when they are checked at month-end. Other quests display progress, and the shopping practice button opens the scenario directly from the tab.
- All 11 focused tests passed, including the phone and desktop layouts and opening a shopping practice scenario from the Quests tab.

## Update - 8 December 2026

### Financial glossary

- Open **Help > Financial Glossary** to search ten entries in English or Malay. KWSP and EPF find the same entry; English and Malay term names are searchable in either language.
- Each entry separates its plain-language meaning from its effect in Ringgit Savvy. Contextual information buttons explain education funding, loan terms, Budget Score, household income groups and wellbeing without changing game decisions.
- The glossary follows the app theme and uses scrollable dialogs.
- Definition references: [PTPTN education loans](https://www.ptptn.gov.my/pinjaman-pendidikan/), [KWSP education withdrawal](https://www.kwsp.gov.my/en/member/life-stages/education-withdrawal), and [DOSM household income technical notes](https://storage.dosm.gov.my/technotes/hies_income.pdf). Game funding and scoring descriptions reflect the local simulation, rather than real-world approval promises.
- Focused glossary widget tests cover English/Malay mobile search, empty results, clearing search, dialog dismissal and preserving a selected funding choice with enlarged text.

### Clearer CPI labels

- In **Spending → View inflation by category**, each card displays CPI in points and labels the percentage as **Change vs same month last year**. If the earlier comparison is unavailable, the card still shows the current CPI.
- A guide in English and Bahasa Melayu explains the base period and gives a ringgit example. At +1.7%, a basket that cost RM100 in the same month last year would cost about RM101.70 now.
- All 14 focused CPI and Spending tests passed, including the narrow-screen check. The broader translation audit flagged existing missing entries elsewhere in the game.

### Proposed work and study changes

- The proposal lets players add one part-time job alongside full-time employment while keeping their main salary and career progress. Players could take on up to two commitments at a time.
- Suggested values for playtesting are +2 Stress at month-end for combining study with work and +4 for combining a full-time job with a part-time job. The job offer would preview monthly pay and workload, and the monthly recap would show the workload's contribution to Stress.

## Update - 5 December 2026

- **Animated shopping town.** Open **Shop** and tap a cartoon destination. Seri Pagi sells groceries, Stesen Merpati offers tickets and passes, Hospital Seri Bayu lists healthcare supplies and services, and Motor Kenari sells cars to adults. The town also has a café, pharmacy, bazaar and property and services office. All destinations share a basket and a catalogue search. Shop entrances, vehicles, basket feedback and quest progress respect reduced-motion settings.
- **Optional shopping ideas.** The rotating cards cover groceries, outings, transport, school supplies and school lunches. Each gives the player a relevant action. The outing card shows the projected balance after bills and essentials, and opening an outing shows its effect on that balance. The tutorial now directs players to Seri Pagi. Suggested essentials are available from the basket.
- **XP quests.** The Quests tab shows the active count, and the Shop highlights the current comparison quest with a star, reward and progress bar. The ten-month rotation starts with rice for adults and lunch options for younger players. Each challenge awards 40 XP once per month without requiring a purchase. Other quest rewards are paid at month-end. New practice scenarios cover school lunch allowances, saving for a school bag, preparing for an annual bill and comparing total loan repayments.
- **Household essentials and wellbeing.** Under **Assets → Household arrangements**, adults can set household size and describe their housing and travel options. Grocery and healthcare targets reflect household size, income tier and monthly CPI, while youth essentials are covered by guardians. Both 5 kg rice packs contribute equally to grocery coverage, even though the value pack costs less. Unstable housing lowers wellbeing more than unreliable transport, and reliable alternatives such as walking, shared rides or public transport can cover travel needs.
- **Monthly recap.** An illustrated header highlights Budget Score, and separate tiles show monthly net and XP. The essentials card lists exactly how much each category fell short. Unfinished quests expand to show details, including the remaining requirements for budget and savings goals. Wellbeing changes have colour-coded badges, with a drop in Stress shown in green. The month's life event has its own card.
- **Verification.** The shopping town changes compiled for web and passed 30 focused shop and household tests. After the recap update, all 35 tutorial, localisation and cloud-save tests run for that update passed. A password-recovery test also failed on the original code during the broader shopping town test run.

## Included features

- B40, M40 and T20 household scenarios with starting savings based on DOSM percentile data
- Age progression, school profiles, youth allowances and a study or work choice at 18
- Automatic monthly spending totals by category
- Spending pie chart with category amounts and percentage shares
- Category inflation page with year-on-year DOSM CPI rates
- Interactive life events and scheduled asset payments at month end
- Budget Score, XP, levels, class promotion and demotion
- Color-coded Household Wellbeing meters for Health, Stress and Joy
- Custom or weighted random household setup, with an optional, replayable practice month
- Responsive shop pages with up to nine items, category filters, a shop directory and basket previews
- Illustrated shop items and an age-appropriate student catalogue
- Interactive home/car assets: settle financing, sell, or end tenancy
- Custom Ringgit Savvy logo on the welcome screen, in the game header, in the browser tab and on web app install icons
- Selectable yellow, green, blue, red and black themes, compact dashboard tiles and light/dark mode
- Five monthly quests drawn from 40 objectives and eight persistent household achievements
- Positive/negative month sound effects, dark mode and game-over guidance
- Supabase JSON save state plus normalized monthly history and RLS
- Guest play, email/password registration and login, and Google sign-in
- Monthly spending history with category breakdowns, events and asset payments
- DOSM CPI category pricing with a saved monthly snapshot and offline data fallback
- Mandatory monthly utility receipts with credit for utility purchases already paid
- English/Bahasa Melayu switching with a saved device preference and generated Flutter localization
- Fixed salary offers, independent career promotions, and saved Junior/Senior job history
- Colorful household setup cards and a career popup with job counts, salary earned and rank progress

## Update - 3 December 2026

- **Random household review.** Starting tier odds appear when **Randomise household** is selected and remain visible on review. Per 100 rolls, the chances are 80 for B40, 18 for M40 and 2 for T20. Ages range from 19 to 30. Experienced and Advanced careers become more likely with age, and the expandable **Starting career chances** card shows the odds for the age drawn. Entry-level, Experienced and Advanced each have a percentage and a bar.
- **Starting assets.** Each new randomised household receives one fully paid home and one fully paid car from the existing shop catalogue. The starting household group determines the pool. Players can preview both assets on review, reroll them with the household and keep the displayed pair in their saved game. The assets leave the starting cash intact.
- **Reveal and reroll.** The review briefly highlights the tier before revealing the household details. Reduced-motion settings show the result instantly. **Reroll household** draws a new age, tier and career while keeping the player’s name and avatar. Going back and returning to review preserves the current result.
- **Career progression.** The existing career paths now have five levels, with Lead and Executive following Advanced. Career cards show pay and the next role, and Home shows progress toward the next promotion.
- **Part-time work.** Players aged 18 and above can explore part-time jobs from **Career profile** on Home or select one while enrolling in study. Café crew, shop assistant and event crew each have a coloured card, an icon and a selection checkmark, with monthly pay, shifts and hours shown together.
- **Job switch confirmation.** Selecting a part-time job shows current pay, new pay and the monthly difference. The comparison flags any promotion progress, pending offer or employer study benefits affected by the switch. **Confirm job choice** applies the switch. Cancelling or going back keeps the current job.
- **Household review backdrops.** The first setup page uses the shared Malaysian neighbourhood. Review shows a flat courtyard for B40, a terrace street for M40 or a garden neighbourhood for T20. Each scene scales proportionally.
- **Starting household group.** B40, M40 and T20 affect starting resources and stay fixed during play. Older saves use their saved group. Pay follows the job and career level. Budget performance contributes to scores, XP and ranks, while eligible salaried workers receive a promotion offer after 12 months at entry, 18 at experienced, 24 at advanced or 36 at lead.
- **Clearer screens.** Setup, Home and Careers use shorter copy and fewer repeated headings. The setup screen includes an illustrated Malaysian neighbourhood and a caption for the selected mode. The Groceries tutorial hand has more space so it stays visible while pointing to the category.
- **Colour theme at sign-in.** The palette icon beside the language selector previews and applies the chosen theme for guests and signed-in players. Returning players who leave the picker alone load their saved household theme.

## Update - 2 December 2026

- **Household avatars.** Choose from eight illustrated Malaysian portraits or randomise the avatar. Random household setup also picks a portrait. Change it later from Home or Settings. The choice saves with the household, and older saves load a default portrait.
- **Avatar layout.** Labels wrap inside their cards, the picker adapts to smaller screens, and the portrait and edit icon are vertically centred on the Home profile card.
- **Guided household setup.** Setup is split into steps. **Next** slides the current step left, **Back** retains the player’s choices, and a review screen shows the full setup before play.
- **Animated tutorial guidance.** Enable **Play tutorial** on review to see a pointer for **Start practice month**. During practice, the hand highlights controls for groceries, checkout, refunds and ending the month. The highlight follows both compact and full-width buttons.

## Update - 1 December 2026

- **Budget Score and Household Wellbeing.** The former Household Health Score is now called Budget Score. Its calculation still drives XP and household progression. Home displays separate 0–100 meters for Health, Stress and Joy. Health responds to essential spending coverage, and Stress rises when the household spends more than it earns or its balance falls below zero. Lower Stress is better.
- **Scenario trade-offs.** Choices show their cost and any direct wellbeing effects before the player commits. In a quiet month, resting at home lowers Stress, while a free family outing raises Joy. The month-end recap shows the new meter values and how much each changed.
- **Household setup modes.** **Customise your life** lets players choose their age, tier and applicable career or school settings. **Randomise household** is marked as the recommended way to play. It rolls **B40 at 80%, M40 at 18%, and T20 at 2%**, alongside a starting age of 19–30 and an entry-level career. Players can name their household in either mode. These percentages are gameplay settings.
- **Save compatibility and validation.** Wellbeing is stored in the existing player JSON, and older saves receive starting meter values while retaining their Budget Score. Dart checks verified all 100 tier rolls, scenario effects, score bounds and save compatibility. English and Bahasa Melayu translation coverage passed. The Flutter widget test runner could not connect locally, so the UI still needs a visual playthrough.
- **Tertiary studies screen.** From **Home → Pursue tertiary studies**, choose a programme and a public or private institution. Monthly tuition before funding and programme duration update as you make selections. The funding card shows approval odds and explains why unavailable options are disabled. The info button opens the full rules, and **Enrol** submits your choices. The cards sit side by side on wide screens and stack on phones. Available in English and Bahasa Melayu.

## Update - 30 November 2026

- **Optional interactive tutorial.** Turn on **Play tutorial** during setup for a practice month covering Home, Shop, Spending, Quests, Assets and the month-end recap. Players with an active household can also select **Replay tutorial** from the help screen. Practice uses its own household state.
- **Quest feedback.** The month-end recap lists unfinished quests. **Every ringgit has a job** requires covering monthly essentials and finishing within income. The B40 **Safety buffer** quest also requires saving at least 5% of monthly income.
- **Interactive random scenarios.** Players can respond to eligible events before the month closes. They see both costs upfront, and the selected expense appears in the monthly recap and spending history. A car breakdown requires a car. Households without one can encounter a transport disruption instead.
- **Welcome screen branding.** The Ringgit Savvy logo replaces the house icon above the welcome heading.

## Update - 29 November 2026

### Salary offers and career progression

Salaried roles draw a monthly offer within 10% of their benchmark when the player starts a job. A salaried player can advance to the next role after 12 completed months in the current role, up to the advanced level. Moving up a household tier can also unlock an employer offer on Home. Players can accept or decline a new role with higher pay within the new tier's income range. The game uses loaded DOSM ranges or the bundled fallback ranges. Players without salaried work and players whose current pay already meets or exceeds the new range's ceiling do not receive an offer. Older saves keep their salary and career level.

| Career | Entry benchmark | Experienced benchmark | Advanced benchmark |
| --- | ---: | ---: | ---: |
| Retail and service | RM2,200 | RM4,500 | RM11,000 |
| Technical and logistics | RM2,400 | RM4,500 | RM6,500 |
| Business and finance | RM2,700 | RM4,500 | RM12,000 |

The business and finance career leads to **Company director**. Players can change occupations from Home once per game month. Changing employers ends future employer tuition support. Reimbursements already due still arrive. Saves from the former Business owner path open in job-search mode with their existing balance and spending history.

Illustrative salary benchmarks draw on Malaysian pay data. [Jobstreet Sales Director](https://my.jobstreet.com/career-advice/role/sales-director/salary) · [Jobstreet Logistics Specialist](https://my.jobstreet.com/career-advice/role/logistics-specialist/salary) · [Jobstreet Finance Executive](https://my.jobstreet.com/career-advice/role/finance-executive/salary) · [Indeed Senior IT Specialist](https://malaysia.indeed.com/career/senior-it-specialist/salaries)

### Manager warnings, dismissal and job applications

- **Warning.** For employed adults, three consecutive months with a Budget Score below 35 trigger a warning on Home and in the month-end results. A Budget Score of 35 or higher clears the warning regardless of the month's cash flow.
- **Dismissal.** A fourth consecutive poor month ends the job after the player receives that month's salary. Salary resumes once the player is hired again. Dismissal pauses work-study and ends future employer education support. Any reimbursement already due is still paid.
- **Applying again.** Open **Home → Apply for a job** to see the hiring chance and choose an occupation. Players can apply once per game month. The chance reflects the Health Scores and spending habits from the last three completed months. While looking for work, players can improve their chances by covering essentials and avoiding optional purchases.

## Update — 28 November 2026

- **Monthly allowances.** New profiles support starting ages 12–80. Under-18 players receive a simulated allowance based on their age and household tier. A new amount is selected each game month.

| Household tier | Ages 4–6 | Ages 7–12 | Ages 13–17 |
| --- | --- | --- | --- |
| B40 | RM12–24 | RM40–80 | RM80–160 |
| M40 | RM24–48 | RM60–120 | RM150–300 |
| T20 | RM36–72 | RM100–200 | RM250–500 |

Grocery and healthcare minimums remain RM0 for under-18 players because parents or guardians cover those needs.

### Birthdays, education and work

Players age one year after every 12 completed game months. Home shows the player's age, months until their birthday and current school stage. Families cover school tuition through age 17. Players can select a public or private school in setup and change it from Home.

| Stage | Age or study duration | Public tuition per game year | Private tuition per game year |
| --- | --- | ---: | ---: |
| Kindergarten | Ages 4–6 | RM0 | RM6,000 |
| Primary school | Ages 7–12 | RM0 | RM12,000–13,500 |
| Secondary school | Ages 13–17 | RM0 | RM18,000–20,400 |

**Simulated tuition in RM.** Each pair shows the public fee first and the private fee second. Programme totals are game values informed by Malaysian fee examples. They are not institutional quotes.

| Field | Diploma (36 / 24 months) | Degree (36 months) | Master's (18 / 24 months) |
| --- | ---: | ---: | ---: |
| Business & Finance | 1,200 / 20,000 | 9,540 / 38,400 | 10,660 / 21,000 |
| Information Technology | 1,800 / 23,000 | 10,760 / 45,000 | 12,000 / 26,000 |
| Science | 2,100 / 24,500 | 10,800 / 48,000 | 13,200 / 28,000 |
| Engineering | 2,400 / 28,000 | 11,200 / 60,000 | 15,000 / 32,000 |
| Arts & Communication | 1,500 / 18,500 | 8,800 / 32,000 | 9,900 / 19,500 |

Foundation costs RM 2,400 public or RM 6,500 private over 12 months. A-Levels cost RM 18,900 over 18 months and are private only in the game. Additional examples used for this update include [MMU Malaysian student fees](https://www.mmu.edu.my/wp-content/uploads/2026/11/New_UG_Fee-Structure_2026_OCT2026_v3.pdf) and [BAC Cambridge A-Levels](https://www.baccollege.edu.my/bac/cambridge-a-levels/).

Full-time game loan ceilings use the [PTPTN funding tables](https://www.ptptn.gov.my/pinjaman-pendidikan/) as a reference. Annual public/private caps are RM 4,750 / 6,800 for diplomas, RM 6,650 / 14,030 for IT, Science and Engineering degrees and RM 6,180 / 13,600 for other degrees. Private Foundation uses RM 6,800. The game divides each ceiling by 12, rounds down to the sen and borrows only the outstanding tuition up to that amount. Actual eligibility depends on the programme and institution.

Programme fees are fixed at enrolment and exclude living costs. The final instalment absorbs any rounding difference. Existing enrolments retain their original fees and durations.
The game uses Malaysian-student examples from [Politeknik Kota Bharu](https://pkb.mypolycc.edu.my/index.php/ms/soalan-lazim-faq/faq-umum), [UTM undergraduate admissions](https://admission.utm.my/programme-fees-ug-malaysian/), [UTM postgraduate admissions](https://admission.utm.my/fees-pg-malaysian/), [TAR UMT](https://www.tarc.edu.my/bursary/malaysian-student-fees-guide/) and [Multimedia University](https://www.mmu.edu.my/wp-content/uploads/2025/07/MMU_PostGraduate-update-07-07-2025.pdf#page=10).

At 18, choose work, a diploma or a pre-university route. A full-time student receives a monthly RM 900 allowance. Funding decisions apply to one programme. Continuing into another programme preserves outstanding debt and gives the player new funding choices.

**Education funding.** At enrolment, players can request any combination of the following. The game draws each requested decision once and saves it for the programme. Tuition, approval odds and repayments are simulation settings.

| Funding request | Approval chance | Effect on monthly tuition |
| --- | ---: | --- |
| Scholarship | 40% | Covers half the tuition. |
| Family support | 60% | Covers the remaining tuition after any scholarship. |
| Simulated PTPTN | 75% | Finances the uncovered amount up to the programme limit. The player pays any shortfall. |

For example, a private Business & Finance diploma costs RM833.33 in a typical month. With an approved scholarship and PTPTN loan and no family contribution, the scholarship pays RM416.67 and RM416.66 is added to the player's loan balance. Once working, the player repays up to RM150 each month until the balance reaches zero. The simulation charges no interest. [PTPTN programme limits](https://www.ptptn.gov.my/en/pinjaman-pendidikan/)

Run `flutter test test/education_test.dart` to check birthdays, enrolment, funding combinations, graduation and repayment.

### Study while working

From **Home → Pursue tertiary studies**, working adults can enrol in pre-university study, a diploma, a bachelor's degree or a master's programme. A bachelor's degree requires Foundation, A-Levels, a diploma or an existing degree. A master's requires a completed degree. Salary and career progression continue. **Pause studies** suspends tuition and study progress. **Resume studies** restores the same course and funding decisions.

| Simulated application | Approval chance | How it affects the monthly budget |
| --- | ---: | --- |
| Employer sponsorship or reimbursement | 60% | Choose one. Sponsorship pays half the tuition directly. With reimbursement, the player advances that half and receives it the following month, including after pausing or graduating. |
| EPF (KWSP) Education Withdrawal | 85% | Before age 55, players with a positive education savings balance can request a withdrawal. It uses their own savings toward fees outside the employer’s share. The simulation credits a separate KWSP balance with 3% of salary each working month, starting from zero. |
| PTPTN education loan | 75% | Apply through age 45 for the remaining eligible fees. Game annual caps are RM4,750 for public diplomas, RM5,050 for new private work-study diplomas, RM6,180 for public degrees, RM5,470 for private degrees and RM9,500 for public master’s programmes. Private master’s programmes have no simulated PTPTN funding. |

The game settles any uncovered tuition from the player’s bank balance. Loan draws increase debt. Repayments of up to RM150 per month resume when study pauses or ends. Game fees, approval probabilities and the savings credit are illustrative. [KWSP Education Withdrawal](https://www.kwsp.gov.my/en/member/life-stages/education-withdrawal) · [PTPTN Education Loan](https://www.ptptn.gov.my/en/pinjaman-pendidikan/)

## Updates - 27 November 2026

- **Green default theme.** Startup, sign-in, household setup and new households now use green by default. Saves with no valid theme setting also fall back to green. Existing saved color selections remain intact, and players can still change their palette from the top bar.
- **Household setup refresh.** B40, M40 and T20 now use distinct teal, blue and purple cards. Income information has a tinted highlight panel; when DOSM data is available it shows the tier's average monthly household income. Each occupation has its own icon, visible selection state, and a preview of its next-tier role. Cards provide hover, keyboard-focus and selection feedback, with motion disabled when requested by the device. Layouts support English, Malay and narrow screens without adding image assets or packages.
- **Career selection popup.** Tap an occupation during setup to open **Career · job ranks**. The responsive card grid shows the three roles appropriate to the selected household tier, rank badges, completed jobs, salary earned and progress bars. Confirming chooses the occupation; closing the popup leaves the existing choice unchanged. Changing the household tier clears an incompatible pending selection. The Start household button stays disabled for adult players until a career is confirmed.
- **Saved job counts and earnings.** Each completed adult game month records one job for the active career path and adds the salary actually credited at that month-end to its cumulative earnings. This is a record of existing income, not an extra payment. Under-18 allowance months do not earn job credit. Progress is stored under `careerProgress` in the existing player JSON; no Supabase table migration is required. Older saves start with zero recorded jobs and earnings from this update, without attempting to reconstruct past salaries.
- **Junior/Senior ranks.** Career paths start at Junior and reach Senior after 25 completed jobs. The progress bar caps at 100%; job counts and earnings continue accumulating after Senior is reached. Rank alone does not increase salary or add a payment. Household tier changes still update the occupation and subsequent tier-based income, while retaining the selected career path's recorded history.
- **Dashboard career history.** Adult players can tap their occupation card or its open icon on Home to view saved career statistics. This popup is read-only during an active run, so viewing other cards does not switch the player's career or change their balance.
- **English/Malay localization.** The language selector is available before sign-in, during setup and in the top bar. Its choice is remembered on the device. All bundled messages are maintained in English and Malay `.arb` files, with Flutter-generated accessors for dynamic UI text and an exact compatibility lookup for existing screen labels and saved English content. The custom runtime sentence matcher has been removed. `tools/update_localizations.ps1` regenerates localization code and checks translation coverage; no translation API or recurring translation charge is required.
- **Settings.** The gear icon opens language, appearance and reset controls. Signed-in players can open a second household from Settings and return to the first household from either Settings or setup. Each slot has its own progress and spending history. Resetting replaces progress only in the current slot once a new household is created there.
- **Validation.** All 109 tests passed after these changes. Career progression and popup tests cover salary accounting without duplicate credit, the 25-job Senior threshold, save/restore compatibility, history retention on promotion, under-18 exclusions, confirmation and tier selection, English/Malay layouts, and light/dark popup rendering. Translation coverage passed for all 617 bundled entries. Static analysis reported only the three existing uppercase B40/M40/T20 naming notices. Generated UI previews are kept in ignored `output/ui/` files.

## Update — 25 November 2026

- **Guardian-covered essentials.** Under-18 grocery and healthcare minimums are now RM0. These needs count as covered for health scores and savings quests without purchases. The Spending tab explains that parents or guardians cover these expenses. Adult targets remain unchanged.

## Updates — 23–24 November 2026

- **Spending pie chart.** The Spending tab now shows **Spending by category** for the current game month. The colour legend lists each category's amount and percentage share, ordered from highest to lowest spending. Only positive recorded amounts appear; an empty chart explains that purchases are needed first. Month-end costs remain in spending history.
- **Category inflation page.** Open **Spending → View inflation by category** to see the latest loaded complete CPI month and annual inflation for the 11 DOSM divisions used by game pricing. Rates are calculated as `(current index / same-month index one year earlier − 1) × 100`. Negative rates indicate falling prices; missing comparisons display **N/A**. DOSM divisions can cover multiple shop categories. The page uses the app's existing cloud data and bundled offline fallback; annual inflation is not applied again to game prices.
- **Shop illustrations.** Adult and student catalogue items now have bundled PNG illustrations in `assets/images/shop/`. Shop cards retain a placeholder if an image cannot load. Restart the app to load the newly bundled assets.
- **Student shopping restrictions.** Under-18 players see a student catalogue without homes, cars or utility bills. Home and car purchases, including rentals, are also blocked in the controller before checkout; adult catalogue access begins at 18.
- **Uppercase household tiers.** Dart household tier identifiers and their references now use **B40**, **M40** and **T20**. Saved player JSON and monthly-history writes use the enum name, so this also changes serialized tier values. Existing lowercase saves and database constraints must be checked for compatibility before deployment.
- **CPI scheduling script.** Added `supabase/cpi_schedule.sql` to register a daily `sync-dosm-cpi` invocation at **09:00 Malaysia time** (01:00 UTC with the default UTC cron settings). It requires `pg_cron`, `pg_net` and the named Supabase Vault secrets. The file's presence does not verify deployment or a successful scheduled sync; check function logs after execution.
- **Validation.** The spending and inflation changes passed Flutter static analysis and the full 80-test suite. An additional empty-chart and inflation-navigation test passed alongside the four spending layout checks for narrow/wide screens in light/dark mode. Coverage also includes annual inflation calculations, missing comparisons, age restrictions and bundled image decoding. These results precede the subsequent uppercase enum rename.

## Update — 21 November 2026

- **CPI pricing.** Shop items use their assigned DOSM division to adjust September 2026 base prices. Shop cards, purchase dialogs and checkout use the same calculation, rounded to sen. The starting prices are game assumptions, not DOSM retail price quotations.
- **Monthly price snapshots.** Each player saves the selected CPI month, category multipliers and utility receipt lines. Prices remain fixed during a game month and survive reloads. The next game month selects the latest complete snapshot loaded for the session; prices hold steady when no newer data is available. Existing financing and rental agreements keep their saved payments.
- **Home-based utility receipts.** Utilities apply only when the player owns or rents a home, using the current residence. The RM450 rental room has base monthly charges of RM45 electricity, RM10 water and RM5 cooking gas. Larger homes cost more; see [the fee table](outputs/home_utility_fees.md). Home displays charges, payments credited and the outstanding amount. Adults with a home must settle the receipt before ending the month. Utility purchases count towards payment, and settling a paid receipt does not charge again. Insufficient funds are shown before payment, which can make the balance negative. Under-18 players are exempt.
- **Essential targets.** Grocery, healthcare and utility targets follow the same CPI snapshot as their purchases. Under-18 targets retain allowance-based caps.
- **Existing Supabase data.** The app reads `public.cpi_monthly`. The existing table has been shown to contain CPI observations; another `cpi_month` table is unnecessary. Use the verification query below to check the latest imported month and category coverage.
- **Sync status.** The `sync-dosm-cpi` Edge Function is prepared locally for deployment. A deployed function and schedule have not been verified. The app reads existing Supabase rows and falls back to its bundled dataset. Restart the app after importing newer data.
- **Validation.** All 75 tests passed and static analysis reported no issues after the CPI integration, including checkout, receipt payment, snapshot restoration and month rollover checks.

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
- **Monthly essential targets.** Adult targets are RM130 for groceries, RM85 for healthcare and the current home's utility total. Utilities apply only to a residence the player owns or rents. Under-18 grocery and healthcare targets are guardian-covered and exclude utility bills. Month-end results identify essential targets that remain unmet.
- **Coloured spending cards.** Every category has a coloured box and an icon. Essential categories appear first, with progress bars and the amount still needed. The layout adapts to narrow and wide screens and supports light and dark mode.
- **More essential purchases.** The shop now includes grocery top-ups, first-aid supplies and electricity/water bills. Home Internet is grouped under Utilities, and Utilities has a lightning-bolt icon in the shop.
- **Personal loans and repayments.** Open **Shop → Bank Seri Makmur → Personal loans** to compare Meibank, Cemerlang Bank and Harmoni Bank simulations and review costs before borrowing. One personal loan can be active at a time. Under-18 players cannot take personal loans or use shop instalment financing. Repayments begin next game month, reduce monthly net cash flow and appear separately in spending history. Loan balances are included in saved progress. The Personal loans section below explains the simulation assumptions and reference terms.
- **Password recovery.** Select **Forgot password?** after entering a registered email to request a Supabase reset link. The link opens a screen to enter and confirm a new password. The Password recovery section below covers redirect URLs and email delivery setup.

## Update — 5 November 2026

The shop displays up to nine products per page in a three-column grid with image placeholders. Browse Tech Accessories, Fashion & Apparel, Beauty & Skincare, Food & Snacks, Subscription Services, Food Delivery, Entertainment & Experiences, and Services alongside the existing household categories.

The Spending tab replaces manual budget fields. Checkout charges the amount due and records it under the item's category. Month end applies income, the life event cost, and any rent and instalments due, then saves the full spending breakdown and resets the current totals. The first month's rent is collected at checkout. An instalment is capped at the remaining principal.

Older saves start with empty purchase totals because their budget fields stored planned amounts. Existing monthly spending history remains available.

## Update: 31 October 2026 — spending history

After ending a month, open **View spending history** on the home screen or the history icon in the top bar. Expand a month to see the amount spent in each expenditure category, the life event cost, asset payments, total tracked spending, income, balance change, and health score. Guest history lasts for the current session. Signed-in history is loaded from the existing `month_history` table. Older history rows contain category spending only because event and asset costs were not previously recorded in the breakdown.

## Update: 31 October 2026 — account options

The opening screen now offers **Play as guest**, **Register**, **Log in**, and **Continue with Google**. Guest progress is kept in memory for the current app session and is lost when the app closes or the guest exits. Signed-in players have a separate Supabase save for each account. The account menu in the top bar lets players log out or exit a guest game.

Signed-in restore failures show **Could not restore your game** with **Retry loading**, rather than opening new-game setup. Only a successful load that finds no save opens setup. Loading an existing save does not immediately write it back. Overlapping authentication callbacks share one account-load request. Failed saves show **Cloud save failed · retry before reloading** with **Retry cloud save** on Home. Wait for saving to finish before refreshing; guest sessions still reset on reload. Monthly history stores uppercase tier names to match the existing SQL constraint. Player saves accept both older lowercase and current uppercase tier names.

Email registration may require the player to confirm a link sent to their inbox before logging in, depending on the Supabase email confirmation setting. Google sign-in opens the provider flow in a browser and returns to the app after authentication. The account buttons appear only when Supabase is configured; guest play remains available without Supabase.

### Password recovery

Enter your registered email on the login screen and select **Forgot password?**. Supabase sends a reset link to that address. Open the link in the same browser used to request it, enter and confirm a new password, then select **Continue to RinggitSavvy** to load your account's progress.

In Supabase **Authentication → URL Configuration**, add your app's reset redirect URL to **Redirect URLs**. For local development on port 3000, add `http://localhost:3000/?reset_password=true`. For deployment, add the corresponding HTTPS URL, including any path where the app is hosted, followed by `?reset_password=true`. Set **Site URL** to your app's main URL and keep the reset password email template's default `{{ .ConfirmationURL }}` link.

Configure custom SMTP in Supabase to deliver reset emails to users outside your project's team. Supabase's built-in email sender is restricted to team addresses and has low sending limits. See the [Supabase SMTP guide](https://supabase.com/docs/guides/auth/auth-smtp). Expired or already-used links can be replaced by requesting another email from the login screen.

## Supabase setup

### DOSM CPI pricing (September 2026 base)

The catalogue's starting prices are game assumptions for September 2026.
Each mapped item uses `base price × selected division index / September 2026 division index`,
rounded to sen. National CPI does not set different prices for B40/M40/T20.

The supplied DOSM CSV has been converted into `assets/data/cpi_2d.json` with
6,390 positive observations; 1,464 missing historical indices were excluded.
Source: [DOSM monthly CPI by division](https://open.dosm.gov.my/data-catalogue/cpi_headline),
with codes checked against the [MCOICOP lookup](https://open.dosm.gov.my/data-catalogue/mcoicop).
Both sources use CC BY 4.0. The supplied data ends in September 2026, so initial
prices are unchanged until a later complete month is imported.

**Existing cloud table:** the app queries `public.cpi_monthly`, which already
contains imported observations in the current project. Keep that table and its
data. Saved SQL Editor queries are scripts, not tables; renaming or deleting a
saved query does not rename or delete the database table. An `already exists`
error from `create table` means the table is already present, not that its rows
are duplicated. Do not create a separate `cpi_month` table to bypass that error.

The existing table displays `date` as text and `index` as `float8`, including NULL
historical indices. The loader accepts ISO-formatted dates (`YYYY-MM-DD`) and
ignores missing or non-positive indices. Do not replace missing indices with zero.
Ensure anonymous and authenticated app users have SELECT permission and an RLS
SELECT policy; seeing rows in the dashboard alone does not verify app access.

Run this read-only query in SQL Editor and click **Run**:

```sql
select date,
       count(distinct division) as available_categories
from public.cpi_monthly
where "index" > 0
group by date
order by date desc
limit 5;
```

It lists the five latest imported months. A count of 14 represents all 13 division
codes plus `overall` in the standard DOSM dataset. The app needs its 11 mapped
divisions, not necessarily all 14 series. This query checks stored data; it does
not fetch DOSM data or establish automatic syncing.

To prepare a newer downloaded CSV, run:

```powershell
./outputs/prepare_cpi.ps1 -Source 'C:\path\to\cpi_2d.csv'
```

The preparation script regenerates `supabase/cpi_import.sql` as an optional manual
import method. It creates a missing table and upserts valid observations. For an
existing table, `create table if not exists` does not retrofit its types, primary
key or constraints; verify compatibility before running the generated import.
Its upsert requires a unique key on `(date, division)`. The import is unnecessary
when the desired observations are already present. Automatic DOSM fetching and
scheduled syncing require deployment and verification; the prepared function is
`supabase/functions/sync-dosm-cpi/index.ts`.

To deploy through the dashboard:

1. Run `supabase/cpi_sync_setup.sql` in SQL Editor. This preserves existing data,
   creates a unique index for upserts, and configures app read access. If duplicate
   keys prevent index creation, inspect those records before proceeding.
2. Create an Edge Function named `sync-dosm-cpi` and replace its greeting template
   with the contents of `supabase/functions/sync-dosm-cpi/index.ts`.
3. Disable the platform **Verify JWT** setting for this function. The handler still
   authenticates callers using `withSupabase({ auth: "secret" })`.
4. Deploy and invoke with POST, body `{}`, and an `apikey` header containing the
   project's default secret API key. Keep this key server-side; do not add it to
   Flutter or commit it. A publishable key or ordinary user token cannot trigger sync.
5. Confirm `success: true`, `processed_rows`, and `latest_complete_month` in the
   response, then run the data verification query above. Processed rows include
   updates to existing records, not only new inserts. A failure may report partial
   progress; rerunning safely repeats the upserts.
6. Configure a scheduled invocation separately after the manual test succeeds.
   The supplied `supabase/cpi_schedule.sql` registers a daily 09:00 Malaysia-time
   invocation using `pg_cron`, `pg_net` and Vault secrets. Follow its prerequisites
   and check function logs after a scheduled run.
   Deploying the function alone does not schedule it.

The function downloads the official DOSM CSV, preserves division codes, validates
the input before writing, skips missing historical indices and upserts in batches.
It does not delete historical observations. Node syntax validation was performed;
Supabase runtime execution and database writes require the deployment test above.

After importing newer observations, the next app session loads the
latest complete cloud month (all 11 mapped divisions must be present). Missing
observations never become zero. Incomplete newer months are not used. The repository
fetches the most recent 1,000 rows from September 2026 onward; the bundled base month
always remains available. Preserve that base when replacing the bundle.

Each new player saves the selected CPI month and category multipliers. During a
game month, shop prices, checkout, receipt lines and essential targets all use that
saved snapshot. Later data cannot change a partly paid receipt. Next game month
selects the latest complete loaded snapshot; once data ends, prices hold steady.
Legacy saves keep base prices for their current month before switching on rollover.
Reloading a newer saved snapshot offline does not downgrade it. No CPI forecast is
invented and no annual inflation rate is compounded every game month.

Item mappings are in the shop catalogue (`cpiDivision`). They are independent of
shop display categories. Supported codes are 01, 03–11 and 13; furniture (05) and
education (10) currently have no catalogue items. Existing financing, rental
agreements and asset resale values keep their saved amounts. House purchases and
donations are excluded. Restaurant meals use 11; grocery delivery uses 01 and
weekend packages use 11 as broad bundle proxies, without invented component weights.

Utility receipt totals sum rounded electricity/water/gas lines under division 04.
The same total drives the mandatory payment and adult utility essential target.
Groceries and healthcare use 01 and 06. Under-18 players remain utility-exempt and
have RM0 grocery and healthcare targets, reflecting support from parents or guardians. The UI identifies the CPI
month and base period. Tests include rising/falling CPI, incomplete months, frozen
and restored receipts, checkout amounts and unchanged existing contracts.

1. Create a Supabase project.
2. Open the SQL Editor and execute `supabase/schema.sql`, then `supabase/household_profiles.sql` for the second household slot. For an existing installation, run only `supabase/household_profiles.sql` to add the slot. This leaves the original save and history as household 1.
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
  src/shopping_effects.dart   New products, wellbeing bonuses and event follow-ups
  src/monthly_quests.dart    Monthly quest selection and household eligibility
  src/milestones.dart        Saved achievement progress and one-time XP rewards
  src/cpi_pricing.dart       CPI validation, category ratios and monthly snapshots
  src/models.dart            Serializable game models
  src/screens/               User-facing pages
  src/screens/auth_screen.dart Guest, email and Google entry screen
  src/screens/history_screen.dart Monthly expenditure breakdown
  src/screens/inflation_screen.dart Annual inflation by DOSM CPI division
  src/services/repository.dart  Supabase persistence
  src/widgets/common.dart    Shared visual components
  src/widgets/spending_pie.dart Current-month spending chart and legend
supabase/schema.sql          Tables, constraints and row-level security
supabase/cpi_schedule.sql    Daily CPI sync registration using Vault secrets
outputs/prepare_cpi.ps1       Prepare bundled CPI data and optional manual SQL import
assets/data/cpi_2d.json       Bundled DOSM CPI fallback
assets/audio/                Happy and sad month-result sounds
assets/images/               Transparent Ringgit Savvy logo
web/favicon.png              Browser tab icon
web/icons/                   Standard and maskable web app install icons
web/manifest.json            Web app name, colors and icon configuration
```

## Rules summary

### Personal loans

Open **Shop → Bank Seri Makmur → Personal loans** to compare simulated personal loans, choose an amount and term, and review monthly instalments and total repayment before borrowing. The game allows one active personal loan at a time from age 18. It uses household income as the eligibility proxy. Under-18 players are also blocked from shop instalment financing.

Loan proceeds increase bank balance without changing earned monthly income or spending. The first instalment is due at the end of the next game month. Later repayments reduce monthly net cash flow and savings, and appear separately as **Loan repayments** in spending history. Loans are included in the existing Supabase JSON save, and older saves default to an empty loan list. Scheduled repayments are tracked in sen, with the last instalment adjusted to clear the exact total. A failed loan save keeps the local loan and offers **Retry cloud save** without borrowing again.

The simulation uses flat-rate interest/profit, excludes fees, insurance and rebates, and uses the following reference values. Real bank eligibility generally starts at 21 and includes additional checks. CIMB's lowest advertised rate depends on segment and approval. The Hong Leong 6.50% rate is the supplied game assumption.

| Reference offer | Minimum monthly game income | Amount | Term | Annual flat game rate |
| --- | --- | --- | --- | --- |
| Meibank Personal Loan / Financing-i | RM3,500 | RM5,000–RM100,000 | 2–6 years | 8% up to RM20,000, 7% up to RM50,000, then 6.50% |
| Cemerlang Bank Personal Loan | RM2,000 | RM2,000–RM200,000 | 2–7 years | 4.38% |
| Harmoni Bank Personal Loan / Financing-i | RM2,000 | RM5,000–RM250,000 | 2–5 years | 6.50% |

Meibank, Cemerlang Bank and Harmoni Bank are fictional in-game names. The original reference sources below retain their real bank names. Reference pages checked on 14 November 2026. [Maybank](https://www.maybank2u.com.my/maybank2u/malaysia/en/personal/loans/personal/personal_loan.page), [CIMB](https://www.cimb.com.my/en/personal/day-to-day-banking/financing/personal-financing/cash-plus-personal-loan.html), [Hong Leong](https://www.hlb.com.my/en/personal-banking/loans/personal-loan/personal-loan.html).

### Household progression

- Budget Score is driven by monthly essential coverage, with bonuses for staying within income, savings and completed quests. Adult base targets are RM130 groceries, RM85 healthcare and any current home's utility charges, adjusted using the saved monthly CPI snapshot. Adults without a home have no utility target. Under-18 grocery and healthcare targets are RM0 because these needs are covered by parents or guardians, with no utility target. Zero targets count as covered without spending. Adults with a home must settle their utility receipt before month end. Spending above an essential target gives no extra coverage, and monthly savings quests require all essential targets to be met.
- Every 500 XP advances the household avatar one level.
- Three consecutive scores of 80 or higher can promote the household class.
- Three consecutive scores below 35 can demote the household class.
- A bank balance below RM 0 ends the run.

This game is educational and is not financial advice.

# Game mechanics

[Project overview](../README.md) · [Price calculations](CPI_PRICING.md) · [Game engine](../lib/src/game_engine.dart)

## Choose a starting household

**Randomise household** generates an adult aged 18–45. Each roll has an 80% chance of B40, 18% of M40 and 2% of T20. These are game settings. The income data uses different bands, covering the bottom 40%, middle 40% and top 20% of household incomes.

**Customise your life** lets you choose an age, tier and avatar. The remaining choices depend on age. Younger players attend school and manage an allowance. At 18, players can choose a study or work pathway. Each 12 completed months advances the character's age by one year.

Turn on **Play tutorial** at review to run a practice month with a separate household. **Help** lets you replay the tutorial or search the Financial Glossary during a game.

## Plan a month

On **Home**, tap the balance to see the projected net before an unexpected event. Use **Spending** to check essential targets and review purchases. **Quests** shows goals and XP rewards, including goals that settle at month-end.

A one-person B40 adult household starts with base targets of RM 130 for groceries and RM 85 for healthcare. A Rumah Teres adds RM 150 in utilities, bringing these three targets to RM 365 at base prices. Rent, repayments and other commitments still need room in the budget.

| Essential | Base calculation for adult households |
| --- | --- |
| Groceries | (RM 130 + RM 18 × tier index) × (1 + 0.65 × additional household members) |
| Healthcare | (RM 85 + RM 12 × tier index) × (1 + 0.45 × additional household members) |
| Utilities | Electricity, water and cooking gas for the current home, if any |

The tier index is 0 for B40, 1 for M40 and 2 for T20. The game adjusts each category using the month's saved price factors. Players under 18 have no grocery, healthcare or utility target.

**Example.** At base prices, Value rice costs RM 23 and Rice costs RM 28. Each pack weighs 5 kg and gives RM 28 of grocery credit. Choosing Value rice leaves RM 5 more in cash for the same progress towards the grocery target.

## Manage commitments

- **Homes and vehicles.** Compare upfront costs and instalments in **Shop**. Review existing agreements in **Assets**. An adult household that owns or rents a home must settle the utility receipt before closing the month. Prior utility purchases count towards the bill. See the [residence fee table](../outputs/home_utility_fees.md).
- **Study and work.** Compare course length, tuition and funding in **Education**. A scholarship reduces uncovered fees, while a PTPTN draw increases student debt. Studying alongside a job adds workload stress. **Career** shows job offers and promotions.
- **Insurance.** Medical and vehicle policies can offset eligible event costs. Premiums still apply in months without a claim.
- **Savings.** Deposits and withdrawals at Bank Seri Makmur move existing cash between accounts. The game credits monthly interest at 2% divided by 12, rounded to the nearest sen. RM 600 earns RM 1 in the first month.

## End the month

Choose **End month & calculate results** on Home and resolve the life event. The engine settles income, scheduled payments and event costs. It includes purchases in the monthly report and deducts their cost at checkout only.

Savings, including that month's interest, automatically cover a negative closing cash balance as far as possible. A remaining balance below RM 0 ends the run. Breaking even keeps the household in play. The recap shows the outcome, Budget Score, wellbeing and unfinished goals. **Start again** resets the selected household after confirmation.

## Budget Score and progression

### Adults

The engine averages the fraction covered in each required category. Each fraction stops at 100%, so extra grocery spending cannot cover a healthcare gap. Let `C` be this average between 0 and 1.

1. Start with `60 × C` and add 10 if the routine monthly change is zero or positive.
2. Add `50 × savings rate`, limiting the rate to the range −50% to 30%. Add 5 per completed quest, up to 15.
3. Multiply the total by `C`, round to the nearest integer and limit it to 0–100. Any uncovered essential caps the score at 79.

For scoring, the routine change excludes savings interest and adds back one-off early debt settlements. The savings rate divides that change by take-home pay. When take-home pay is zero, a shortfall uses −30% and other outcomes use 0%.

For example, full coverage, a 10% savings rate and two completed quests give **85 points** (60 + 10 + 5 + 10).

### Players under 18

| Activity | Points |
| --- | ---: |
| Stay within the allowance after month-end costs | 30 |
| Save 20% of take-home income, with proportional credit below 20% | 25 |
| Complete the Shop practice decision | 25 |
| Complete up to two other learning quests | 10 each |

Allowance and savings quests can earn XP without counting twice towards the score.

### Levels, streaks and employment

Every 500 XP earns a level. The game tracks consecutive scores of 80 or above and below 35 while keeping the household's income tier fixed. For salaried characters, three consecutive scores below 35 trigger a warning. A fourth leads to dismissal and a job search. Health, Stress and Joy also respond to spending, living conditions and events.

## Personal loans

Open **Shop → Bank Seri Makmur → Personal loans** to compare simulated personal loans, choose an amount and term, and review monthly instalments and total repayment before borrowing. The game allows one active personal loan at a time from age 18. It uses household income as the eligibility proxy. Under-18 players are also blocked from shop instalment financing.

Loan proceeds increase bank balance without changing earned monthly income or spending. The first instalment is due at the end of the next game month. Later repayments reduce monthly net cash flow and savings, and appear separately as **Loan repayments** in spending history. Loans are included in the existing Supabase JSON save, and older saves default to an empty loan list. Scheduled repayments are tracked in sen, with the last instalment adjusted to clear the exact total. A failed loan save keeps the local loan and offers **Retry cloud save** without borrowing again.

The following fictional offers use flat rates in the simulation. Total repayment equals principal multiplied by `(1 + annual rate × years)`. The game excludes fees, insurance and rebates.

| Reference offer | Minimum monthly game income | Amount | Term | Annual flat game rate |
| --- | --- | --- | --- | --- |
| Meibank Personal Loan / Financing-i | RM3,500 | RM5,000–RM100,000 | 2–6 years | 8% up to RM20,000, 7% up to RM50,000, then 6.50% |
| Cemerlang Bank Personal Loan | RM2,000 | RM2,000–RM200,000 | 2–7 years | 4.38% |
| Harmoni Bank Personal Loan / Financing-i | RM2,000 | RM5,000–RM250,000 | 2–5 years | 6.50% |

Meibank, Cemerlang Bank and Harmoni Bank are fictional in-game names. The original reference sources below retain their real bank names. Reference pages checked on 14 November 2026. [Maybank](https://www.maybank2u.com.my/maybank2u/malaysia/en/personal/loans/personal/personal_loan.page), [CIMB](https://www.cimb.com.my/en/personal/day-to-day-banking/financing/personal-financing/cash-plus-personal-loan.html), [Hong Leong](https://www.hlb.com.my/en/personal-banking/loans/personal-loan/personal-loan.html).

See [loan calculations](../lib/src/loans.dart) and [repayment tests](../test/personal_loans_test.dart) for the implementation.

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get setupCharacter => 'Create your character';

  @override
  String get setupBadge => 'Recommended';

  @override
  String get setupLower => 'Lower income';

  @override
  String get setupMiddle => 'Middle income';

  @override
  String get setupHigher => 'Higher income';

  @override
  String get setupPayNote => 'Your job determines your salary.';

  @override
  String get setupPolish => 'Household setup';

  @override
  String get setupRelease =>
      'Choose a starting mode, set your avatar and age together in custom setup, and edit your choices from the review.';

  @override
  String get youthRules =>
      'Stay within your allowance (30). Save 20% for up to 25. Solve the Shop lesson (25). Complete two other learning quests (10 each).';

  @override
  String get youthDecision => 'Shop decision';

  @override
  String get youthLearn => 'Learning quests';

  @override
  String get youthSave => 'Savings';

  @override
  String get insightsTitle => 'Financial insights';

  @override
  String get insightsRecovered =>
      'You returned to a surplus after last month’s shortfall.';

  @override
  String get insightsRun =>
      'Three months in a row ended in deficit. Review recurring costs before adding another bill.';

  @override
  String get insightsNeeds =>
      'Some essentials went uncovered. Set aside those amounts before optional purchases.';

  @override
  String get insightsLesson =>
      'Try the Shop lesson next month. You can earn decision points without buying anything.';

  @override
  String get insightsFlat =>
      'You broke even. Try leaving a small buffer for surprises.';

  @override
  String insightsDebt(String value) {
    return 'Loan repayments used $value% of available income. Check the monthly plan before borrowing again.';
  }

  @override
  String insightsDining(String value) {
    return 'Dining used $value% of available income. Compare meal prices including charges.';
  }

  @override
  String insightsSaved(String value) {
    return 'You kept $value% of available income this month.';
  }

  @override
  String insightsGap(String value) {
    return 'This month’s shortfall was $value. Review your largest expense before next month.';
  }

  @override
  String get insightsRelease => 'Student budgets and monthly feedback';

  @override
  String get insightsReleaseBody =>
      'Earn Budget Score points through Shop lessons and learning quests before age 18. Review personalised tips after each month.';

  @override
  String get headphonesLessonTitle => 'Save for headphones';

  @override
  String get headphonesQuestion =>
      'You need RM150 for headphones in three months. How much should you save each month?';

  @override
  String get headphonesAnswer => 'Three deposits of RM50 reach RM150.';

  @override
  String get repairLessonTitle => 'Repair or replace?';

  @override
  String get repairQuestion =>
      'A RM90 repair and a RM360 replacement both keep your phone working for a year. Which costs less?';

  @override
  String get repairAnswer => 'Repairing saves RM270 for the same year of use.';

  @override
  String get tripLessonTitle => 'An unexpected school trip';

  @override
  String get tripQuestion =>
      'You have RM80 left. A school trip costs RM35 and lunch costs RM25. How much can you still spend?';

  @override
  String get tripAnswer =>
      'Reserve both costs first. RM80 minus RM60 leaves RM20.';

  @override
  String get weeklyLessonTitle => 'Plan four weeks';

  @override
  String get weeklyQuestion =>
      'From RM100, save RM20 first. What weekly limit will last four weeks?';

  @override
  String get weeklyAnswer =>
      'Divide the remaining RM80 by four to get RM20 per week.';

  @override
  String get bankService => 'Banking services';

  @override
  String get bankSave => 'Savings account';

  @override
  String get bankDeposit => 'Deposit';

  @override
  String get bankWithdraw => 'Withdraw';

  @override
  String get bankInterest => 'Savings interest';

  @override
  String bankCovered(String amount) {
    return 'Savings covered $amount of the shortfall.';
  }

  @override
  String get bankRules =>
      'Simulated 2% per year. Each month, savings earn 2% ÷ 12 before any shortfall is covered automatically. Transfers are free.';

  @override
  String get bankAmount => 'Amount (RM)';

  @override
  String get bankMinimum => 'Minimum deposit RM 10';

  @override
  String get bankLimit => 'Enter a valid amount within the available balance.';

  @override
  String bankDone(String amount) {
    return 'Transferred $amount';
  }

  @override
  String get bankAfter => 'Savings after transfer';

  @override
  String get bankCash => 'Spending balance';

  @override
  String get bankExpected => 'Interest at month-end';

  @override
  String get bankLoans => 'Compare offers, review repayments or settle early.';

  @override
  String get bankRelease => 'Bank Seri Makmur';

  @override
  String get bankNew =>
      'Visit the bank on Shopping Street to manage savings and loans.';

  @override
  String get bankAtm => 'Savings ATM';

  @override
  String get bankRetry => 'Balance changed. Check the amount and try again.';

  @override
  String get centreTitle => 'Help Centre';

  @override
  String get centreWelcome => 'Your first month';

  @override
  String get centreIntro => 'Practise a month or look up a financial term.';

  @override
  String get centreStart => 'Quick start';

  @override
  String get centreExplore => 'Explore game features';

  @override
  String get centreFaq => 'Frequently asked questions';

  @override
  String get centrePlan => 'Plan your month';

  @override
  String get centrePlanTip =>
      'Tap your balance on Home to see what will be left after bills.';

  @override
  String get centreBuy => 'Make purchases';

  @override
  String get centreBuyTip =>
      'Check essential targets in Spending before you shop for extras.';

  @override
  String get centreQuest => 'Complete quests';

  @override
  String get centreQuestTip =>
      'Open Quests to see your goals. Try a price comparison for XP.';

  @override
  String get centreEnd => 'End the month';

  @override
  String get centreEndTip =>
      'Pay any utility bill, then end the month on Home. Compare the costs of event choices.';

  @override
  String get centreScore => 'Read your score';

  @override
  String get centreScoreTip =>
      'Check the recap for missed goals and tips for next month.';

  @override
  String get centreGrow => 'Level up';

  @override
  String get centreGrowTip =>
      'Every 500 XP earns a level. Tap your level on Home to track progress.';

  @override
  String get centreBank => 'Banking and loans';

  @override
  String get centreBankTip =>
      'Open Bank Seri Makmur in Shop to deposit or withdraw savings. From age 18, compare personal loans there. You can have one at a time. Repayments start next month.';

  @override
  String get centreStudy => 'Education and PTPTN';

  @override
  String get centreStudyTip =>
      'Open Education on Home to compare courses, fees and funding. A degree requires Foundation, A-Levels or a diploma. PTPTN is a loan you must repay even if you withdraw.';

  @override
  String get centreWork => 'Careers and promotions';

  @override
  String get centreWorkTip =>
      'Open Career on Home to compare jobs. A salary stays fixed until you change jobs or accept a promotion. Review the new pay before accepting.';

  @override
  String get centreHealth => 'Household wellbeing';

  @override
  String get centreHealthTip =>
      'Tap the wellbeing meters on Home. Lower Stress is better. A shortfall can raise Stress, and sustained high Stress can reduce Health and Joy.';

  @override
  String get centreHomes => 'Housing and vehicles';

  @override
  String get centreHomesTip =>
      'From age 18, compare rent, full payment and instalments in Shop. Check monthly payments in Assets. Renting or owning a home adds utility bills.';

  @override
  String get centreCover => 'Insurance';

  @override
  String get centreCoverTip =>
      'Choose cover in Assets before ending the month. Medical cover helps with unexpected clinic visits and vehicle cover helps with breakdowns. Premiums apply even without a claim.';

  @override
  String get centreTravel => 'Travel and airport';

  @override
  String get centreTravelTip =>
      'From age 18, visit Lapangan Terbang Seri Bayu in Shop. Compare destinations and cabin fares. To change your one return trip for the month, remove the booking in Spending first.';

  @override
  String get centreReset => 'Bankruptcy and restarting';

  @override
  String get centreResetTip =>
      'Review your final results and spending history. Start again asks you to confirm before clearing this household. Your other household stays saved.';

  @override
  String get centreWhy => 'Why did my Budget Score drop?';

  @override
  String get centreWhyTip =>
      'Check Spending for gaps in groceries, healthcare and utilities. Missing any required target keeps your score below 80. A deficit can also reduce your score.';

  @override
  String get centreFired => 'Why did I lose my job?';

  @override
  String get centreFiredTip =>
      'Three consecutive Budget Scores below 35 trigger a warning. A fourth ends the job. Apply again from Home.';

  @override
  String get centreCombine => 'Can I study while working?';

  @override
  String get centreCombineTip =>
      'Yes. Studying while working adds 2 Stress per month. A full-time job plus a second job adds 4. You can combine up to two commitments.';

  @override
  String get centreEmpty => 'What happens if I run out of money?';

  @override
  String get centreEmptyTip =>
      'At month-end, savings automatically cover a negative spending balance where possible. A balance of RM 0 is safe. If it stays below zero after savings, the run ends.';

  @override
  String get centreInterest => 'How does savings interest work?';

  @override
  String get centreInterestTip =>
      'The game credits 2% per year divided by 12 each month. RM 600 earns RM 1 in the first month. Leave it in savings and the next calculation uses RM 601.';

  @override
  String get centreData => 'Household tiers and data sources';

  @override
  String get centreRelease =>
      'Replay the tutorial, browse six steps and find answers by topic.';

  @override
  String get releaseTitle => 'What’s new';

  @override
  String get releaseLatest => 'Latest';

  @override
  String get releaseVersion => 'Version';

  @override
  String get releaseDate => '17 December 2026';

  @override
  String get releaseAll => 'View all updates';

  @override
  String get releaseDismiss => 'Got it';

  @override
  String get releaseOlder => 'Previous updates';

  @override
  String get archiveMoney => 'Dining, payslips and insurance';

  @override
  String get archiveHousehold => 'Household setup and budgeting';

  @override
  String get archiveHome => 'Home and avatars';

  @override
  String get archiveTown => 'Shops and life events';

  @override
  String get releaseArchive => 'Update archive';

  @override
  String get releaseRecent => 'Recent updates';

  @override
  String get releaseStability => 'Cloud saves and screen layouts';

  @override
  String get releaseStabilityBody =>
      'The game warns you when another session has a newer save. Home scores fit smaller screens, and spending and history are easier to read on desktop.';

  @override
  String get releaseLessons => 'Everyday money decisions';

  @override
  String get releaseLessonsBody =>
      'Try insurance in the tutorial. New quests let you compare restaurant bills, read a payslip and work out your share of a clinic bill.';

  @override
  String get releaseCover => 'Optional insurance';

  @override
  String get releaseCoverBody =>
      'Compare your budget with and without medical or vehicle cover in Assets. Premiums apply every month, even without a claim.';

  @override
  String get releasePayslipBody =>
      'Tap your income on Home to see deductions. Your budget and savings quests use take-home pay.';

  @override
  String get releaseDining => 'Restaurants and receipts';

  @override
  String get releaseDiningBody =>
      'Compare final prices at Warung Sudut Kita, Ayam Express and Dapur Seri. Receipts show any service charge and service tax separately.';

  @override
  String get releasePerformance => 'Smoother browsing';

  @override
  String get releasePerformanceBody =>
      'Home draws the street separately from the moving sky. The basket loads smaller product images.';

  @override
  String get releaseSetup => 'Household review';

  @override
  String get releaseSetupBody =>
      'Check income, essential costs, tuition and what’s left for your first month before you start. Change your avatar without rerolling your household.';

  @override
  String get releaseBudget => 'Budget Score and Stress';

  @override
  String get releaseBudgetBody =>
      'Cover all essentials to score 80 or higher. Missing essentials or running a monthly deficit raises Stress.';

  @override
  String get releaseMood => 'Avatar expressions';

  @override
  String get releaseMoodBody =>
      'Your avatar reacts to household wellbeing. Tap the meters on Home for a mood update and a tip.';

  @override
  String get releaseScene => 'Your home and car';

  @override
  String get releaseSceneBody =>
      'See your current home and most recently acquired car on Home. Switch between daytime, sunset and night views.';

  @override
  String get releaseShops => 'Shopping street and checkout';

  @override
  String get releaseShopsBody =>
      'Explore Malaysian storefronts, compare two products side by side and try cheaper swaps for rice or a school backpack before paying.';

  @override
  String get releaseChoices => 'Shopping and life events';

  @override
  String get releaseChoicesBody =>
      'Visit Bengkel Maju, Kedai Kitar and Ria Arena. Check how choices such as postponing a repair can affect next month’s budget.';

  @override
  String get releaseQuests => 'Quests and achievements';

  @override
  String get releaseQuestsBody =>
      'Take on five different quests each month and earn bonus XP for eight milestones. Replay the practice month to compare your decisions.';

  @override
  String get releaseNew => 'New feature';

  @override
  String get releaseDesign => 'UI improvement';

  @override
  String get releaseBalance => 'Gameplay balance';

  @override
  String get releaseFix => 'Fix';

  @override
  String get releaseHistory => 'Update history';

  @override
  String get releaseHistoryBody => 'Revisit release notes anytime in Settings.';

  @override
  String get releaseStudy => 'Study after job loss';

  @override
  String get releaseStudyBody =>
      'Start or resume studies while looking for work.';

  @override
  String get releaseAirport => 'Seri Bayu Airport';

  @override
  String get releaseAirportBody =>
      'Compare return fares across three cabin classes.';

  @override
  String get releaseLoans => 'Loan dashboard';

  @override
  String get releaseLoansBody =>
      'See what’s due this month and track repayment progress.';

  @override
  String get releaseStress =>
      'Studying alone adds no extra Stress. Working while studying adds 2 Stress per month.';

  @override
  String get releasePaths => 'Education and careers';

  @override
  String get releasePathsBody =>
      'Compare tuition by field and see which roles your qualification can unlock.';

  @override
  String get releasePrices => 'Price challenges';

  @override
  String get releasePricesBody =>
      'Compare everyday costs in rotating monthly quests.';

  @override
  String get airTitle => 'Lapangan Terbang Seri Bayu';

  @override
  String get airService => 'Services · Flights';

  @override
  String get airHero => 'Where to next?';

  @override
  String get airFrom => 'Return flights from Kuala Lumpur';

  @override
  String get airWhere => 'Choose a destination';

  @override
  String get airSeat => 'Choose a cabin';

  @override
  String get airUnit => 'Return fare per person';

  @override
  String get airPeople => 'Travellers';

  @override
  String get airEconomy => 'Economy';

  @override
  String get airBusiness => 'Business';

  @override
  String get airFirst => 'First Class';

  @override
  String get airBag => '7 kg cabin bag';

  @override
  String get airLeg => 'Extra legroom';

  @override
  String get airSuite => 'Private suite';

  @override
  String get airTrip => 'Your trip';

  @override
  String get airReturn => 'Return';

  @override
  String get airAvailable => 'After bills and essentials';

  @override
  String get airCost => 'Flight cost';

  @override
  String get airRemaining => 'Left this month';

  @override
  String get airShort => 'Monthly shortfall';

  @override
  String get airReview => 'Review flight';

  @override
  String get airBook => 'Confirm booking';

  @override
  String get airBack => 'Change flight';

  @override
  String get airDebit => 'Bank balance after booking';

  @override
  String get airBudget =>
      'Estimate before unexpected events. Unpaid basket items are excluded.';

  @override
  String get airTiming => 'At month-end';

  @override
  String get airWarning =>
      'This trip leaves a shortfall after essentials. A deficit can increase Stress.';

  @override
  String get airNoCash => 'Not enough bank balance for this payment.';

  @override
  String get airSuccess => 'Trip booked';

  @override
  String get airRefund =>
      'You can remove tickets in Spending before month-end.';

  @override
  String get airLimit =>
      'One return trip per month. Remove the current booking in Spending to change it.';

  @override
  String get airAge => 'Flight bookings open at age 18.';

  @override
  String get airChanged =>
      'Your monthly plan changed. Please review the fare again.';

  @override
  String get airCompareTitle => 'Compare return fares';

  @override
  String get airCompareDesc =>
      'Review flights to two different destinations at Seri Bayu Airport. No booking needed.';

  @override
  String get airBudgetTitle => 'Leave room for the journey';

  @override
  String get airBudgetDesc =>
      'Choose a return fare that leaves enough for food and local transport.';

  @override
  String get airQuiz =>
      'You have RM 800 for a trip and need RM 180 for food and local transport. Which return fare fits?';

  @override
  String get airWhy =>
      'You can spend up to RM 620 on flights. The RM 240 fare leaves RM 380 after food and transport.';

  @override
  String get airOpen => 'Open airport';

  @override
  String get airDone => 'Back to Shop';

  @override
  String get airWallet => 'Bank balance';

  @override
  String get airManage => 'View tickets';

  @override
  String get airOne => '1 traveller';

  @override
  String airCount(int count) {
    return '$count travellers';
  }

  @override
  String get airFlight => 'Flight';

  @override
  String get airReviewOnly =>
      'Compare fares for free. You only pay when you confirm.';

  @override
  String get studySeeking =>
      'You can study while looking for work. Budget for tuition without a salary or student allowance. You can take part-time shifts in Career.';

  @override
  String get studyEmployerLocked =>
      'Employer support requires a full-time job at enrolment.';

  @override
  String get studySelfPay =>
      'No funding is available for this course without employer support.';

  @override
  String get studyShiftsOnly =>
      'You keep your part-time pay. No student allowance is added.';

  @override
  String get studySeekingStress =>
      'Study alone adds no Stress. Working while studying adds 2 Stress per month.';

  @override
  String get studyJobLimit =>
      'Pause your studies or leave your part-time job before applying for full-time work.';

  @override
  String get studyPlanTitle => 'Plan your studies';

  @override
  String get studyChoose => 'Choose your programme';

  @override
  String get studyEntry => 'Entry requirements';

  @override
  String get studyFundingTitle => 'How will you pay?';

  @override
  String get studyToFunding => 'Choose funding';

  @override
  String get studyOther => 'Other funding options';

  @override
  String get studyUnavailable => 'Unavailable funding';

  @override
  String get studyFullFee => 'Monthly tuition';

  @override
  String get studyDue => 'First payment';

  @override
  String get studyNoSupport => 'Without funding';

  @override
  String get studyRefund => 'Refund next month';

  @override
  String get studyEmployer => 'Employer pays';

  @override
  String get studySavings => 'From KWSP';

  @override
  String get studyOptional => 'All requests are optional.';

  @override
  String get studyWork => 'Keep your salary';

  @override
  String get studyLoanNote => 'PTPTN adds to your debt.';

  @override
  String get priceQuestbreakfast => 'Breakfast on a budget';

  @override
  String get priceHintbreakfast => 'Compare nasi lemak and roti canai.';

  @override
  String get priceQuestfares => 'Cheapest commute';

  @override
  String get priceHintfares =>
      'Compare two fares for the bus, train or ride-hailing.';

  @override
  String get priceQuestdrinks => 'Better value drinks';

  @override
  String get priceHintdrinks =>
      'Compare two drinks from teh tarik, bubble tea and lemon tea.';

  @override
  String get priceQuesthealth => 'Affordable healthcare';

  @override
  String get priceHinthealth => 'Compare a first aid kit and a thermometer.';

  @override
  String get priceQuestdining => 'Dining decisions';

  @override
  String get priceHintdining =>
      'Compare the final prices of a chicken burger and chicken chop at two restaurants.';

  @override
  String get priceQuestessentials => 'Household essentials';

  @override
  String get priceHintessentials =>
      'Check the prices of shampoo and body wash.';

  @override
  String get priceQuestsnacks => 'Snack smart';

  @override
  String get priceHintsnacks => 'Compare the prices of kuih and a fruit cup.';

  @override
  String get priceQuestdigital => 'Digital subscriptions';

  @override
  String get priceHintdigital =>
      'Compare two passes for music, video or digital books.';

  @override
  String get priceQuestmeals => 'Eating in or out';

  @override
  String get priceHintmeals =>
      'Compare a pack of ten eggs with ready-made sandwiches.';

  @override
  String get pathDiploma => 'Diploma';

  @override
  String get pathDegree => 'Degree';

  @override
  String get pathWork => 'Work';

  @override
  String get pathEarning => 'Start earning';

  @override
  String get pathTotal => 'Total fees';

  @override
  String get pathMonthly => 'Monthly fee';

  @override
  String pathOdds(int percent) {
    return '$percent% chance';
  }

  @override
  String get pathSupport => 'Covers the remaining fees';

  @override
  String get pathAward => 'Covers half the fees';

  @override
  String get pathLoan => 'Borrow up to the loan limit';

  @override
  String get pathLoanNote => 'Repay up to RM150 a month once you start work.';

  @override
  String get pathRules => 'Funding is decided when you enrol.';

  @override
  String get pathBudget => 'Your first month';

  @override
  String get pathAllowance => 'Living allowance';

  @override
  String get pathShifts => 'Part-time pay after deductions';

  @override
  String get pathTuition => 'Tuition you pay';

  @override
  String get pathLoanDraw => 'Added to PTPTN debt';

  @override
  String get pathBalance => 'Left after tuition';

  @override
  String get pathShort => 'Tuition shortfall';

  @override
  String get pathConditional => 'If all requests are approved';

  @override
  String get pathWithout => 'Left without funding';

  @override
  String get pathBeforeLiving => 'Before living costs';

  @override
  String get pathEnrol => 'Enrol now';

  @override
  String get pathJobHint =>
      'Pick a full-time career or start with part-time shifts.';

  @override
  String get pathStudyShift => '+2 Stress each month';

  @override
  String get pathRemove => 'Remove shifts';

  @override
  String get pathDetails => 'How funding works';

  @override
  String get eduFoundation => 'Foundation';

  @override
  String get eduALevels => 'A-Levels';

  @override
  String get eduPreU => 'Pre-university';

  @override
  String get eduPreUShort => 'Pre-U';

  @override
  String get eduDiplomaCredit =>
      'A degree in the same field takes 12 fewer months.';

  @override
  String get eduField => 'Field of study';

  @override
  String get eduBusiness => 'Business & Finance';

  @override
  String get eduTech => 'Information Technology';

  @override
  String get eduScience => 'Science';

  @override
  String get eduEngineering => 'Engineering';

  @override
  String get eduArts => 'Arts & Communication';

  @override
  String get eduDegreeLocked =>
      'Unlock a degree with Foundation, A-Levels or a diploma.';

  @override
  String get eduTransfer =>
      '12 months of credit applied. You pay for 24 months.';

  @override
  String get eduSwitchField => 'A different field takes the full 36 months.';

  @override
  String get eduLegacyField =>
      'No diploma field on record. The full 36 months apply.';

  @override
  String get eduALevelPrivate => 'A-Levels are private only in this game.';

  @override
  String get eduNoPreLoan =>
      'In this game, only private Foundation students can request PTPTN before a diploma or degree.';

  @override
  String get eduPreWorkAid =>
      'Work-study funding for pre-university courses is limited to employer support.';

  @override
  String get eduContinue => 'Continue studying or start work';

  @override
  String get eduFieldSaved => 'Qualification field';

  @override
  String get eduFundingLimit => 'Monthly loan limit';

  @override
  String get careerAfter => 'After graduation';

  @override
  String get careerMatch => 'Field match';

  @override
  String get careerBonus => 'Qualification';

  @override
  String get careerBase => 'Base hiring chance';

  @override
  String get careerMax => 'With two correct answers';

  @override
  String get careerFuture =>
      'Estimated monthly salaries at your current experience. Apply for a new role to change your pay.';

  @override
  String get careerLeadRule =>
      'Lead applications require 36 paid months in the matching career for the master’s shortcut.';

  @override
  String get careerPre =>
      'Unlocks diploma and degree study. No field bonus yet.';

  @override
  String get careerPoints => 'Hiring bonus (percentage points)';

  @override
  String get careerRole => 'Eligible roles';

  @override
  String get careerWork => 'Starting work';

  @override
  String get goalQuest => 'Save for a school bag';

  @override
  String get annualQuest => 'Prepare for an annual bill';

  @override
  String get goalQuiz =>
      'A school bag costs RM60. You have RM15 and three months to save. How much each month?';

  @override
  String get goalFeedback =>
      'Save RM15 for three months to cover the remaining RM45.';

  @override
  String get annualQuiz =>
      'A RM360 bill is due in six months. How much should you set aside each month?';

  @override
  String get annualFeedback =>
      'Six monthly savings of RM60 cover the full RM360 bill.';

  @override
  String get questNeedsIncome =>
      'Monthly income is needed for this savings goal.';

  @override
  String get pantryStocked => 'Kitchen stocked';

  @override
  String pantryGap(String amount) {
    return '$amount of pantry essentials left to cover.';
  }

  @override
  String afterOuting(String amount) {
    return 'After this outing and essentials: $amount';
  }

  @override
  String get recapHeading => 'Monthly recap';

  @override
  String get recapEssentials => 'Essentials still to cover';

  @override
  String recapQuestCount(String done, String total) {
    return '$done of $total completed';
  }

  @override
  String get streetTitle => 'Shopping street';

  @override
  String get streetProperty => 'Property & services';

  @override
  String get streetLeisure => 'Leisure & lifestyle';

  @override
  String get optionalIdea => 'Shopping idea · Optional';

  @override
  String get streetGroceries => 'Shop groceries';

  @override
  String get streetOutings => 'Compare outings';

  @override
  String get streetFare => 'Compare fares';

  @override
  String get streetSchool => 'Find school supplies';

  @override
  String get streetLunch => 'Compare lunches';

  @override
  String get streetXp => 'XP quest';

  @override
  String get streetAdded => 'XP added';

  @override
  String get streetCompare => 'Compare grocery prices';

  @override
  String get streetCompareYouth => 'Compare lunch prices';

  @override
  String get streetRiceHint => 'Check the price per kg of two rice packs.';

  @override
  String get streetYouthHint =>
      'Check two different lunch options in the shop.';

  @override
  String get valueRice => 'Value rice';

  @override
  String get valueRiceHint => 'A budget 5 kg pack of rice for home cooking.';

  @override
  String get householdArrangements => 'Household arrangements';

  @override
  String get householdCount => 'People in this household';

  @override
  String get familyShelter => 'Staying with family';

  @override
  String get familyShelterHint =>
      'You have a stable place to stay with your family.';

  @override
  String get familyShelterOff => 'You need to arrange your own accommodation.';

  @override
  String get loanDueNow => 'Due at month-end';

  @override
  String get loanOutstanding => 'Total outstanding';

  @override
  String get loanBalance => 'Remaining balance';

  @override
  String get loanInstalment => 'Monthly instalment';

  @override
  String get loanBreakdown => 'Repayment details';

  @override
  String get loanRepaidLabel => 'Repaid';

  @override
  String get loanClosed => 'Paid off';

  @override
  String get loanMinIncome => 'Minimum monthly income';

  @override
  String get loanRange => 'Loan amount';

  @override
  String get loanTerm => 'Term';

  @override
  String loanYearsRange(int years) {
    return '2–$years years';
  }

  @override
  String get loanLowIncome => 'Income below minimum';

  @override
  String get loanNoDebt => 'No outstanding repayments';

  @override
  String get loanNoStudyDue => 'PTPTN repayments are paused this month.';

  @override
  String get loanDetailRate => 'Annual flat rate';

  @override
  String get loanOriginal => 'Original amount';

  @override
  String get loanTotalCost => 'Total repayment';

  @override
  String get loanHow => 'How loans work';

  @override
  String get walkCommute => 'Can walk or share a regular ride';

  @override
  String get walkCommuteHint =>
      'Bus and train tickets also cover transport this month.';

  @override
  String get shelterResult =>
      'Unstable housing reduced Health and Joy and increased Stress.';

  @override
  String get commuteResult =>
      'Unreliable transport increased Stress and reduced Joy.';

  @override
  String get onTrackBeforeEvent => 'On track before surprise expenses';

  @override
  String get lessonAllowance => 'Stretch your lunch allowance';

  @override
  String get lessonBorrow => 'Compare total repayments';

  @override
  String get allowanceQuestion =>
      'You have RM25 for five school days. Which daily limit lasts all week?';

  @override
  String get loanQuestion =>
      'Two loans cover the same purchase. Which costs less in total?';

  @override
  String get allowanceAnswer => 'RM5 per day covers all five lunches.';

  @override
  String get borrowAnswer =>
      'The totals are RM720 and RM810. The smaller instalment costs RM90 more overall.';

  @override
  String outingRoom(String amount) {
    return 'After bills and essentials: $amount';
  }

  @override
  String netShortfall(String amount) {
    return 'Monthly net is $amount below goal.';
  }

  @override
  String compareProgress(String done, String total) {
    return 'Compare prices · $done/$total';
  }

  @override
  String get shopSearchItems => 'Search shop items';

  @override
  String get shopClearSearch => 'Clear search';

  @override
  String get shopSortBy => 'Sort by';

  @override
  String get shopSortFeatured => 'Catalogue order';

  @override
  String get shopSortPriceAscending => 'Price: low to high';

  @override
  String get shopSortPriceDescending => 'Price: high to low';

  @override
  String get shopSortNameAscending => 'Name: A–Z';

  @override
  String get shopNoMatchingItems =>
      'No matching items. Try another search or category.';

  @override
  String get eduProgrammeTotal => 'Programme fee before funding';

  @override
  String get eduLivingCostsSeparate =>
      'Living costs are separate from these fees.';

  @override
  String eduEstimatedAfterFunding(String amount) {
    return 'First month if selected funding is approved: $amount from your bank balance after any reimbursement';
  }

  @override
  String eduTuitionUpfront(String amount) {
    return 'Pay $amount upfront before reimbursement.';
  }

  @override
  String eduEstimatedLoanDraw(String amount) {
    return 'Estimated loan draw this month: $amount. You’ll repay this later.';
  }

  @override
  String get lessonTitleUnit => 'Compare the unit price';

  @override
  String get lessonTitleDeal => 'Spot the deal trap';

  @override
  String get lessonTitleNeeds => 'Cover needs first';

  @override
  String get lessonDescription =>
      'Make a smart choice in a Shop practice scenario.';

  @override
  String get lessonOpen => 'Try shopping quest';

  @override
  String get lessonComplete => 'Practice completed';

  @override
  String get lessonCheck => 'Check answer';

  @override
  String get lessonCorrect => 'Correct';

  @override
  String get lessonTryAgain => 'Try again';

  @override
  String lessonSingle(String price) {
    return 'One pack · $price';
  }

  @override
  String lessonBundle(String count, String price) {
    return '$count packs · $price';
  }

  @override
  String lessonUnitQuestion(String item) {
    return 'You’re comparing identical packs of $item. Which option costs less per pack?';
  }

  @override
  String lessonDealQuestion(String item) {
    return 'You only need one pack of $item. Which option lets you spend the least?';
  }

  @override
  String lessonUnitFeedback(String single, String perPack) {
    return 'The single pack costs $single per pack. The bundle costs $perPack per pack. The bundle only gives better value if you use the extra packs.';
  }

  @override
  String lessonDealFeedback(String extra) {
    return 'The bundle has a lower price per pack, but you spend $extra more than buying the one pack you need.';
  }

  @override
  String lessonNeedsQuestion(String budget, String reserve) {
    return 'Your practice budget is $budget. Add both essentials and keep at least $reserve for later.';
  }

  @override
  String get lessonNeedsFeedback =>
      'Buy both essentials. Leave the optional item out to protect your cash buffer.';

  @override
  String lessonEssential(String price) {
    return 'Essential · $price';
  }

  @override
  String lessonOptional(String price) {
    return 'Optional · $price';
  }

  @override
  String lessonBasketRemaining(String amount) {
    return 'Cash left in the practice budget: $amount';
  }

  @override
  String get wellbeingHealthTip =>
      'Cover your essentials when you’re responsible for them.';

  @override
  String get wellbeingStressTip =>
      'Check your projected monthly balance before paying.';

  @override
  String get wellbeingJoyTip =>
      'Choose a free outing or time with family when it’s offered.';

  @override
  String get wellbeingLowXpAndRecovery =>
      'Less quest bonus XP and a recovery choice';

  @override
  String get wellbeingLowXpEffect => 'Less quest bonus XP';

  @override
  String get wellbeingHealthXpEffect => '+8 XP at month end';

  @override
  String get wellbeingMaxStressRecovery =>
      '−3 health, −3 joy and a recovery choice';

  @override
  String get wellbeingAppliesNow => 'Applies at your current score';

  @override
  String get gameSettings => 'Settings';

  @override
  String get englishLanguage => 'English';

  @override
  String get malayLanguage => 'Bahasa Melayu';

  @override
  String get gameAppearance => 'Appearance';

  @override
  String get openSecondHousehold => 'Open household 2';

  @override
  String get openFirstHousehold => 'Open household 1';

  @override
  String get householdSwitchDetails =>
      'Each household has its own progress and spending history.';

  @override
  String get householdResetDetails =>
      'Return to setup for this household. Starting again replaces this household’s progress and keeps its past spending history.';

  @override
  String get householdFinishSaving =>
      'Finish saving before switching households.';

  @override
  String get householdRetrySaving =>
      'Retry cloud save before switching households.';

  @override
  String get householdLoadOtherFailed => 'Could not open the other household.';

  @override
  String tierPromotionTitle(String tier) {
    return '$tier promotion offer';
  }

  @override
  String tierPromotionPay(String current, String offered) {
    return 'Monthly pay: $current → $offered';
  }

  @override
  String get reviewTierPromotionOnHome =>
      'Go to Home to accept or decline this offer.';

  @override
  String get monthEndPendingPromotion =>
      'You still have a promotion offer. Review it before ending the month, or continue and decide later.';

  @override
  String get monthEndContinueAnyway => 'End month anyway';

  @override
  String get monthEndDecideLater => 'Decide later';

  @override
  String get monthEndBasketTitle => 'Items left in your basket';

  @override
  String monthEndBasketDetails(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'You have $count unpaid items in your basket. Ending the month clears the basket.',
      one:
          'You have 1 unpaid item in your basket. Ending the month clears the basket.',
    );
    return '$_temp0';
  }

  @override
  String get monthEndReviewBasket => 'Review basket';

  @override
  String get acceptTierPromotion => 'Accept promotion';

  @override
  String get declineTierPromotion => 'Decline';

  @override
  String get debtSettleEarly => 'Settle debt early';

  @override
  String debtPayoffAmount(String amount) {
    return 'Payoff amount: $amount';
  }

  @override
  String debtCashAfterSettlement(String amount) {
    return 'Bank balance after settlement: $amount';
  }

  @override
  String debtSettlementShortfall(String amount) {
    return 'You need $amount more in your bank balance.';
  }

  @override
  String debtInstalmentRemoved(String amount) {
    return 'Monthly instalment removed: $amount';
  }

  @override
  String get debtNoLongerOutstanding => 'This debt is no longer outstanding.';

  @override
  String get debtSaveFailed =>
      'Debt changes are saved for this session. Retry cloud save before reloading.';

  @override
  String get debtHomeVehicle => 'Home and vehicle financing';

  @override
  String get earlyDebtSettlements => 'Early debt settlements';

  @override
  String get wellbeingXpAdjustment => 'Wellbeing XP adjustment';

  @override
  String get wellbeingHealthRules =>
      'Health improves when essentials are covered. At 20 or below, it can reduce quest bonus XP. At 80 or above, earn 8 XP, with Excellent Health at 100. At 0, choose a recovery activity.';

  @override
  String get wellbeingStressRules =>
      'A monthly shortfall can raise stress. At 20 or below, gain 2 health. At 0, also gain 3 joy. At 80 or above, lose 3 health and 3 joy. At 100, choose a recovery activity.';

  @override
  String get wellbeingJoyRules =>
      'Life choices can lift joy. At 20 or below, it can reduce quest bonus XP. At 80 or above, lose 3 stress. At 100, also earn 6 XP. At 0, choose a recovery activity.';

  @override
  String get wellbeingTiming =>
      'Effects use your scores at the start of the month and apply at month end. Quest XP lost is capped at 6. Recovery always has a free option.';

  @override
  String get wellbeingScoreGuide => 'What affects these scores?';

  @override
  String get wellbeingHealthRecovery => 'Health needs recovery at month end.';

  @override
  String get wellbeingHealthLow => 'Low health reduces quest bonus XP.';

  @override
  String get wellbeingHealthMax => 'Excellent health · +8 XP at month end';

  @override
  String get wellbeingHealthHigh => 'Good health · +8 XP at month end';

  @override
  String get wellbeingStressMin => 'Fully relaxed · +2 health and +3 joy';

  @override
  String get wellbeingStressLow => 'Low stress · +2 health';

  @override
  String get wellbeingStressMax =>
      'A recovery choice is available at month end.';

  @override
  String get wellbeingStressHigh => 'High stress · −3 health and −3 joy';

  @override
  String get wellbeingJoyRecovery => 'Joy needs recovery at month end.';

  @override
  String get wellbeingJoyLow => 'Low joy reduces quest bonus XP.';

  @override
  String get wellbeingJoyMax => 'Thriving · +6 XP and −3 stress';

  @override
  String get wellbeingJoyHigh => 'High joy · −3 stress';

  @override
  String get wellbeingRecoveryEvent => 'Time to recover';

  @override
  String get wellbeingRecoveryDescription =>
      'A wellbeing score reached its limit. Pick an activity to help your household recover.';

  @override
  String get wellbeingExtraCare => 'Get extra care';

  @override
  String get wellbeingExtraCareResult =>
      'Your household paid for extra care and took time to recover.';

  @override
  String shopCartCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get shopContinueShopping => 'Continue shopping';

  @override
  String get shopCheckoutPreview => 'Checkout preview';

  @override
  String shopUnitPrice(String price) {
    return '$price each';
  }

  @override
  String shopRemoveItem(String item) {
    return 'Remove $item';
  }

  @override
  String get shopPantryTitle => 'Restock the kitchen';

  @override
  String get shopPantryPrompt =>
      'Compare pantry staples with a grocery bundle. What covers your needs while leaving room for savings?';

  @override
  String get shopOutingTitle => 'Make room for a day out';

  @override
  String get shopOutingPrompt =>
      'Pick an affordable outing, or save the money for another month. Check what you would have left before deciding.';

  @override
  String get shopCommuteTitle => 'Find a ride across town';

  @override
  String get shopCommutePrompt =>
      'Compare bus, train and ride-hailing fares. How much extra would you pay for a more convenient ride?';

  @override
  String get shopSchoolTitle => 'Get ready for school';

  @override
  String get shopSchoolPrompt =>
      'Compare stationery, shoes and a school bag. Choose what you need now and leave some allowance for later.';

  @override
  String get shopLunchTitle => 'Plan your school lunch';

  @override
  String get shopLunchPrompt =>
      'Compare a snack pack, ingredients for a packed lunch and a ready-made meal. Which fits your allowance today?';

  @override
  String get shopNeedsCoveredByFamily =>
      'Your family covers household essentials. Plan with your own allowance.';

  @override
  String shopNeedCovered(String category) {
    return '$category covered';
  }

  @override
  String shopNeedRemaining(String category, String amount) {
    return '$category needs $amount';
  }

  @override
  String shopChoicePrice(String current, String base) {
    return '$current this month · $base base game price';
  }

  @override
  String get shopCompareChoices => 'Compare choices';

  @override
  String get shopPlanEssentials => 'Add suggested essentials';

  @override
  String shopReviewBasket(String total) {
    return 'Review basket · $total';
  }

  @override
  String get shopBasket => 'Your basket';

  @override
  String get shopEmptyBasket => 'Your basket is empty.';

  @override
  String get shopNeedsAfterBasket => 'Essentials after checkout';

  @override
  String shopNetPreview(String amount) {
    return 'Projected monthly net after scheduled bills: $amount';
  }

  @override
  String get shopForecastNote => 'Life events can change this estimate.';

  @override
  String shopSavingsGoal(String amount) {
    return 'Monthly savings goal: $amount';
  }

  @override
  String get shopSavingsWarning =>
      'This plan would use some of your existing savings.';

  @override
  String shopCheckout(String total) {
    return 'Pay $total';
  }

  @override
  String shopBasketPurchased(String total, String net) {
    return 'Paid $total. Projected monthly net: $net.';
  }

  @override
  String shopAddToBasket(String total) {
    return 'Add to basket · $total';
  }

  @override
  String get recapPurchases => 'Purchases & bills';

  @override
  String get recapFeatured => 'Featured items included';

  @override
  String get recapReached => 'Savings goal reached';

  @override
  String get recapRemaining => 'Still to save';

  @override
  String get recapSavingsUsed => 'Savings used';

  @override
  String shopRecapSpent(String amount) {
    return 'Purchases and paid bills this month: $amount';
  }

  @override
  String shopRecapUsedSavings(String amount) {
    return 'This month used $amount from your savings.';
  }

  @override
  String shopRecapGoalMet(String goal) {
    return 'You reached your $goal savings goal.';
  }

  @override
  String shopRecapGoalMissed(String amount) {
    return 'You were $amount short of your savings goal.';
  }

  @override
  String shopCashAfterBasket(String amount) {
    return 'Cash left immediately after checkout: $amount';
  }

  @override
  String shopShoppingRoom(String amount) {
    return 'Monthly budget left after scheduled bills: $amount';
  }

  @override
  String shopRecapChoice(String amount) {
    return 'You spent $amount on the choices featured in this month’s shop.';
  }

  @override
  String get wirelessMouse => 'Wireless Mouse';

  @override
  String get chargingCable => 'Charging Cable';

  @override
  String get phoneCase => 'Phone Case';

  @override
  String get laptopStand => 'Laptop Stand';

  @override
  String get screenCleaningKit => 'Screen Cleaning Kit';

  @override
  String get portableCharger => 'Portable Charger';

  @override
  String get earphones => 'Earphones';

  @override
  String get uSBDrive => 'USB Drive';

  @override
  String get customPhoneAccessory => 'Custom Phone Accessory';

  @override
  String get streetwearTee => 'Streetwear Tee';

  @override
  String get everydaySneakers => 'Everyday Sneakers';

  @override
  String get personalizedBracelet => 'Personalized Bracelet';

  @override
  String get preLovedDenimJacket => 'Pre-loved Denim Jacket';

  @override
  String get everydayTrousers => 'Everyday Trousers';

  @override
  String get sportswear => 'Sportswear';

  @override
  String get socks => 'Socks';

  @override
  String get raincoat => 'Raincoat';

  @override
  String get faceWash => 'Face Wash';

  @override
  String get lipBalm => 'Lip Balm';

  @override
  String get sunscreen => 'Sunscreen';

  @override
  String get cleanBeautyBalm => 'Clean Beauty Balm';

  @override
  String get tintedLipGloss => 'Tinted Lip Gloss';

  @override
  String get shampoo => 'Shampoo';

  @override
  String get bodyWash => 'Body Wash';

  @override
  String get teenSkincareKit => 'Teen Skincare Kit';

  @override
  String get schoolBackpack => 'School Backpack';

  @override
  String get schoolShoes => 'School Shoes';

  @override
  String get schoolStationerySet => 'School Stationery Set';

  @override
  String get schoolSnackPack => 'School Snack Pack';

  @override
  String get packedLunchIngredients => 'Packed Lunch Ingredients';

  @override
  String get bubbleTea => 'Bubble Tea';

  @override
  String get viralDessertCup => 'Viral Dessert Cup';

  @override
  String get chickenRice => 'Chicken Rice';

  @override
  String get specialtyCoffee => 'Specialty Coffee';

  @override
  String get sandwiches => 'Sandwiches';

  @override
  String get fruitCup => 'Fruit Cup';

  @override
  String get casualDiningSet => 'Casual Dining Set';

  @override
  String get musicStreamingPass => 'Music Streaming Pass';

  @override
  String get videoStreamingPass => 'Video Streaming Pass';

  @override
  String get gamingPass => 'Gaming Pass';

  @override
  String get digitalBookPass => 'Digital Book Pass';

  @override
  String get cloudStorage => 'Cloud Storage';

  @override
  String get languageLearningSubscription => 'Language-learning Subscription';

  @override
  String get digitalNewspaper => 'Digital Newspaper';

  @override
  String get learningPlatform => 'Learning Platform';

  @override
  String get deliveredMeal => 'Delivered Meal';

  @override
  String get deliveredBreakfast => 'Delivered Breakfast';

  @override
  String get vegetarianLunch => 'Vegetarian Lunch';

  @override
  String get familyMealBundle => 'Family Meal Bundle';

  @override
  String get dinnerSet => 'Dinner Set';

  @override
  String get groceryDelivery => 'Grocery Delivery';

  @override
  String get cinemaTicket => 'Cinema Ticket';

  @override
  String get concertTicket => 'Concert Ticket';

  @override
  String get weekendGetaway => 'Weekend Getaway';

  @override
  String get bowlingSession => 'Bowling Session';

  @override
  String get museumEntry => 'Museum Entry';

  @override
  String get fitnessClass => 'Fitness Class';

  @override
  String get comicBook => 'Comic Book';

  @override
  String get novel => 'Novel';

  @override
  String get boardGame => 'Board Game';

  @override
  String get badmintonSet => 'Badminton Set';

  @override
  String get haircut => 'Haircut';

  @override
  String get laundry => 'Laundry';

  @override
  String get phoneRepair => 'Phone Repair';

  @override
  String get tuitionSession => 'Tuition Session';

  @override
  String get houseCleaning => 'House Cleaning';

  @override
  String get homeRepairVisit => 'Home Repair Visit';

  @override
  String get childcareDayPack => 'Childcare Day Pack';

  @override
  String get communityContribution => 'Community Contribution';

  @override
  String get rentalRoom => 'Rental Room';

  @override
  String get studioApartment => 'Studio Apartment';

  @override
  String get affordableApartment => 'Affordable Apartment';

  @override
  String get semiDetachedHouse => 'Semi-detached House';

  @override
  String get usedCompactCar => 'Used Compact Car';

  @override
  String get usedSedan => 'Used Sedan';

  @override
  String get hybridCar => 'Hybrid Car';

  @override
  String get familyMPV => 'Family MPV';

  @override
  String get pantryBulkPack => 'Pantry Bulk Pack';

  @override
  String get rice => 'Rice';

  @override
  String get cookingOil => 'Cooking Oil';

  @override
  String get eggs => 'Eggs';

  @override
  String get bread => 'Bread';

  @override
  String get milk => 'Milk';

  @override
  String get vegetables => 'Vegetables';

  @override
  String get chicken => 'Chicken';

  @override
  String get busTicket => 'Bus Ticket';

  @override
  String get trainFare => 'Train Fare';

  @override
  String get transitMonthlyPass => 'Transit Monthly Pass';

  @override
  String get petrolTopUp => 'Petrol Top-up';

  @override
  String get parkingFee => 'Parking Fee';

  @override
  String get rideHailingTrip => 'Ride-hailing Trip';

  @override
  String get vehicleService => 'Vehicle Service';

  @override
  String get clinicVisit => 'Clinic Visit';

  @override
  String get dentalCheckUp => 'Dental Check-up';

  @override
  String get eyeExamination => 'Eye Examination';

  @override
  String get prescriptionGlasses => 'Prescription Glasses';

  @override
  String get firstAidKit => 'First-aid Kit';

  @override
  String get thermometer => 'Thermometer';

  @override
  String get electricityBill => 'Electricity Bill';

  @override
  String get waterBill => 'Water Bill';

  @override
  String get cookingGas => 'Cooking Gas';

  @override
  String get homeInternet => 'Home Internet';

  @override
  String get prepaidMobileData => 'Prepaid Mobile Data';

  @override
  String get aPortableMouseForStudyAndWork =>
      'A portable mouse for study and work.';

  @override
  String get aUSBChargingCableForEverydayDevices =>
      'A USB charging cable for everyday devices.';

  @override
  String get aProtectiveCaseWithAPatternedFinish =>
      'A protective case with a patterned finish.';

  @override
  String get aStandToRaiseYourLaptopScreen =>
      'A stand to raise your laptop screen.';

  @override
  String get aClothAndCleanerForYourDevices =>
      'A cloth and cleaner for your devices.';

  @override
  String get backupPowerForADayOut => 'Backup power for a day out.';

  @override
  String get wiredEarphonesForMusicAndCalls =>
      'Wired earphones for music and calls.';

  @override
  String get portableStorageForSchoolAndWorkFiles =>
      'Portable storage for school and work files.';

  @override
  String get aPersonalizedAccessoryForYourPhone =>
      'A personalized accessory for your phone.';

  @override
  String get aRelaxedGraphicTee => 'A relaxed graphic tee.';

  @override
  String get casualSneakersForDailyWear => 'Casual sneakers for daily wear.';

  @override
  String get aBraceletWithACustomInitial => 'A bracelet with a custom initial.';

  @override
  String get aSecondhandWardrobeStaple => 'A secondhand wardrobe staple.';

  @override
  String get comfortableTrousersForDailyWear =>
      'Comfortable trousers for daily wear.';

  @override
  String get aComfortableOutfitForExercise =>
      'A comfortable outfit for exercise.';

  @override
  String get aPackOfThreePairsOfEveryday =>
      'A pack of three pairs of everyday socks.';

  @override
  String get aLightweightCoatForRainyDays =>
      'A lightweight coat for rainy days.';

  @override
  String get aGentleDailyFacialCleanser => 'A gentle daily facial cleanser.';

  @override
  String get aMoisturizingBalmForDryLips => 'A moisturizing balm for dry lips.';

  @override
  String get aBottleOfEverydaySunProtection =>
      'A bottle of everyday sun protection.';

  @override
  String get aFragranceFreeMultipurposeBalm =>
      'A fragrance-free multipurpose balm.';

  @override
  String get aLightEverydayTint => 'A light everyday tint.';

  @override
  String get aBottleOfShampooForRegularHair =>
      'A bottle of shampoo for regular hair care.';

  @override
  String get aBottleOfEverydayBodyWash => 'A bottle of everyday body wash.';

  @override
  String get gentleCleanserAndMoisturizer => 'Gentle cleanser and moisturizer.';

  @override
  String get anEverydayBagForBooksAndSchool =>
      'An everyday bag for books and school supplies.';

  @override
  String get aPairOfEverydaySchoolShoes => 'A pair of everyday school shoes.';

  @override
  String get pensPencilsAndNotebooksForSchool =>
      'Pens, pencils and notebooks for school.';

  @override
  String get fruitCrackersAndADrinkForYour =>
      'Fruit, crackers and a drink for your school day.';

  @override
  String get breadEggsAndFruitToPrepareLunch =>
      'Bread, eggs and fruit to prepare lunch at home.';

  @override
  String get milkTeaWithChewyPearls => 'Milk tea with chewy pearls.';

  @override
  String get aLayeredChocolateAndPistachioTreat =>
      'A layered chocolate and pistachio treat.';

  @override
  String get coconutRiceWithSambalAndTraditionalSides =>
      'Coconut rice with sambal and traditional sides.';

  @override
  String get aServingOfChickenWithRiceAnd =>
      'A serving of chicken with rice and soup.';

  @override
  String get aCafMadeSingleOriginCoffee => 'A café-made single-origin coffee.';

  @override
  String get aSmallSelectionOfTraditionalKuih =>
      'A small selection of traditional kuih.';

  @override
  String get freshlyPreparedSandwichesForAQuickMeal =>
      'Freshly prepared sandwiches for a quick meal.';

  @override
  String get aCupOfFreshlyCutFruit => 'A cup of freshly cut fruit.';

  @override
  String get aMainDishAndADrink => 'A main dish and a drink.';

  @override
  String get oneMonthOfMusicStreaming => 'One month of music streaming.';

  @override
  String get oneMonthOfVideoStreaming => 'One month of video streaming.';

  @override
  String get accessToACollectionOfGamesFor =>
      'Access to a collection of games for one month.';

  @override
  String get oneMonthOfAccessToADigital =>
      'One month of access to a digital book library.';

  @override
  String get oneMonthOfExtraOnlineFileStorage =>
      'One month of extra online file storage.';

  @override
  String get oneMonthOfLanguageLessonsAndPractice =>
      'One month of language lessons and practice.';

  @override
  String get oneMonthOfDigitalNewsAccess => 'One month of digital news access.';

  @override
  String get oneMonthOfAccessToOnlineStudy =>
      'One month of access to online study materials.';

  @override
  String get aReadyToEatMealIncludingDelivery =>
      'A ready-to-eat meal including delivery.';

  @override
  String get aBreakfastMealIncludingDelivery =>
      'A breakfast meal including delivery.';

  @override
  String get aMeatFreeLunchIncludingDelivery =>
      'A meat-free lunch including delivery.';

  @override
  String get aSharedFamilyMealIncludingDelivery =>
      'A shared family meal including delivery.';

  @override
  String get aMainDishAndSidesIncludingDelivery =>
      'A main dish and sides including delivery.';

  @override
  String get aSmallGroceryOrderIncludingDelivery =>
      'A small grocery order including delivery.';

  @override
  String get admissionToOneMovieScreening =>
      'Admission to one movie screening.';

  @override
  String get admissionToALiveShow => 'Admission to a live show.';

  @override
  String get aShortLocalTripPackage => 'A short local trip package.';

  @override
  String get oneGameOfBowlingWithShoeRental =>
      'One game of bowling with shoe rental.';

  @override
  String get admissionToALocalMuseum => 'Admission to a local museum.';

  @override
  String get aSingleInstructorLedClass => 'A single instructor-led class.';

  @override
  String get aPaperbackStoryForLeisureReading =>
      'A paperback story for leisure reading.';

  @override
  String get aNewStoryToReadInYour => 'A new story to read in your free time.';

  @override
  String get aTabletopGameToPlayWithFamily =>
      'A tabletop game to play with family or friends.';

  @override
  String get aRacketAndShuttlecocksForGamesWith =>
      'A racket and shuttlecocks for games with friends.';

  @override
  String get aBasicHaircutAtALocalSalon => 'A basic haircut at a local salon.';

  @override
  String get aWashAndDryLoadOfEveryday =>
      'A wash-and-dry load of everyday clothes.';

  @override
  String get aBasicPhoneRepairService => 'A basic phone repair service.';

  @override
  String get oneGuidedAcademicTuitionSession =>
      'One guided academic tuition session.';

  @override
  String get aBasicHouseholdCleaningSession =>
      'A basic household cleaning session.';

  @override
  String get basicPlumbingOrElectricalCallOut =>
      'Basic plumbing or electrical call-out.';

  @override
  String get flexibleSupervisedChildcareSupport =>
      'Flexible supervised childcare support.';

  @override
  String get supportAVerifiedLocalCommunityProgramme =>
      'Support a verified local community programme.';

  @override
  String get aMonthlyRentalForIndependentLiving =>
      'A monthly rental for independent living.';

  @override
  String get compactCityLivingNearTransit =>
      'Compact city living near transit.';

  @override
  String get aHomeWithPurchaseAndInstalmentOptions =>
      'A home with purchase and instalment options.';

  @override
  String get aModestFreeholdHomeWithRoomTo =>
      'A modest freehold home with room to grow.';

  @override
  String get aPracticalFamilyTerraceHouse =>
      'A practical family terrace house.';

  @override
  String get aRentedCondominiumWithSharedFacilities =>
      'A rented condominium with shared facilities.';

  @override
  String get aPrestigeHomeForAResilientHousehold =>
      'A prestige home for a resilient household.';

  @override
  String get fuelEfficientEverydayTransport =>
      'Fuel-efficient everyday transport.';

  @override
  String get comfortAndBootSpaceForTheFamily =>
      'Comfort and boot space for the family.';

  @override
  String get anEverydayVehicleWithPurchaseAndInstalment =>
      'An everyday vehicle with purchase and instalment options.';

  @override
  String get electricDrivingWithLowerRoutineFuelCost =>
      'Electric driving with lower routine fuel cost.';

  @override
  String get riceVegetablesProteinAndStaples =>
      'Rice, vegetables, protein and staples.';

  @override
  String get largerValueHouseholdPantryBundle =>
      'Larger-value household pantry bundle.';

  @override
  String get a5KgBagOfRiceFor => 'A 5 kg bag of rice for home cooking.';

  @override
  String get a2KgBottleOfCookingOil => 'A 2 kg bottle of cooking oil.';

  @override
  String get aPackOfTenEggs => 'A pack of ten eggs.';

  @override
  String get aLoafOfSlicedBread => 'A loaf of sliced bread.';

  @override
  String get a1LitreCartonOfMilk => 'A 1 litre carton of milk.';

  @override
  String get aSelectionOfFreshVegetables => 'A selection of fresh vegetables.';

  @override
  String get a1KgPortionOfFreshChicken => 'A 1 kg portion of fresh chicken.';

  @override
  String get aSingleLocalBusJourney => 'A single local bus journey.';

  @override
  String get aSingleLocalTrainJourney => 'A single local train journey.';

  @override
  String get predictablePublicTransportSpending =>
      'Predictable public-transport spending.';

  @override
  String get aFuelTopUpForEverydayDriving =>
      'A fuel top-up for everyday driving.';

  @override
  String get aShortParkingSession => 'A short parking session.';

  @override
  String get aShortLocalRideHailingJourney =>
      'A short local ride-hailing journey.';

  @override
  String get preventiveMaintenanceBeforeABreakdown =>
      'Preventive maintenance before a breakdown.';

  @override
  String get primaryCareConsultationAndBasicMedicine =>
      'Primary-care consultation and basic medicine.';

  @override
  String get routineExaminationAndCleaning =>
      'Routine examination and cleaning.';

  @override
  String get aRoutineVisionExamination => 'A routine vision examination.';

  @override
  String get aBasicFrameAndPrescriptionLenses =>
      'A basic frame and prescription lenses.';

  @override
  String get basicDressingsAndSuppliesForMinorInjuries =>
      'Basic dressings and supplies for minor injuries.';

  @override
  String get aDigitalThermometerForCheckingTemperature =>
      'A digital thermometer for checking temperature.';

  @override
  String get oneMonthOfHouseholdElectricityUsage =>
      'One month of household electricity usage.';

  @override
  String get oneMonthOfHouseholdWaterUsage =>
      'One month of household water usage.';

  @override
  String get aHouseholdCookingGasTopUpFor =>
      'A household cooking gas top-up for the month.';

  @override
  String get oneMonthOfHouseholdConnectivity =>
      'One month of household connectivity.';

  @override
  String get aPrepaidDataTopUpForStaying =>
      'A prepaid data top-up for staying connected.';

  @override
  String get language => 'Language';

  @override
  String welcome(String arg0) {
    return 'Welcome, $arg0';
  }

  @override
  String get welcomeToRinggitSavvy => 'Welcome to RinggitSavvy';

  @override
  String get buildAHomeBuildResilience => 'Build a home.\nBuild resilience.';

  @override
  String get mALAYSIANMONEYSIM => 'MALAYSIAN MONEY SIM';

  @override
  String get chooseHowYouWantToPlay => 'Choose how you want to play.';

  @override
  String get playAsGuest => 'Play as guest';

  @override
  String get playingAsGuest => 'Playing as guest';

  @override
  String get guestProgressLastsOnlyForThisSession =>
      'Guest progress lasts only for this session.';

  @override
  String get createAnAccount => 'Create an account';

  @override
  String get logIn => 'Log in';

  @override
  String get logOut => 'Log out';

  @override
  String get register => 'Register';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get enterAValidEmail => 'Enter a valid email';

  @override
  String get useAtLeast6Characters => 'Use at least 6 characters';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get alreadyHaveAnAccountLogIn => 'Already have an account? Log in';

  @override
  String get newHereRegister => 'New here? Register';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get accountSignInNeedsSupabaseConfiguration =>
      'Account sign in needs Supabase configuration.';

  @override
  String get checkYourEmailToConfirmYourAccount =>
      'Check your email to confirm your account, then log in.';

  @override
  String signInFailed(String arg0) {
    return 'Sign in failed: $arg0';
  }

  @override
  String googleSignInFailed(String arg0) {
    return 'Google sign in failed: $arg0';
  }

  @override
  String get ifAnAccountExistsForThisEmail =>
      'If an account exists for this email, you will receive a password reset link. Check your inbox and spam folder.';

  @override
  String get couldNotSendTheResetEmailCheck =>
      'Could not send the reset email. Check your connection and try again.';

  @override
  String get couldNotCompleteThisRequestCheckYour =>
      'Could not complete this request. Check your connection and try again.';

  @override
  String get passwordUpdated => 'Password updated';

  @override
  String get resetYourPassword => 'Reset your password';

  @override
  String get yourNewPasswordIsReadyToUse =>
      'Your new password is ready to use.';

  @override
  String get continueToRinggitSavvy => 'Continue to RinggitSavvy';

  @override
  String get openAValidResetLinkFromYour =>
      'Open a valid reset link from your email to choose a new password.';

  @override
  String get openAValidPasswordResetLinkFrom =>
      'Open a valid password reset link from your email.';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get updatePassword => 'Update password';

  @override
  String get backToLogIn => 'Back to log in';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get yourResetSessionHasExpiredRequestA =>
      'Your reset session has expired. Request a new reset email.';

  @override
  String get thisResetLinkIsInvalidOrHas =>
      'This reset link is invalid or has expired. Request a new reset email.';

  @override
  String get invalidLoginCredentials => 'Invalid login credentials';

  @override
  String get emailNotConfirmed => 'Email not confirmed';

  @override
  String get userAlreadyRegistered => 'User already registered';

  @override
  String get signupRequiresAValidPassword => 'Signup requires a valid password';

  @override
  String get emailRateLimitExceeded => 'Email rate limit exceeded';

  @override
  String get couldNotRestoreYourGame => 'Could not restore your game';

  @override
  String get retryLoading => 'Retry loading';

  @override
  String get couldNotLoadYourSavedGameCheck =>
      'Could not load your saved game. Check your connection and the game_saves table permissions, then retry. Your cloud save has not been replaced.';

  @override
  String get restoreYourSavedGameBeforeStartingA =>
      'Restore your saved game before starting a new one.';

  @override
  String get manageAHouseholdMonthByMonthYour =>
      'Manage a household month by month. Your choices shape your bank balance, home and future.';

  @override
  String get householdName => 'Household name';

  @override
  String get age => 'Age';

  @override
  String get under18YouReceiveAParentalAllowance =>
      'Under 18: you receive a parental allowance and age-appropriate expenses and quests.';

  @override
  String get message18YouIndependentlyManageHouseholdIncomeBills =>
      '18+: you independently manage household income, bills, assets and debt.';

  @override
  String get chooseAHouseholdClass => 'Choose a household class';

  @override
  String get yourMonthlyAllowanceIsRandomizedBetweenRM150 =>
      'Your monthly allowance varies by age and household tier. Each month the game picks an amount within the displayed range.';

  @override
  String averageForPerMonth(String arg0, String arg1) {
    return 'Average for $arg0 · $arg1 per month';
  }

  @override
  String get chooseOneOfThreeOccupations => 'Choose one of three occupations';

  @override
  String get illustrativeGameRolesIncomeFollowsYourHousehold =>
      'Salary is based on your occupation. Your household class sets your starting household scenario.';

  @override
  String get startHousehold => 'Start household';

  @override
  String get retailFBStaff => 'Retail & F&B staff';

  @override
  String get retailFBManager => 'Retail & F&B manager';

  @override
  String get salesDirector => 'Sales director';

  @override
  String get warehouseDeliveryWorker => 'Warehouse & delivery worker';

  @override
  String get technicalLogisticsSpecialist => 'Technical & logistics specialist';

  @override
  String get seniorTechnologySpecialist => 'Senior technology specialist';

  @override
  String get customerServiceAdminAssistant =>
      'Customer service & admin assistant';

  @override
  String get businessFinanceExecutive => 'Business & finance executive';

  @override
  String get studentParentalAllowance => 'Student (parental allowance)';

  @override
  String get allowanceMode => 'Allowance mode';

  @override
  String career(String arg0) {
    return '$arg0 career';
  }

  @override
  String get home => 'Home';

  @override
  String get spending => 'Spending';

  @override
  String get shop => 'Shop';

  @override
  String get quests => 'Quests';

  @override
  String get assets => 'Assets';

  @override
  String get resetProgress => 'Reset progress';

  @override
  String get resetProgress2 => 'Reset progress?';

  @override
  String get returnToHouseholdSetupAndStartAgain =>
      'Return to household setup and start again. Your current household progress will be lost.';

  @override
  String get returnToHouseholdSetupStartingANew =>
      'Return to household setup. Starting a new household will replace your saved game. Your account and past spending history will be kept.';

  @override
  String get cancel => 'Cancel';

  @override
  String get colorTheme => 'Color theme';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get yellow => 'Yellow';

  @override
  String get blue => 'Blue';

  @override
  String get green => 'Green';

  @override
  String get pink => 'Pink';

  @override
  String get purple => 'Purple';

  @override
  String get orange => 'Orange';

  @override
  String get red => 'Red';

  @override
  String get black => 'Black';

  @override
  String message(String arg0, String arg1) {
    return '$arg0 · $arg1%';
  }

  @override
  String get spendingHistory => 'Spending history';

  @override
  String get account => 'Account';

  @override
  String get exitGuestGame => 'Exit guest game';

  @override
  String get howToPlay => 'How to play';

  @override
  String month(String arg0, String arg1) {
    return 'Month $arg0 · $arg1';
  }

  @override
  String month2(String arg0) {
    return 'Month $arg0';
  }

  @override
  String allowanceMonth(String arg0) {
    return 'Allowance month $arg0';
  }

  @override
  String get yourHouseholdCommandCentre => 'Your household command centre';

  @override
  String get bANKBALANCE => 'BANK BALANCE';

  @override
  String get allowance => 'Allowance';

  @override
  String get income => 'Income';

  @override
  String month3(String arg0, String arg1) {
    return '$arg0 $arg1 / month';
  }

  @override
  String get healthScore => 'Health score';

  @override
  String get householdClass => 'Household class';

  @override
  String get spentThisMonth => 'Spent this month';

  @override
  String level(String arg0, String arg1) {
    return 'Level $arg0 · $arg1';
  }

  @override
  String get threeConsecutiveScores80CanPromoteYour =>
      'Three consecutive scores ≥80 can promote your class; three below 35 can demote it.';

  @override
  String get viewSpendingHistory => 'View spending history';

  @override
  String get endMonthCalculateResults => 'End month & calculate results';

  @override
  String get guestSessionProgressResetsWhenYouReload =>
      'Guest session · progress resets when you reload';

  @override
  String get cloudSavesAreNotConfigured => 'Cloud saves are not configured';

  @override
  String get savingProgress => 'Saving progress…';

  @override
  String get cloudSaveConnected => 'Cloud save connected';

  @override
  String get cloudSaveUnavailableLogInOrRetry =>
      'Cloud save unavailable · log in or retry';

  @override
  String get cloudSaveFailedRetryBeforeReloading =>
      'Cloud save failed · retry before reloading';

  @override
  String get retryCloudSave => 'Retry cloud save';

  @override
  String get cloudSaveIsUnavailableRetryLoadingYour =>
      'Cloud save is unavailable. Retry loading your account first.';

  @override
  String get logInAgainToSaveYourProgress =>
      'Log in again to save your progress.';

  @override
  String get accountChangedBeforeSaving => 'Account changed before saving.';

  @override
  String get couldNotLoadSavedSpendingHistory =>
      'Could not load saved spending history.';

  @override
  String get yourMonthlyResultIsAvailableInThis =>
      'Your monthly result is available in this session, but spending history could not sync to the cloud.';

  @override
  String get releaseSpending => 'Spending and receipts';

  @override
  String get releaseSpendingBody =>
      'Check your projected net, filter purchases and review refunds. Tap the pencil on your Home portrait to change your avatar.';

  @override
  String spendShare(String percent) {
    return '$percent% of income spent';
  }

  @override
  String get spendNoIncome => 'No income this month';

  @override
  String get purchaseSubtotal => 'Purchases shown';

  @override
  String get purchaseOutside => 'Other spending this month';

  @override
  String get purchaseCategories => 'All categories';

  @override
  String get purchaseNewest => 'Newest first';

  @override
  String get purchaseHighest => 'Highest total';

  @override
  String get purchaseLowest => 'Lowest total';

  @override
  String get purchaseRefund => 'Refund';

  @override
  String get purchaseUnit => 'Price paid per item';

  @override
  String get purchaseDeposit => 'Deposit paid';

  @override
  String get purchaseRent => 'Rent paid';

  @override
  String get purchaseFull => 'Paid in full';

  @override
  String get purchaseDetails => 'Payment details';

  @override
  String get monthlySpending => 'Monthly spending';

  @override
  String get coverYourMonthlyEssentialsToBuildYour =>
      'Cover your monthly essentials to build your health score. Purchases appear here automatically.';

  @override
  String get spentSoFar => 'Spent so far';

  @override
  String get monthlyIncomeLessSpendingSoFar =>
      'Monthly income less spending so far';

  @override
  String get spendingByCategory => 'Spending by category';

  @override
  String get noSpendingYetMakeAPurchaseTo =>
      'No spending yet. Make a purchase to see your category breakdown.';

  @override
  String get currentMonthSPurchasesMonthEndCosts =>
      'Current month’s purchases. Month-end costs are shown in history.';

  @override
  String spendingPieChartTotalSeeCategoryAmounts(String arg0) {
    return 'Spending pie chart. Total $arg0. See category amounts and percentages below.';
  }

  @override
  String get viewInflationByCategory => 'View inflation by category';

  @override
  String get loans => 'Loans';

  @override
  String dueAtMonthEnd(String arg0) {
    return '$arg0 due at month end';
  }

  @override
  String incomeAfterPurchasesAndLoanRepayments(String arg0) {
    return 'Income after purchases and loan repayments · $arg0';
  }

  @override
  String get loansAreUnavailableToPlayersUnder18 =>
      'Loans are unavailable to players under 18.';

  @override
  String get viewLoans => 'View loans';

  @override
  String get essentialTargetsAreMonthlyGameGoalsExtra =>
      'Essential targets are monthly game goals. Extra spending above a target earns no extra coverage. Month-end costs appear in spending history.';

  @override
  String get noMinimumRM000TargetCovered =>
      'No minimum · RM 0.00 target\nCovered by parents or guardians';

  @override
  String essentialCoveredTarget(String arg0) {
    return 'Essential covered · $arg0 target';
  }

  @override
  String essentialStillNeeded(String arg0) {
    return 'Essential · $arg0 still needed';
  }

  @override
  String get thisMonthSPurchases => 'This month’s purchases';

  @override
  String get techAccessories => 'Tech Accessories';

  @override
  String get fashionApparel => 'Fashion & Apparel';

  @override
  String get beautySkincare => 'Beauty & Skincare';

  @override
  String get foodSnacks => 'Food & Snacks';

  @override
  String get subscriptionServices => 'Subscription Services';

  @override
  String get foodDelivery => 'Food Delivery';

  @override
  String get entertainmentExperiences => 'Entertainment & Experiences';

  @override
  String get services => 'Services';

  @override
  String get homes => 'Homes';

  @override
  String get cars => 'Cars';

  @override
  String get groceries => 'Groceries';

  @override
  String get transport => 'Transport';

  @override
  String get healthcare => 'Healthcare';

  @override
  String get utilities => 'Utilities';

  @override
  String get assetPayments => 'Asset payments';

  @override
  String get loanRepayments => 'Loan repayments';

  @override
  String get lifeEvent => 'Life event';

  @override
  String utilityReceiptMonth(String arg0) {
    return 'Utility receipt · Month $arg0';
  }

  @override
  String uTIL(String arg0, String arg1) {
    return 'UTIL-$arg0 · $arg1';
  }

  @override
  String get pAID => 'PAID';

  @override
  String get pAYMENTREQUIRED => 'PAYMENT REQUIRED';

  @override
  String get noHomeOwnedOrRentedNoUtility =>
      'No home owned or rented. No utility fees apply.';

  @override
  String monthlyUtilitiesForFeesUpdateWhenYou(String arg0) {
    return 'Monthly utilities for $arg0. Fees update when you move home; payments already made this month remain credited.';
  }

  @override
  String dOSMCPIBasePricesSep2026(String arg0) {
    return 'DOSM CPI: $arg0 · Base prices: Sep 2026';
  }

  @override
  String get electricity => 'Electricity';

  @override
  String get water => 'Water';

  @override
  String get cookingGas2 => 'Cooking gas';

  @override
  String get total => 'Total';

  @override
  String get paymentsCredited => 'Payments credited';

  @override
  String get outstanding => 'Outstanding';

  @override
  String get utilitiesSettledForThisMonth =>
      'Utilities settled for this month.';

  @override
  String get settleThisReceiptBeforeEndingTheMonth =>
      'Settle this receipt before ending the month. Utility purchases count towards this bill.';

  @override
  String get insufficientFundsPayingWillMakeYourBank =>
      'Insufficient funds: paying will make your bank balance negative.';

  @override
  String get utilityReceiptPaid => 'Utility receipt paid.';

  @override
  String get paid => 'Paid';

  @override
  String pay(String arg0) {
    return 'Pay $arg0';
  }

  @override
  String get payYourUtilityReceiptBeforeEndingThe =>
      'Pay your utility receipt before ending the month.';

  @override
  String get payYourUtilityReceiptOnHomeBefore =>
      'Pay your utility receipt on Home before ending the month.';

  @override
  String get utilitiesApplyOnlyWhenYouOwnOr =>
      'Utilities apply only when you own or rent a home.';

  @override
  String get goodsServices => 'Goods & services';

  @override
  String get browseEverydayGoodsServicesAndHouseholdAssets =>
      'Browse everyday goods, services and household assets.';

  @override
  String get browseSchoolEssentialsSnacksHobbiesAndEveryday =>
      'Browse school essentials, snacks, hobbies and everyday purchases.';

  @override
  String get all => 'All';

  @override
  String mo(String arg0) {
    return '$arg0/mo';
  }

  @override
  String get previousShopPage => 'Previous shop page';

  @override
  String get nextShopPage => 'Next shop page';

  @override
  String pageOf(String arg0, String arg1) {
    return 'Page $arg0 of $arg1';
  }

  @override
  String addedSuccessfully(String arg0) {
    return '$arg0 added successfully.';
  }

  @override
  String payInFull(String arg0) {
    return 'Pay in full · $arg0';
  }

  @override
  String message10DepositMo(String arg0, String arg1) {
    return '10% deposit · $arg0 + $arg1/mo';
  }

  @override
  String rentMo(String arg0) {
    return 'Rent · $arg0/mo';
  }

  @override
  String buy(String arg0) {
    return 'Buy · $arg0';
  }

  @override
  String get notEnoughBankBalanceForThisPayment =>
      'Not enough bank balance for this payment.';

  @override
  String get notEnoughBankBalance => 'Not enough bank balance.';

  @override
  String get paymentPlanUnavailable => 'Payment plan unavailable.';

  @override
  String get homesAndCarsAreAvailableFromAge =>
      'Homes and cars are available from age 18.';

  @override
  String get instalmentFinancingIsAvailableFromAge18 =>
      'Instalment financing is available from age 18.';

  @override
  String get yourAssets => 'Your assets';

  @override
  String get tapAHomeOrCarToManage =>
      'Tap a home or car to manage its financing or sell it.';

  @override
  String get noHomesOrCarsYet => 'No homes or cars yet';

  @override
  String get visitTheShopToRentOrBuy =>
      'Visit the shop to rent or buy your first asset.';

  @override
  String monthTenancy(String arg0) {
    return '$arg0/month tenancy';
  }

  @override
  String remaining(String arg0) {
    return '$arg0 remaining';
  }

  @override
  String get fullyPaid => 'Fully paid';

  @override
  String currentMonthlyRent(String arg0) {
    return 'Current monthly rent: $arg0';
  }

  @override
  String estimatedResaleValue(String arg0) {
    return 'Estimated resale value: $arg0';
  }

  @override
  String isNowPaidInFull(String arg0) {
    return '$arg0 is now paid in full.';
  }

  @override
  String get payRemainingBalanceInFull => 'Pay remaining balance in full';

  @override
  String get tenancyEnded => 'Tenancy ended.';

  @override
  String soldOutstandingFinanceWasSettled(String arg0) {
    return '$arg0 sold; outstanding finance was settled.';
  }

  @override
  String get endTenancy => 'End tenancy';

  @override
  String get sellAsset => 'Sell asset';

  @override
  String get thisAssetIsAlreadyFullyPaid => 'This asset is already fully paid.';

  @override
  String get inflationByCategory => 'Inflation by category';

  @override
  String get categoryInflationRates => 'Category inflation rates';

  @override
  String get malaysiaDOSMConsumerPriceIndexCPI =>
      'Malaysia · DOSM Consumer Price Index (CPI)';

  @override
  String get cPIDataIsUnavailablePleaseTryAgain =>
      'CPI data is unavailable. Please try again after restarting the app.';

  @override
  String cpiDataMonth(String arg0) {
    return 'Data month · $arg0';
  }

  @override
  String get yearEarlierComparisonUnavailable =>
      'Year-earlier comparison unavailable';

  @override
  String cpiIndexPoints(String arg0) {
    return 'CPI · $arg0 points';
  }

  @override
  String cpiYearOnYearChange(String arg0) {
    return 'Change vs same month last year · $arg0';
  }

  @override
  String get cpiReadingGuide =>
      'CPI stands for Consumer Price Index. It tracks the price of a basket of goods and services. DOSM uses 2010 as the base year (2010 = 100). A CPI of 161.5 points means the basket costs 61.5% more than in 2010.\n\nYear-on-year change compares prices with the same month last year. At +1.7%, a basket that cost RM100 then would cost about RM101.70 now. A negative percentage means prices fell over that year.';

  @override
  String get nA => 'N/A';

  @override
  String get sourceDOSMMonthlyCPIDataLoadedBy =>
      'Source: DOSM monthly CPI data loaded by the app, with bundled offline fallback. Coverage shows the 11 divisions used by game pricing. Game prices use CPI changes from September 2026; annual inflation is not applied again each game month.';

  @override
  String get foodBeverages => 'Food & beverages';

  @override
  String get clothingFootwear => 'Clothing & footwear';

  @override
  String get housingUtilities => 'Housing & utilities';

  @override
  String get furnishingsHouseholdMaintenance =>
      'Furnishings & household maintenance';

  @override
  String get health => 'Health';

  @override
  String get informationCommunication => 'Information & communication';

  @override
  String get recreationSportCulture => 'Recreation, sport & culture';

  @override
  String get education => 'Education';

  @override
  String get restaurantsAccommodation => 'Restaurants & accommodation';

  @override
  String get personalCareMiscellaneousServices =>
      'Personal care & miscellaneous services';

  @override
  String get noCompletedMonthsYetEndAMonth =>
      'No completed months yet. End a month to see your spending here.';

  @override
  String spentScore100(String arg0, String arg1) {
    return 'Spent $arg0 · Budget Score $arg1/100';
  }

  @override
  String get netForTheMonth => 'Net for the month';

  @override
  String get thisOlderRecordHasCategorySpendingOnly =>
      'This older record has category spending only; event and asset costs were not saved separately.';

  @override
  String get expenditures => 'Expenditures';

  @override
  String event(String arg0) {
    return 'Event: $arg0';
  }

  @override
  String quests2(String arg0) {
    return '$arg0 quests';
  }

  @override
  String get youth => 'Youth';

  @override
  String get progressUpdatesAutomaticallyFromYourPurchasesAnd =>
      'Progress updates automatically from your purchases and month-end result.';

  @override
  String get aUTO => 'AUTO';

  @override
  String get completedAutomatically => 'Completed automatically';

  @override
  String waitingForMatchingAction(String arg0, String arg1) {
    return '$arg0 / $arg1 · waiting for matching action';
  }

  @override
  String get planYourAllowance => 'Plan your allowance';

  @override
  String get allowanceKeeper => 'Allowance keeper';

  @override
  String get smartShopper => 'Smart shopper';

  @override
  String get chooseEssentials => 'Choose essentials';

  @override
  String get planTheJourney => 'Plan the journey';

  @override
  String get everyRinggitHasAJob => 'Every ringgit has a job';

  @override
  String get compareBeforeBuying => 'Compare before buying';

  @override
  String get stockTheDapur => 'Stock the dapur';

  @override
  String get safetyBuffer => 'Safety buffer';

  @override
  String get utilityEssentials => 'Utility essentials';

  @override
  String get moveAffordably => 'Move affordably';

  @override
  String get futureFund => 'Future fund';

  @override
  String get emergencyBuilder => 'Emergency builder';

  @override
  String get healthReady => 'Health ready';

  @override
  String get wealthDiscipline => 'Wealth discipline';

  @override
  String get clearTheTitle => 'Clear the title';

  @override
  String get communityFund => 'Community fund';

  @override
  String get shopInThreeCategoriesAndFinishWithin =>
      'Shop in three categories and finish within your allowance.';

  @override
  String get coverEssentialsAndEndTheMonthWith =>
      'Cover essentials and end the month with at least 20% of your allowance unspent.';

  @override
  String get openAndCompare2CatalogItems => 'Open and compare 2 catalog items.';

  @override
  String get buyOneGroceryItemFromTheShop =>
      'Buy one grocery item from the shop.';

  @override
  String get buyOneTransportItemOrService =>
      'Buy one transport item or service.';

  @override
  String get shopInThreeCategoriesAndFinishWithin2 =>
      'Shop in three categories and finish within your income.';

  @override
  String get openAndCompare3GoodsOrServices =>
      'Open and compare 3 goods or services.';

  @override
  String get coverEssentialsAndFinishTheMonthSaving =>
      'Cover essentials and finish the month saving at least 5%.';

  @override
  String get coverYourMonthlyUtilityTargetAndFinish =>
      'Cover your monthly utility target and finish within your income.';

  @override
  String get coverEssentialsAndFinishTheMonthSaving2 =>
      'Cover essentials and finish the month saving at least 15%.';

  @override
  String get coverEssentialsShopInThreeCategoriesAnd =>
      'Cover essentials, shop in three categories and save at least 15% of your income.';

  @override
  String get buyOneHealthcareGoodOrService =>
      'Buy one healthcare good or service.';

  @override
  String get coverEssentialsAndFinishTheMonthSaving3 =>
      'Cover essentials and finish the month saving at least 25%.';

  @override
  String get payTheRemainingBalanceOfAHome =>
      'Pay the remaining balance of a home or car in full.';

  @override
  String get buyTheCommunityContributionService =>
      'Buy the Community Contribution service.';

  @override
  String get monthComplete => 'Month complete!';

  @override
  String get aDifficultMonth => 'A difficult month';

  @override
  String get questsFulfilled => 'Quests fulfilled';

  @override
  String get xPGained => 'XP gained';

  @override
  String monthlyEssentialTargetsStillToCover(String arg0) {
    return 'Monthly essential targets still to cover: $arg0.';
  }

  @override
  String message2(String arg0, String arg1, String arg2) {
    return '$arg0: $arg1 ($arg2)';
  }

  @override
  String promotedToAfter3StrongMonths(String arg0) {
    return 'Promoted to $arg0 after 3 strong months.';
  }

  @override
  String movedToRebuildYourSafetyBuffer(String arg0) {
    return 'Moved to $arg0. Rebuild your safety buffer.';
  }

  @override
  String careerUpdated(String arg0, String arg1) {
    return '$arg0 Career updated: $arg1.';
  }

  @override
  String get releaseBankruptcy => 'Bankruptcy ends the run';

  @override
  String get releaseBankruptcyBody =>
      'Switching households or reloading now brings you back to your final results.';

  @override
  String get releaseRestart => 'A fresh start for one household';

  @override
  String get releaseRestartBody =>
      'Review the final month, then confirm a restart. Your other household stays unchanged.';

  @override
  String get bankruptNoIncome =>
      'No income came in this month. Next time, keep savings for bills while you look for work.';

  @override
  String get bankruptTip =>
      'This month’s shortfall used up your savings. Next time, set aside money for essentials and unexpected bills first.';

  @override
  String get bankruptConfirm =>
      'This clears progress for this household only, even if you leave setup. Your spending history and other household will stay saved.';

  @override
  String get bankruptGuest =>
      'This clears your guest household and its spending history.';

  @override
  String get bankruptError =>
      'Couldn’t confirm the reset. Check your connection and try again.';

  @override
  String bankruptSlot(String slot) {
    return 'Household $slot';
  }

  @override
  String get gameOverBankrupt => 'Game over: bankrupt';

  @override
  String get yourBankBalanceFellBelowRM0 =>
      'Your bank balance fell below RM 0. On your next run, prioritize essentials, track spending against income, and leave room for instalments and emergencies.';

  @override
  String get startAgain => 'Start again';

  @override
  String get schoolProject => 'School project';

  @override
  String get materialsAreDueThisWeek => 'Materials are due this week.';

  @override
  String get birthdayGift => 'Birthday gift';

  @override
  String get aFriendInvitedYouToAParty => 'A friend invited you to a party.';

  @override
  String get crackedScreen => 'Cracked screen';

  @override
  String get aBasicPhoneRepairIsNeeded => 'A basic phone repair is needed.';

  @override
  String get quietMonth => 'Quiet month';

  @override
  String get noSurpriseSpendingThisMonth => 'No surprise spending this month.';

  @override
  String get clinicVisit2 => 'Clinic visit';

  @override
  String get anUnexpectedHouseholdMedicalBill =>
      'An unexpected household medical bill.';

  @override
  String get carBreakdown => 'Car breakdown';

  @override
  String get aWornComponentNeedsReplacement =>
      'A worn component needs replacement.';

  @override
  String get festiveSeason => 'Festive season';

  @override
  String get celebrationsIncreaseHouseholdSpending =>
      'Celebrations increase household spending.';

  @override
  String get applianceRepair => 'Appliance repair';

  @override
  String get theRefrigeratorNeedsAttention =>
      'The refrigerator needs attention.';

  @override
  String get familySupport => 'Family support';

  @override
  String get aRelativeNeedsTemporaryHelp => 'A relative needs temporary help.';

  @override
  String get noMajorSurpriseExpenseArrived =>
      'No major surprise expense arrived.';

  @override
  String get personalLoans => 'Personal loans';

  @override
  String get startOrLoadAHouseholdToView =>
      'Start or load a household to view loans.';

  @override
  String get monthlyLoanRepayments => 'Monthly loan repayments';

  @override
  String dueAtTheEndOfMonth(String arg0, String arg1) {
    return '$arg0 due at the end of month $arg1.';
  }

  @override
  String get loanProceedsIncreaseYourBankBalanceRepayments =>
      'Loan proceeds increase your bank balance. Repayments reduce your monthly net and are recorded in spending history.';

  @override
  String get yourLoans => 'Your loans';

  @override
  String remainingRepayments(String arg0) {
    return 'Remaining repayments · $arg0';
  }

  @override
  String get fullyRepaid => 'Fully repaid';

  @override
  String monthlyInstalment(String arg0) {
    return 'Monthly instalment · $arg0';
  }

  @override
  String originalAmount(String arg0) {
    return 'Original amount · $arg0';
  }

  @override
  String flatInterestProfitRatePA(String arg0) {
    return 'Flat interest / profit rate · $arg0% p.a.';
  }

  @override
  String ofPaymentsRemaining(String arg0, String arg1) {
    return '$arg0 of $arg1 payments remaining';
  }

  @override
  String firstPaymentDueAtTheEndOf(String arg0) {
    return 'First payment due at the end of month $arg0.';
  }

  @override
  String get loanOptions => 'Loan options';

  @override
  String get compareCostsBeforeBorrowing => 'Compare costs before borrowing.';

  @override
  String get loansUnlockAtAge18 => 'Loans unlock at age 18';

  @override
  String get under18PlayersCannotTakePersonalLoans =>
      'Under-18 players cannot take personal loans or finance shop purchases.';

  @override
  String get gameEligibilityUsesYourHouseholdSCurrent =>
      'Game eligibility uses your household’s current monthly income. One active personal loan is available at a time.';

  @override
  String minimumMonthlyIncome(String arg0) {
    return 'Minimum monthly income · $arg0';
  }

  @override
  String fromPAFlat(String arg0) {
    return 'From $arg0% p.a. flat';
  }

  @override
  String amount(String arg0, String arg1) {
    return 'Amount · $arg0–$arg1';
  }

  @override
  String term2Years(String arg0) {
    return 'Term · 2–$arg0 years';
  }

  @override
  String get yourCurrentIncomeIsBelowThisLoan =>
      'Your current income is below this loan’s minimum.';

  @override
  String get repayYourCurrentPersonalLoanToBorrow =>
      'Repay your current personal loan to borrow again.';

  @override
  String get reviewLoan => 'Review loan';

  @override
  String get bankNamesAreFictionalQuotesUseSimulated =>
      'Bank names are fictional. Quotes use simulated flat rates and exclude fees, insurance and rebates. Rates and eligibility are game assumptions. Real lenders have their own eligibility criteria and approval checks.';

  @override
  String get loanAmountRM => 'Loan amount (RM)';

  @override
  String enter(String arg0, String arg1) {
    return 'Enter $arg0–$arg1';
  }

  @override
  String get repaymentTerm => 'Repayment term';

  @override
  String years(String arg0) {
    return '$arg0 years';
  }

  @override
  String amountReceived(String arg0) {
    return 'Amount received · $arg0';
  }

  @override
  String flatRatePA(String arg0) {
    return 'Flat rate · $arg0% p.a.';
  }

  @override
  String totalInterestProfit(String arg0) {
    return 'Total interest / profit · $arg0';
  }

  @override
  String totalRepayment(String arg0) {
    return 'Total repayment · $arg0';
  }

  @override
  String firstRepaymentEndOfMonth(String arg0) {
    return 'First repayment · end of month $arg0';
  }

  @override
  String get repaymentsAreDeductedAutomaticallyAtMonthEnd =>
      'Repayments are deducted automatically at month end. The final instalment is adjusted for rounding.';

  @override
  String get savingLoan => 'Saving loan…';

  @override
  String get takeThisLoan => 'Take this loan';

  @override
  String get loanAddedToYourBankBalanceRepayments =>
      'Loan added to your bank balance. Repayments start next game month.';

  @override
  String get loansAreAvailableFromAge18 => 'Loans are available from age 18.';

  @override
  String get repayYourCurrentPersonalLoanBeforeTaking =>
      'Repay your current personal loan before taking another.';

  @override
  String get chooseAnAvailableLoan => 'Choose an available loan.';

  @override
  String get yourMonthlyIncomeDoesNotMeetThis =>
      'Your monthly income does not meet this loan’s requirement.';

  @override
  String get chooseAValidRepaymentTerm => 'Choose a valid repayment term.';

  @override
  String get enterAnAmountWithinThisLoanS =>
      'Enter an amount within this loan’s limits.';

  @override
  String get yourLoanIsBeingSaved => 'Your loan is being saved.';

  @override
  String get yourLoanIsActiveInThisSession =>
      'Your loan is active in this session, but cloud sync failed. Retry saving your progress.';

  @override
  String get meibankPersonalLoanFinancingI =>
      'Meibank Personal Loan / Financing-i';

  @override
  String get cemerlangBankPersonalLoan => 'Cemerlang Bank Personal Loan';

  @override
  String get harmoniBankPersonalLoanFinancingI =>
      'Harmoni Bank Personal Loan / Financing-i';

  @override
  String get howRinggitSavvyWorks => 'How RinggitSavvy works';

  @override
  String get buildFinancialResilience => 'Build financial resilience';

  @override
  String get aMonthByMonthMalaysianHouseholdSimulation =>
      'A month-by-month Malaysian household simulation.';

  @override
  String get message1PlanYourMonth => '1. Plan your month';

  @override
  String get yourSalaryOrAllowanceIsRandomizedOpen =>
      'Your salary or allowance is randomized. Open Spending to see shop purchases grouped by category.';

  @override
  String get message2MakeChoices => '2. Make choices';

  @override
  String get buyGoodsAndServicesHomesAndCars =>
      'Buy goods and services. Homes and cars can be paid in full or financed; a rental home is also available inside Homes.';

  @override
  String get borrowAndRepay => 'Borrow and repay';

  @override
  String get openSpendingViewLoansToCompareMeibank =>
      'Open Shop → Bank Seri Makmur → Personal loans to compare Meibank, Cemerlang Bank and Harmoni Bank simulations. Game borrowing starts at 18 and depends on monthly income. One personal loan can be active at a time. The amount received increases bank balance; instalments begin next game month and appear in spending history. Under-18 players cannot borrow or finance shop purchases.';

  @override
  String get message3CompleteQuests => '3. Complete quests';

  @override
  String get questHelpByAge =>
      'Under-18 players get allowance and price-check quests. Adults get a rotating set of household quests based on their B40, M40 or T20 tier.';

  @override
  String get message4EndTheMonth => '4. End the month';

  @override
  String get incomeAnyRentAndInstalmentsDueAnd =>
      'Income, any rent and instalments due, and one random life event are applied. Positive months play a happy sound; difficult months play a sad sound.';

  @override
  String get message5ReadYourScore => '5. Read your score';

  @override
  String get coverGroceriesHealthcareAndAnyHomeUtility =>
      'Cover groceries, healthcare and any home utility fees each month. Utilities apply only when you own or rent a home, and depend on your current residence. The RM450 rental room starts at RM45 electricity, RM10 water and RM5 cooking gas per month, before inflation adjustments. Spending shows each essential target and your progress. Essential coverage drives your 0–100 Budget Score; staying within income, saving and quests add bonuses. Skipping all essentials gives a score of 0. Under-18 players have RM0 grocery and healthcare targets because parents or guardians cover these needs, and no utility target. Your result determines XP.';

  @override
  String get message6GrowCarefully => '6. Grow carefully';

  @override
  String get every500XPUpgradesYourHouseholdAvatar =>
      'Every 500 XP raises your level. Your starting household group stays the same. Promotion reviews take 12, 18, 24 and 36 months as you move up the career ladder.';

  @override
  String get avoidBankruptcy => 'Avoid bankruptcy';

  @override
  String get ifBankBalanceFallsBelowRM0 =>
      'If bank balance falls below RM 0, the run ends. Prioritize essentials, keep an emergency buffer and check monthly instalments before buying.';

  @override
  String get incomeUsesDOSM2022ClassRangesAs =>
      'Starting adult savings use DOSM 2022 household income ranges when survey data is unavailable. T20 uses a RM30,000 game cap.';

  @override
  String incomeIsSampledFromDOSMGrossMonthly(String arg0) {
    return 'Starting adult savings use a sample from DOSM $arg0 gross monthly household income.';
  }

  @override
  String b40SamplesPercentiles140M4041(String arg0) {
    return '$arg0 B40 samples percentiles 1–40, M40 41–80 and T20 81–100 when DOSM data is available. The simulation is educational and not financial advice.';
  }

  @override
  String get continueButton => 'Continue';

  @override
  String get setupTierHint => 'Pick your starting point. Build your future.';

  @override
  String get chooseOccupationHint => 'Choose a career to begin your journey.';

  @override
  String get chooseOccupationToContinue => 'Choose an occupation to continue';

  @override
  String get averageMonthlyIncome => 'Average monthly household income';

  @override
  String get monthlyAllowance => 'Monthly allowance';

  @override
  String get nextCareer => 'Next career';

  @override
  String get topTierCareer => 'Keep building your financial resilience.';

  @override
  String get careerJobRanks => 'Career · job ranks';

  @override
  String get careerPopupHint =>
      'Choose a role and build your career, one month at a time.';

  @override
  String get chooseThisOccupation => 'Choose this occupation';

  @override
  String get juniorRank => 'Junior';

  @override
  String get seniorRank => 'Senior';

  @override
  String get currentCareer => 'Current career';

  @override
  String jobsDone(String count) {
    return '$count completed jobs';
  }

  @override
  String careerEarnings(String amount) {
    return 'Earned $amount';
  }

  @override
  String jobsToSenior(String count) {
    return '$count more to Senior';
  }

  @override
  String get seniorRankReached => 'Senior rank reached';

  @override
  String get jobsProgressExplanation =>
      'Each completed working month adds to career history. Earnings track income credited at month-end. Senior status unlocks after 25 working months. Promotion reviews take 12, 18, 24 and 36 months as you move up the career ladder.';

  @override
  String get closeCareerPopup => 'Close';

  @override
  String get viewCareerProgress => 'View career progress';

  @override
  String get questYouthShoppingCap =>
      'Keep shop spending at or below 70% of your monthly allowance.';

  @override
  String get questYouthAllowanceSaved =>
      'Finish the month with at least 20% of your allowance left after shopping and surprise expenses.';

  @override
  String get questYouthCheckPrices =>
      'Open 2 different items outside the +40 XP price challenge.';

  @override
  String get questAdultCheckPrices =>
      'Open 3 different items outside the +40 XP price challenge.';

  @override
  String get questAdultBudget =>
      'Cover your monthly essentials and finish within your income.';

  @override
  String get questGroceryTarget => 'Meet your monthly grocery spending target.';

  @override
  String get questHealthcareTarget =>
      'Meet your monthly healthcare spending target.';

  @override
  String get questProgressSubtitle =>
      'Progress updates as you browse, shop, and finish a month.';

  @override
  String get questCheckedAtMonthEnd => 'Checked at month-end';

  @override
  String get monthlyPurchasesTitle => 'This month\'s purchases';

  @override
  String get emptyPurchaseList => 'No itemized purchases this month.';

  @override
  String get purchaseQuantityLabel => 'Quantity';

  @override
  String get increasePurchaseQuantity => 'Increase quantity';

  @override
  String get decreasePurchaseQuantity => 'Decrease quantity';

  @override
  String get removePurchaseQuantity => 'Quantity to remove';

  @override
  String get confirmPurchaseRemoval => 'Remove and refund';

  @override
  String get assetPurchaseDetails => 'Manage in Assets';

  @override
  String get invalidPurchaseQuantity => 'Invalid purchase quantity.';

  @override
  String get purchaseUpdateFailed => 'This purchase could not be updated.';

  @override
  String purchaseLineDetails(String arg0, String arg1, String arg2) {
    return '$arg0 × $arg1 · Total $arg2';
  }

  @override
  String purchaseRefundAmount(String arg0) {
    return 'Refund $arg0 to your game balance.';
  }

  @override
  String get eduAnnualTuitionCoveredByFamily =>
      'Annual tuition covered by family';

  @override
  String get eduAnnualTuitionEstimate => 'Annual tuition estimate';

  @override
  String get eduApplyForAScholarship => 'Apply for a scholarship';

  @override
  String get eduApplyForSimulatedPTPTN => 'Apply for simulated PTPTN';

  @override
  String get eduApproved => 'Approved';

  @override
  String get eduChooseAnOccupation => 'Choose an occupation';

  @override
  String get eduChooseYourNextStepFirst => 'Choose your next step first.';

  @override
  String get eduCollegeDiploma => 'College diploma';

  @override
  String get eduDeclined => 'Declined';

  @override
  String get eduEducationProfile => 'Education profile';

  @override
  String get eduEnrolAndSeeFundingDecisions =>
      'Enrol and see funding decisions';

  @override
  String get eduFindAJob => 'Find a job';

  @override
  String get eduGameFundingDecisionsAreDrawnOnceAtEnrolment =>
      'Game funding decisions are drawn once at enrolment. Fees and approval odds are simulation settings.';

  @override
  String get eduGraduation => 'Graduation';

  @override
  String get eduKindergarten => 'Kindergarten';

  @override
  String get eduMonthlyPTPTNDraw => 'Monthly PTPTN draw';

  @override
  String get eduMonthlyFamilyPayment => 'Monthly family payment';

  @override
  String get eduMonthlyScholarship => 'Monthly scholarship';

  @override
  String get eduMonthlyTuitionBeforeFunding => 'Monthly tuition before funding';

  @override
  String get eduMonthlyTuitionYouPay => 'Monthly tuition you pay';

  @override
  String get eduPTPTNBalance => 'PTPTN balance';

  @override
  String get eduPTPTNRepayment => 'PTPTN repayment';

  @override
  String get eduPlayerProfile => 'Player profile';

  @override
  String get eduPrimarySchool => 'Primary school';

  @override
  String get eduPrivateInstitution => 'Private institution';

  @override
  String get eduPrivateSchool => 'Private school';

  @override
  String get eduProgrammeLengthInMonths => 'Programme length in months';

  @override
  String get eduPublicInstitution => 'Public institution';

  @override
  String get eduRequestFamilySupport => 'Request family support';

  @override
  String get eduScholarship => 'Scholarship';

  @override
  String get eduSecondarySchool => 'Secondary school';

  @override
  String get eduStudentLivingAllowanceIsRM900PerMonthTuition =>
      'Student living allowance is RM900 per month. Tuition is settled monthly.';

  @override
  String get eduStudyMonthsCompleted => 'Study months completed';

  @override
  String get eduTuition => 'Tuition';

  @override
  String get eduUniversityDegree => 'University degree';

  @override
  String get eduYourNextStepAt18 => 'Your next step at 18';

  @override
  String get eduYourProgrammeIsCompleteChooseAnOccupationTo =>
      'Your programme is complete. Choose an occupation to start earning.';

  @override
  String get edu60ChanceCoversTuitionLeftAfterAScholarship =>
      '60% chance. Covers tuition left after a scholarship.';

  @override
  String get edu40ChanceCoversHalfOfTuitionThroughoutThe =>
      '40% chance. Covers half of tuition throughout the programme.';

  @override
  String get edu75ChanceBorrowsOnlyUncoveredTuitionUpTo =>
      '75% chance. Borrows only uncovered tuition up to the programme limit. Repay up to RM150 monthly once working, interest-free in this game.';

  @override
  String get eduMonthsUntilBirthday => 'months until birthday';

  @override
  String get adultEmployerReimbursement => 'Employer reimbursement';

  @override
  String get adultEmployerReimbursementDueThisMonth =>
      'Employer reimbursement due this month';

  @override
  String get adultEmployerReimbursementNextMonth =>
      'Employer reimbursement next month';

  @override
  String get adultEmployerSponsorship => 'Employer sponsorship';

  @override
  String get adultEmployerSupportHasA60ApprovalChanceAnd =>
      'Employer support has a 60% approval chance and covers half the fee. Sponsorship pays immediately. Reimbursement returns your advance the following month.';

  @override
  String get adultKWSPEducationSavings => 'KWSP education savings';

  @override
  String get adultKWSPEducationWithdrawal => 'KWSP education withdrawal';

  @override
  String get adultMastersDegree => 'Master’s degree';

  @override
  String get adultNoEmployerSupport => 'No employer support';

  @override
  String get adultPauseStudies => 'Pause studies';

  @override
  String get adultResumeStudies => 'Resume studies';

  @override
  String get pursueTertiaryStudies => 'Pursue tertiary studies';

  @override
  String get careerProfile => 'Career profile';

  @override
  String get highestQualification => 'Highest qualification';

  @override
  String get completeDegreeToUnlockMasters =>
      'Complete a university degree to unlock master’s studies.';

  @override
  String get adultStudiesPaused => 'Studies paused';

  @override
  String get adultStudyAlongsideYourJobAndKeepYourSalary =>
      'Study alongside your job and keep your salary. Pausing keeps your completed months and funding decisions.';

  @override
  String get adult85ApprovalBeforeAge55UsesYourAvailable =>
      '85% approval before age 55. Uses your available KWSP savings after employer support.';

  @override
  String get adult75ApprovalThroughAge45CoversRemainingFees =>
      '75% approval through age 45. Covers remaining fees up to the loan cap. Master’s funding requires a public university.';

  @override
  String get adultStudyProgramme => 'Programme';

  @override
  String get adultStudySalary => 'Keep your salary while you study.';

  @override
  String get adultStudyMastersLocked => 'Requires a university degree.';

  @override
  String get adultStudyInstitution => 'Institution';

  @override
  String get adultStudyPublic => 'Public';

  @override
  String get adultStudyPrivate => 'Private';

  @override
  String get adultStudyDuration => 'Duration';

  @override
  String adultStudyMonths(int count) {
    return '$count months';
  }

  @override
  String get adultStudyFunding => 'Funding';

  @override
  String get adultStudyRulesTitle => 'Study and funding rules';

  @override
  String get adultStudyEmployer => 'Employer support';

  @override
  String get adultStudyNoAid => 'None';

  @override
  String get adultStudySponsorship => 'Sponsorship';

  @override
  String get adultStudyReimbursement => 'Reimbursement';

  @override
  String get adultStudyEmployerTerms => '60% approval · Covers 50% of tuition';

  @override
  String get adultStudySponsorshipTiming => 'Employer pays this month.';

  @override
  String get adultStudyReimbursementTiming =>
      'Employer reimburses you next month.';

  @override
  String adultStudyEpfSummary(String amount) {
    return '85% approval · $amount available';
  }

  @override
  String get adultStudyEpfAgeLimit => 'Available before age 55';

  @override
  String get adultStudyNoEpfSavings => 'No KWSP education savings';

  @override
  String get adultStudyPtptn => 'PTPTN loan';

  @override
  String get adultStudyLoanSummary =>
      '75% approval · Covers remaining tuition up to the loan cap';

  @override
  String get adultStudyLoanAgeLimit => 'Available through age 45';

  @override
  String get adultStudyLoanMastersLimit =>
      'Master’s loan requires a public institution';

  @override
  String get adultStudyEnrol => 'Enrol';

  @override
  String get adultStudyFundingAtEnrolment =>
      'Funding decisions are made at enrolment.';

  @override
  String get withdrawFromProgramme => 'Withdraw from programme';

  @override
  String get confirmProgrammeWithdrawal => 'Withdraw from programme?';

  @override
  String get programmeWithdrawalDetails =>
      'Your current programme ends and its progress is cleared. Future tuition and funding stop, and any PTPTN debt remains repayable.';

  @override
  String get monthUntilBirthday => 'month until birthday';

  @override
  String get lookingForWork => 'Looking for work';

  @override
  String get jobHired => 'You got the job. Your salary starts this month.';

  @override
  String get jobRejected =>
      'This application was unsuccessful. You can apply again next month.';

  @override
  String get jobSalaryPaused => 'Salary paused while you look for work.';

  @override
  String get managerWarning => 'Manager warning';

  @override
  String get jobApplications => 'Job applications';

  @override
  String get jobWarningDetails =>
      'Your Budget Score was below 35 for three months in a row. Score at least 35 next month to keep your job.';

  @override
  String get hiringChance => 'Hiring chance';

  @override
  String get hiringReviewDetails =>
      'Your last three completed months count. Cover essentials and avoid optional purchases while looking for work.';

  @override
  String get jobResumeStudy =>
      'Open Education to resume your studies while looking for work. Check your tuition first.';

  @override
  String get applyAgainNextMonth => 'Apply again next month';

  @override
  String get applyForJob => 'Apply for a job';

  @override
  String get jobDismissalDetails =>
      'Your manager ended your employment after four months in a row with a Budget Score below 35. Apply for a new job from Home.';

  @override
  String get startingCareerLevel => 'Starting career level';

  @override
  String get careerEntryLevel => 'Entry-level career';

  @override
  String get careerExperiencedLevel => 'Experienced career';

  @override
  String get careerAdvancedLevel => 'Advanced career';

  @override
  String get companyDirector => 'Company director';

  @override
  String get fixedSalaryOffer => 'Fixed monthly salary offer';

  @override
  String get changeOccupation => 'Change occupation';

  @override
  String get careerPromotion => 'Career promotion';

  @override
  String get newMonthlySalary => 'New monthly salary';

  @override
  String get householdIncomeBenchmark => 'Average household income benchmark';

  @override
  String get salaryBudgetHelp =>
      'A salary offer stays fixed until a promotion or job change. Youth allowances can vary each month. Open Spending to see purchases by category.';

  @override
  String get businessStartupExpense => 'Business startup capital';

  @override
  String get unfinishedQuests => 'Unfinished quests';

  @override
  String get playTutorial => 'Play tutorial';

  @override
  String get replayTutorial => 'Replay tutorial';

  @override
  String get exitTutorial => 'Exit tutorial';

  @override
  String get finishTutorial => 'Finish tutorial';

  @override
  String get nextTutorialStep => 'Next step';

  @override
  String get practiceHousehold => 'Practice household';

  @override
  String get practiceMonth => 'Practice month';

  @override
  String get startPracticeMonth => 'Start practice month';

  @override
  String get tutorialOffer =>
      'Try different spending choices and see how they affect your household. Exit anytime.';

  @override
  String get tutorialSetup =>
      'Choose an age and household tier. Age changes your expenses and quests. The tier sets your starting finances, and a career sets your salary.';

  @override
  String get tutorialHome =>
      'Find your bank balance and monthly income or allowance.';

  @override
  String get tutorialShop =>
      'Enter Seri Pagi, add groceries to your basket, then review and pay with practice money.';

  @override
  String get tutorialSpending =>
      'In Spending, open your purchase list, remove one grocery unit and check the refund.';

  @override
  String get tutorialQuests =>
      'Read a quest marked Checked at month-end. The results will name any unfinished quests.';

  @override
  String get tutorialYouthAssets =>
      'Open the sample household car to see what it is worth.';

  @override
  String get tutorialAssets =>
      'Open the sample car to see its monthly instalment and resale value.';

  @override
  String get tutorialCloseMonth =>
      'Scroll down on Home to end the month. Review your net savings and unfinished quests.';

  @override
  String get tutorialStepsBeforeClose =>
      'Follow the tutorial steps before ending the month.';

  @override
  String get scenarioBuySupplies => 'Buy new supplies';

  @override
  String get scenarioBoughtSupplies => 'You bought a full set of new supplies.';

  @override
  String get scenarioReuse => 'Reuse materials at home';

  @override
  String get scenarioReused =>
      'You reused materials and paid for the missing supplies.';

  @override
  String get scenarioOwnGift => 'Buy a gift yourself';

  @override
  String get scenarioOwnGiftResult => 'You covered the full cost of your gift.';

  @override
  String get scenarioGroupGift => 'Chip in for a group gift';

  @override
  String get scenarioGroupGiftResult =>
      'You split the cost of a shared gift with friends.';

  @override
  String get scenarioSameDay => 'Get a same-day repair';

  @override
  String get scenarioSameDayResult =>
      'You paid for a same-day repair and got your phone back immediately.';

  @override
  String get scenarioBorrowPhone => 'Borrow a spare phone while you wait';

  @override
  String get scenarioBorrowPhoneResult =>
      'You borrowed a spare phone and booked a cheaper repair slot.';

  @override
  String get scenarioExpressCar => 'Pay for an express repair';

  @override
  String get scenarioExpressCarResult =>
      'You paid for priority service to get the car back sooner.';

  @override
  String get scenarioTransit => 'Take transit while the garage repairs it';

  @override
  String get scenarioTransitResult =>
      'You paid for a standard repair and temporary transit fares.';

  @override
  String get scenarioDisruption => 'Transport disruption';

  @override
  String get scenarioDisruptionPrompt =>
      'Your usual route is unavailable for several days.';

  @override
  String get scenarioDirectRide => 'Book rides directly';

  @override
  String get scenarioDirectRideResult =>
      'You paid for direct rides and kept your usual departure time.';

  @override
  String get scenarioBus => 'Leave earlier and take a bus detour';

  @override
  String get scenarioBusResult =>
      'You paid lower fares and spent more time commuting.';

  @override
  String get scenarioHost => 'Host the full celebration';

  @override
  String get scenarioHostResult =>
      'You covered the food and supplies for the gathering.';

  @override
  String get scenarioPotluck => 'Organise a potluck';

  @override
  String get scenarioPotluckResult =>
      'Guests brought dishes and you covered the basics.';

  @override
  String get scenarioUrgentFridge => 'Book an urgent callout';

  @override
  String get scenarioUrgentFridgeResult =>
      'You paid the urgent callout rate to get the fridge running sooner.';

  @override
  String get scenarioNeighbour => 'Store groceries with a neighbour and wait';

  @override
  String get scenarioNeighbourResult =>
      'A neighbour stored your groceries until your standard repair appointment.';

  @override
  String get scenarioFullSupport => 'Cover the full amount';

  @override
  String get scenarioFullSupportResult => 'You covered the shortfall yourself.';

  @override
  String get scenarioSplitSupport => 'Split the contribution with family';

  @override
  String get scenarioSplitSupportResult =>
      'Other family members helped cover the shortfall.';

  @override
  String get scenarioHelp =>
      'When a scenario offers choices, compare their costs before deciding. Your choice affects your monthly result.';

  @override
  String get budgetScore => 'Budget Score';

  @override
  String get wellbeingHousehold => 'Household Wellbeing';

  @override
  String get wellbeingStress => 'Stress';

  @override
  String get wellbeingJoy => 'Joy';

  @override
  String get wellbeingStressHint => 'Lower stress is better.';

  @override
  String get householdSetup => 'Household setup';

  @override
  String get setupRandomise => 'Randomise household';

  @override
  String get setupCustomise => 'Customise your life';

  @override
  String get setupRecommended => 'Randomise for the recommended gameplay';

  @override
  String get setupRandomProfile =>
      'Draw a household aged 18–45 with a work or study background. Review your income and savings before you play.';

  @override
  String get setupRandomTutorial =>
      'Your practice month uses the same household setup as your game.';

  @override
  String get wellbeingHelp =>
      'Health reflects how well you cover essentials. Stress rises when you spend more than you earn or your balance turns negative. Scenario choices can also affect Health, Stress and Joy.';

  @override
  String get wellbeingSpendingHint =>
      'Cover your monthly essentials to improve your Budget Score. Purchases appear here automatically.';

  @override
  String get setupTierOdds =>
      'Chance per 100 households: B40 80 · M40 18 · T20 2';

  @override
  String get quietRest => 'Take time to rest at home';

  @override
  String get quietRestResult =>
      'Your household took a quiet break and had time to recharge.';

  @override
  String get quietOuting => 'Plan a free family outing';

  @override
  String get quietOutingResult =>
      'Your household spent time together without spending money.';

  @override
  String get startJobInterview => 'Start interview';

  @override
  String get jobInterview => 'Job interview';

  @override
  String interviewQuestionProgress(int number) {
    return 'Question $number of 2';
  }

  @override
  String interviewHiringChance(int chance) {
    return 'Hiring chance: $chance%';
  }

  @override
  String get interviewRules =>
      'Each correct answer adds 20 percentage points. A wrong answer ends the interview.';

  @override
  String reapplyInMonth(int month) {
    return 'You can reapply for this role in month $month.';
  }

  @override
  String get applicationRejected => 'Application rejected';

  @override
  String interviewPassedButRejected(int chance) {
    return 'You answered both questions correctly. The employer declined your application despite a $chance% hiring chance.';
  }

  @override
  String get incorrectAnswerRejection =>
      'An incorrect answer reduced your hiring chance to 0%.';

  @override
  String get interviewEncouragement =>
      '“Every interview is practice for the next opportunity. Keep going.”';

  @override
  String get interviewServiceStock =>
      'A customer asks for an item that is missing from the shelf. What should you do first?';

  @override
  String get interviewCheckStock =>
      'Check stock and offer an alternative if needed.';

  @override
  String get interviewPromiseItem => 'Promise it will arrive today.';

  @override
  String get interviewEndConversation => 'Send the customer away immediately.';

  @override
  String get interviewServiceAllergy =>
      'A customer asks if a dish contains an ingredient they are allergic to. How should you respond?';

  @override
  String get interviewVerifyIngredients =>
      'Check the ingredient list or verify with the kitchen.';

  @override
  String get interviewGuessIngredients => 'Guess based on how the dish looks.';

  @override
  String get interviewRecommendPopular =>
      'Recommend the most popular dish straight away.';

  @override
  String get interviewTechnicalLabels =>
      'A package label and the dispatch record show different addresses. What should you do?';

  @override
  String get interviewCheckShipment =>
      'Hold the package and verify the delivery address.';

  @override
  String get interviewSendShipment => 'Send it to the address on the label.';

  @override
  String get interviewSwapLabels => 'Swap its label with another package.';

  @override
  String get interviewTechnicalTracking =>
      'A tracking system shows the same delivery as pending and completed. How do you investigate?';

  @override
  String get interviewCompareRecords =>
      'Compare the scan history and proof of delivery.';

  @override
  String get interviewClearRecords =>
      'Clear the tracking history and start over.';

  @override
  String get interviewCloseIssue => 'Mark it completed and close the issue.';

  @override
  String get interviewBusinessPrivacy =>
      'Someone calls to ask for details from a customer account. What should you do first?';

  @override
  String get interviewVerifyIdentity =>
      'Verify their identity and permission to access the account.';

  @override
  String get interviewShareDetails =>
      'Share the details and ask who is calling afterward.';

  @override
  String get interviewConfirmName =>
      'Share the details if they know the customer name.';

  @override
  String get interviewBusinessInvoice =>
      'You spot a supplier invoice that may have been entered twice. What should you do?';

  @override
  String get interviewCheckInvoice =>
      'Compare the invoice and payment records before approving it.';

  @override
  String get interviewPayInvoice =>
      'Pay it again to avoid delaying the supplier.';

  @override
  String get interviewDeleteInvoice => 'Delete both entries from the records.';

  @override
  String get setupNext => 'Next';

  @override
  String get setupBack => 'Back';

  @override
  String get setupReview => 'Review your household';

  @override
  String get setupSchool => 'School';

  @override
  String get setupOccupation => 'Occupation';

  @override
  String setupStepProgress(String current, String total) {
    return 'Step $current of $total';
  }

  @override
  String get viewRollChances => 'View chances';

  @override
  String get pickPartTime => 'Choose part-time work';

  @override
  String get pickFullTime => 'Choose full-time work';

  @override
  String get leavePartTime => 'Leave job';

  @override
  String get partTimeMode => 'Part-time';

  @override
  String get cafeCrew => 'Café crew';

  @override
  String get retailAssistant => 'Shop assistant';

  @override
  String get eventCrew => 'Event crew';

  @override
  String get leadCareer => 'Lead career';

  @override
  String get executiveCareer => 'Executive career';

  @override
  String get regionalSales => 'Regional sales director';

  @override
  String get chiefCommercial => 'Chief commercial officer';

  @override
  String get techLead => 'Technology lead';

  @override
  String get techDirector => 'Technology director';

  @override
  String get managingDirector => 'Managing director';

  @override
  String get groupDirector => 'Group managing director';

  @override
  String shiftTerms(String shifts, String hours, String rate, String total) {
    return '$shifts shifts/month · ${hours}h per shift · RM$rate/shift · RM$total/month';
  }

  @override
  String careerRollOdds(
      String age, String entry, String experienced, String advanced) {
    return 'Age $age · Entry $entry% · Experienced $experienced% · Advanced $advanced%';
  }

  @override
  String get rerollHousehold => 'Reroll household';

  @override
  String get setupRandomDescription =>
      'Draw a household aged 18–45 with a work or study background. Review your income and savings before you play.';

  @override
  String get setupCustomDescription =>
      'Choose your age, household tier and career or school. Then put your budget to the test in month one.';

  @override
  String nextPromotionMonths(String months, String requiredMonths) {
    return 'Next promotion · $months/$requiredMonths months';
  }

  @override
  String get ringgitRookie => 'Ringgit Rookie';

  @override
  String get budgetBuilder => 'Budget Builder';

  @override
  String get ringgitStrategist => 'Ringgit Strategist';

  @override
  String get rollChance => 'Your chance on each roll';

  @override
  String get lowerIncomeStart => 'Lower-income start';

  @override
  String get middleIncomeStart => 'Middle-income start';

  @override
  String get higherIncomeStart => 'Higher-income start';

  @override
  String get rerollSameOdds => 'Every reroll uses the same odds.';

  @override
  String get workTypeLabel => 'Work type';

  @override
  String get fullTimeMode => 'Full-time';

  @override
  String get alongsideStudy => 'Can fit alongside study.';

  @override
  String get startGroup => 'Starting household group';

  @override
  String get careerOfferHeading => 'Career promotion offer';

  @override
  String get browsePartTime => 'Explore part-time jobs';

  @override
  String get switchPay => 'Monthly income with this job';

  @override
  String get confirmWork => 'Confirm job choice';

  @override
  String get resetRole => 'Switching resets your time toward promotion.';

  @override
  String get loseOffer => 'Your pending promotion offer will expire.';

  @override
  String get loseAid =>
      'Employer funding and pending employer applications will end.';

  @override
  String get studyAllowance => 'Student allowance';

  @override
  String get monthlyChange => 'Monthly change';

  @override
  String get startingCareerChances => 'Starting career chances';

  @override
  String careerChancesDescription(String age) {
    return 'Odds of each career level if the household roll picks age $age.';
  }

  @override
  String get practicePlanTeen =>
      'Check your allowance and decide how much to keep for a surprise expense.';

  @override
  String get practicePlanAdult =>
      'Check what’s left after bills. Leave room for a surprise expense.';

  @override
  String get practiceShopTeen =>
      'Your family covers household essentials. Compare prices for your own purchases and keep some allowance.';

  @override
  String get practiceShopAdult =>
      'Cover groceries and healthcare. Compare prices and check what is still missing before you buy more.';

  @override
  String get practiceReviewSpending =>
      'Review what you paid. Try removing a purchase and see how it changes your monthly balance.';

  @override
  String practiceChooseQuest(String amount) {
    return 'Pick an achievable quest. Can you finish with $amount saved?';
  }

  @override
  String get practiceAssetsTeen =>
      'Open the sample car to see what a household asset is worth.';

  @override
  String get practiceAssetsAdult =>
      'Open the sample car to see the instalment your monthly budget already includes.';

  @override
  String get practiceReady =>
      'Select End month on Home when ready, then compare the cost and well-being effects of each event option.';

  @override
  String practiceNeeds(String items) {
    return 'Still needed · $items';
  }

  @override
  String get practiceNeedsMet =>
      'Essentials covered. Extra spending adds no more coverage.';

  @override
  String practiceNetBeforeEvent(String amount) {
    return 'Projected monthly net before the event · $amount';
  }

  @override
  String practiceNetAfterChoice(String amount) {
    return 'Projected monthly net · $amount';
  }

  @override
  String get practiceBackToPlan => 'Back to plan';

  @override
  String get practiceStartMyGame => 'Start my game';

  @override
  String get practiceReturnToGame => 'Return to my game';

  @override
  String get practiceWhyResult => 'What shaped your month';

  @override
  String practiceRecapGaps(String items) {
    return 'You were short on $items. Missing essentials lowers Budget Score and limits Health gains.';
  }

  @override
  String get practiceRecapNeedsMet =>
      'You covered your essentials, which helped Budget Score and Health.';

  @override
  String get practiceRecapWithinIncome =>
      'Your regular spending and event fit within your income. Staying within income helps Budget Score and eases Stress.';

  @override
  String get practiceRecapShortfall =>
      'Your regular spending and event exceeded your income. This pulled Budget Score down and raised Stress.';

  @override
  String get practiceRecapQuests =>
      'Completed quests can add points to your Budget Score.';

  @override
  String get practiceRetryEssentials =>
      'On a retry, cover one more essential and compare the results.';

  @override
  String get practiceRetryShortfall =>
      'On a retry, swap one purchase or try a lower-cost event choice.';

  @override
  String get practiceRetryChoice =>
      'On a retry, change one decision to see what happens to savings and well-being.';

  @override
  String get practiceSinceLastAttempt => 'Change from your last attempt';

  @override
  String practiceStepProgress(String step, String total) {
    return 'Step $step of $total';
  }

  @override
  String get practicePlanTitle => 'Plan your month';

  @override
  String get practiceShopTitle => 'Cover essentials';

  @override
  String get practiceYouthShopTitle => 'Shop with your allowance';

  @override
  String get practiceSpendingTitle => 'Review spending';

  @override
  String get practiceQuestsTitle => 'Pick a quest';

  @override
  String get practiceAssetsTitle => 'Review your assets';

  @override
  String get practiceEndTitle => 'Finish your practice month';

  @override
  String get practiceProjectedBalance => 'Projected balance before the event';

  @override
  String get practiceNeedsTitle => 'Still needed';

  @override
  String practiceGoToTab(String tab) {
    return 'Go to $tab';
  }

  @override
  String get glossaryTitle => 'Financial Glossary';

  @override
  String get glossaryIntro => 'Understand the terms before your next choice.';

  @override
  String get glossarySearch => 'Search terms or abbreviations';

  @override
  String get glossaryEmpty => 'No matching terms. Try PTPTN, EPF or savings.';

  @override
  String get glossaryMeaning => 'What it means';

  @override
  String get glossaryGame => 'In Ringgit Savvy';

  @override
  String get glossaryClose => 'Close';

  @override
  String get glossaryClear => 'Clear search';

  @override
  String get glossaryExplain => 'Explain this term';

  @override
  String get glossaryPtptnTitle => 'PTPTN';

  @override
  String get glossaryPtptnMeaning =>
      'Perbadanan Tabung Pendidikan Tinggi Nasional provides education loans for eligible tertiary students.';

  @override
  String get glossaryPtptnGame =>
      'Approved funding covers uncovered tuition up to the programme limit and adds to education debt. Repayments are simplified and interest-free in this game.';

  @override
  String get glossaryEpfTitle => 'KWSP / EPF';

  @override
  String get glossaryEpfMeaning =>
      'Kumpulan Wang Simpanan Pekerja (Employees Provident Fund) manages retirement savings. Eligible members can use some savings for education.';

  @override
  String get glossaryEpfGame =>
      'An approved education withdrawal helps pay tuition using your available KWSP education savings, reducing that balance.';

  @override
  String get glossaryTierTitle => 'B40 / M40 / T20';

  @override
  String get glossaryTierMeaning =>
      'Household income groups: the bottom 40%, middle 40% and top 20%. These describe household income, not job titles.';

  @override
  String get glossaryTierGame =>
      'Your starting group helps determine household needs and starting resources. Check Spending for your essential targets.';

  @override
  String get glossaryScholarshipTitle => 'Scholarship';

  @override
  String get glossaryScholarshipMeaning =>
      'Education funding awarded under a provider’s conditions. It differs from borrowing money.';

  @override
  String get glossaryScholarshipGame =>
      'An approved scholarship covers half of programme tuition in this simulation.';

  @override
  String get glossaryEmployerTitle => 'Employer sponsorship / reimbursement';

  @override
  String get glossaryEmployerMeaning =>
      'An employer helps pay education costs. With reimbursement, you pay first and receive money back later.';

  @override
  String get glossaryEmployerGame =>
      'Approved employer aid covers part of work-study tuition. Reimbursement arrives next game month, so keep cash for the upfront payment.';

  @override
  String get glossaryInstalmentTitle => 'Instalment';

  @override
  String get glossaryInstalmentMeaning =>
      'A scheduled payment that spreads repayment over time.';

  @override
  String get glossaryInstalmentGame =>
      'Loan and financed-asset payments are ongoing commitments. Check monthly payments before accepting a purchase or loan.';

  @override
  String get glossaryInterestTitle => 'Interest / profit rate';

  @override
  String get glossaryInterestMeaning =>
      'A borrowing charge expressed as a rate. The rate and duration affect total repayment.';

  @override
  String get glossaryInterestGame =>
      'Personal loan offers show an annual flat interest/profit rate. Compare total repayment as well as monthly instalments.';

  @override
  String get glossaryBufferTitle => 'Emergency fund';

  @override
  String get glossaryBufferMeaning =>
      'Money kept available for unexpected expenses.';

  @override
  String get glossaryBufferGame =>
      'Keep a buffer after essentials and repayments to help cover surprise events. Example: keeping RM200 gives you room for an unexpected RM100 expense.';

  @override
  String get glossaryBudgetTitle => 'Budget Score';

  @override
  String get glossaryBudgetMeaning =>
      'The game’s measure of monthly budget management, from 0 to 100.';

  @override
  String get glossaryBudgetGame =>
      'Cover essential targets first. Staying within income, saving and completing quests can add bonuses. This score is separate from wellbeing. Under 18, check Quests for the allowance scoring rules.';

  @override
  String get glossaryWellbeingTitle => 'Household wellbeing';

  @override
  String get glossaryWellbeingMeaning =>
      'Health, Stress and Joy describe how your household is doing. Higher Health and Joy and lower Stress are better.';

  @override
  String get glossaryWellbeingGame =>
      'Essentials, financial pressure and scenario choices affect these meters. Check the month-end recap to understand changes.';

  @override
  String get dashCareer => 'Career';

  @override
  String get dashBills => 'Bills';

  @override
  String get dashHistory => 'History';

  @override
  String get dashNet => 'Monthly net before event';

  @override
  String get dashNext => 'This month';

  @override
  String get dashLeft => 'Still to cover';

  @override
  String get dashClear => 'Essentials covered';

  @override
  String get dashQuest => 'Explore your quests';

  @override
  String get dashDue => 'Utilities due';

  @override
  String get dashLevel => 'Level';

  @override
  String get dashFinance => 'Monthly plan';

  @override
  String get dashNetHelp =>
      'Your bank balance is cash you have now. Monthly net estimates how much you will gain or lose after income, purchases, bills and repayments, before the surprise event.';

  @override
  String get dashScoreHelp =>
      'Cover essentials, stay within income and finish quests to improve your score at month-end.';

  @override
  String get levelTier => 'Household tier';

  @override
  String levelNext(String xp, String level) {
    return '$xp XP to level $level';
  }

  @override
  String get levelStrong => 'Consecutive months scoring 80 or more';

  @override
  String get levelLow => 'Consecutive months scoring below 35';

  @override
  String get shortfallTitle => 'Monthly shortfall';

  @override
  String get shortfallMeaning =>
      'The amount by which your expenses exceed your income in one month.';

  @override
  String get shortfallGame =>
      'With RM 2,000 in income and RM 2,150 in expenses, your shortfall is RM 150. That is how much you need from your balance or savings.';

  @override
  String get deficitTitle => 'Deficit';

  @override
  String get deficitMeaning =>
      'A month is in deficit when you spend more than you earn. The shortfall tells you how much more you spent.';

  @override
  String get deficitGame =>
      'A monthly net of −RM 150 means a deficit. If you started with RM 500, you still have RM 350. A deficit does not automatically mean bankruptcy.';

  @override
  String get dashWorkHelp =>
      'Compare pay and workload before accepting shifts. Combining work with study or a second job adds Stress at month-end.';

  @override
  String get dashStudyHelp =>
      'Check tuition and funding before enrolling. PTPTN funding creates a debt that remains if you withdraw.';

  @override
  String get coachSkip => 'Skip step';

  @override
  String get coachShow => 'Show me';

  @override
  String get coachPlan =>
      'Tap your bank balance, compare it with the projected monthly net, then close the plan. Leave room for surprises.';

  @override
  String get coachBillTitle => 'Settle your bills';

  @override
  String get coachBill =>
      'Open Bills, pay the outstanding amount, then tap Continue. The forecast already includes this bill.';

  @override
  String get coachStore =>
      'Open Seri Pagi for groceries. Cover food and healthcare first to protect your Budget Score and Health.';

  @override
  String get coachTeen =>
      'Open Seri Pagi. Your family covers the bills, so decide how much allowance to keep for later.';

  @override
  String get coachCompare =>
      'Compare the prices of two items. Tap one you can afford and add it to your basket.';

  @override
  String get coachBasket =>
      'Review your basket. Check the projected net and any missing essentials, then adjust quantities or check out.';

  @override
  String get coachPurchases =>
      'Open this month’s purchases. Check what you spent and try a refund if you want. Return here when done.';

  @override
  String get coachWellbeing =>
      'Tap the meters. Open “What affects these scores?” to see how Health, Stress and Joy affect each other. Close the panel to continue.';

  @override
  String get coachQuest =>
      'Tap the highlighted shopping quest and solve it for XP. You can try another answer if you miss it.';

  @override
  String get coachAsset =>
      'Open the highlighted asset. Check its monthly cost before you decide what else you can afford. Close the details to continue.';

  @override
  String get coachEnd =>
      'You can still shop or adjust spending. End the month, compare the event choices and try again to see how your scores change.';

  @override
  String get coachPaid => 'Bill settled';

  @override
  String get coachSpent => 'Purchases so far';

  @override
  String get coachEarned => 'Quest complete';

  @override
  String get coachNeeds => 'Still needed';

  @override
  String get coachHint =>
      'Practice only. Your saved household stays unchanged.';

  @override
  String get dashBillZero => 'No utility bill';

  @override
  String get guideJob =>
      'Open your career profile to check promotion progress. To switch roles, choose a job and answer the interview questions.';

  @override
  String get guideShifts =>
      'Review part-time offers and their monthly pay. Leave the shifts if the extra Stress outweighs the income.';

  @override
  String get guideStudy =>
      'Choose a qualification and institution. A master’s degree requires a completed degree.';

  @override
  String get guideStudyCost =>
      'Compare monthly fees with your forecast. Check how much each approved funding source covers before confirming.';

  @override
  String get guideQuote =>
      'Open an eligible offer and enter an amount. Change the term to compare monthly repayments and total interest.';

  @override
  String get guideLoan =>
      'Check the first payment month and your remaining budget. You can close the quote without borrowing.';

  @override
  String get guideAsset =>
      'Check whether you rent, own outright or still owe instalments. Monthly payments reduce the money left for other needs.';

  @override
  String get guideSale =>
      'Before selling or ending a tenancy, check your housing and transport options. A different home can change your utility bill.';

  @override
  String get monthlyGoals => 'Monthly Quests';

  @override
  String get badgeCollection => 'Achievements';

  @override
  String get badgeHelp =>
      'Earn each badge once per household. Savings count monthly surpluses after essentials and subtract deficits. Starting cash and loan proceeds are excluded.';

  @override
  String get badgeEarned => 'Unlocked in month';

  @override
  String get badgeProgress => 'In progress';

  @override
  String get badgeLater => 'Available from age 18';

  @override
  String get badgeNew => 'New achievements';

  @override
  String get questTiming =>
      'The rice or lunch price comparison pays immediately. Other quest XP is awarded at month-end.';

  @override
  String get questLoanA => 'RM50 × 24';

  @override
  String get questLoanB => 'RM75 × 15';

  @override
  String get questPractice => 'Try this challenge';

  @override
  String get questPracticeInfo => 'Practice only. No money will be spent.';

  @override
  String get questSwapQ =>
      'Your basket has 5 kg of rice for RM28. Which swap keeps at least 5 kg and costs less?';

  @override
  String get questSwapWhy =>
      'The 5 kg pack saves RM5 and keeps the same quantity.';

  @override
  String get questStudyQ =>
      'Tuition costs RM500. Which plan leaves less for you to cover this month?';

  @override
  String get questStudyA => 'RM200 grant + RM150 family support';

  @override
  String get questStudyB => 'RM300 scholarship';

  @override
  String get questStudyWhy =>
      'The combined support leaves RM150 to pay. The scholarship alone leaves RM200.';

  @override
  String get questLoanQ =>
      'Two offers provide the same amount. Which costs less in total?';

  @override
  String get questLoanWhy =>
      'RM50 × 24 is RM1,200. RM75 × 15 is RM1,125, saving RM75.';

  @override
  String get questCostNote => 'Monthly savings before the event';

  @override
  String get questDue => 'Reward at month-end';

  @override
  String get questAgeHint => 'Keep shopping within this limit';

  @override
  String get questPaid => 'XP awarded';

  @override
  String get questBenefit => 'Review your choice and try again.';

  @override
  String get missionSave10 => 'Steady saver';

  @override
  String get missionSave10Help =>
      'Cover essentials and save at least 10% of income after the event.';

  @override
  String get missionPayBills => 'Bills in order';

  @override
  String get missionPayBillsHelp =>
      'Settle the full utility bill for your current home.';

  @override
  String get missionInterview => 'Back in the running';

  @override
  String get missionInterviewHelp =>
      'Finish a job interview from Home. Both outcomes count.';

  @override
  String get missionCalmMonth => 'Room to breathe';

  @override
  String get missionCalmMonthHelp =>
      'Cover essentials, stay within income and finish with less Stress.';

  @override
  String get missionEmergency => 'Ready for surprises';

  @override
  String get missionEmergencyHelp =>
      'Cover essentials and keep the monthly net at zero or above after the life event.';

  @override
  String get missionBasketSwap => 'The cheaper basket';

  @override
  String get missionBasketSwapHelp =>
      'Swap an item in a practice basket to cut the total without losing quantity.';

  @override
  String get missionFunding => 'Fund your studies';

  @override
  String get missionFundingHelp =>
      'Compare two study funding plans and find the smaller shortfall.';

  @override
  String get missionRepayments => 'Look beyond instalments';

  @override
  String get missionRepaymentsHelp =>
      'Compare total repayments for two offers without taking out a loan.';

  @override
  String get missionSchoolLunchHelp =>
      'Get Packed Lunch Ingredients or a School Snack Pack and keep it through month-end.';

  @override
  String get missionSchoolReadyHelp =>
      'Choose one school item to keep this month. Stationery, shoes or a backpack count.';

  @override
  String get missionDayOutHelp =>
      'Open two different entertainment items to compare outing costs.';

  @override
  String get missionFaresHelp =>
      'Check two different fares from the bus, train and ride-hailing options.';

  @override
  String get missionCarePrices => 'Price a care kit';

  @override
  String get missionCarePricesHelp =>
      'Open two healthcare items to compare costs.';

  @override
  String get missionSubscriptions => 'Check recurring costs';

  @override
  String get missionSubscriptionsHelp =>
      'Inspect two different subscription prices in the Shop.';

  @override
  String get missionTechPrices => 'Tech on a budget';

  @override
  String get missionTechPricesHelp =>
      'Check the prices of three different tech items.';

  @override
  String get missionMealCost => 'Eat in or order out';

  @override
  String get missionMealCostHelp =>
      'Open one food item and one delivery item to compare costs.';

  @override
  String get missionReviewPlan => 'Know your numbers';

  @override
  String get missionReviewPlanHelp =>
      'Tap your bank balance on Home and review the monthly plan.';

  @override
  String get missionStudyCheck => 'Check your education costs';

  @override
  String get missionStudyCheckHelp =>
      'Open Education on Home to review your tuition and funding.';

  @override
  String get medalFirstThousand => 'First Thousand';

  @override
  String get medalFirstThousandHelp =>
      'Build RM1,000 in savings from completed months.';

  @override
  String get medalTenThousand => 'Five figures';

  @override
  String get medalTenThousandHelp =>
      'Build RM10,000 in savings from completed months.';

  @override
  String get medalDebtFree => 'Debt Free';

  @override
  String get medalDebtFreeHelp =>
      'Pay off your last outstanding loan, instalment or PTPTN balance.';

  @override
  String get medalGraduate => 'Graduate';

  @override
  String get medalGraduateHelp => 'Complete a tertiary programme during play.';

  @override
  String get medalPromotion => 'Climbing the Ladder';

  @override
  String get medalPromotionHelp => 'Accept a career promotion.';

  @override
  String get medalBalanced => 'Balanced Life';

  @override
  String get medalBalancedHelp =>
      'Finish three months in a row with Health and Joy at 60 or more and Stress at 40 or less.';

  @override
  String get medalRecovery => 'Financial Survivor';

  @override
  String get medalRecoveryHelp =>
      'Get hired while searching for work after job loss.';

  @override
  String get medalReserve => 'Emergency Ready';

  @override
  String get medalReserveHelp =>
      'Build savings worth three months of your current household essentials.';

  @override
  String get missionDebt => 'Check your repayments';

  @override
  String get missionDebtHelp =>
      'Open Personal loans at Bank Seri Makmur in the Shop to review your debt payments.';

  @override
  String get townWorkshop => 'Repair workshop';

  @override
  String get townThrift => 'Thrift store';

  @override
  String get townFun => 'Entertainment centre';

  @override
  String get townDirectory => 'All shops';

  @override
  String get townBenefits => 'Shopping effects at month-end';

  @override
  String get townLimit =>
      'Each different item counts once per month. Shopping can change each meter by up to 4 points.';

  @override
  String get townPrior => 'Previous event';

  @override
  String get townNext => 'Next month';

  @override
  String get townLater => 'Due this month';

  @override
  String get townSolved =>
      'You sorted out the laptop in the Shop. No callout fee.';

  @override
  String get townFixed => 'Back to work with your repaired laptop.';

  @override
  String get townBattery => 'Your used laptop needs a battery service.';

  @override
  String get townWarranty => 'Your new laptop comes with setup support.';

  @override
  String get townDelay =>
      'Laptop callout due. Repair or buy used in the Shop to avoid the fee and disruption.';

  @override
  String get townFridge => 'A working fridge makes meal planning easier.';

  @override
  String get townTrip => 'Collecting the stored groceries takes an extra trip.';

  @override
  String get townLaptop => 'Laptop breakdown';

  @override
  String get townStudy =>
      'Your laptop has stopped charging before an assignment. How will you keep studying?';

  @override
  String get townWork =>
      'Your laptop stops charging during a busy week. What will you do?';

  @override
  String get townPort => 'Repair the charging port';

  @override
  String get townService => 'The workshop fixed your laptop in two days.';

  @override
  String get townBuyUsed => 'Buy a used laptop';

  @override
  String get townUsed =>
      'You got back to work today with a second-hand laptop.';

  @override
  String get townBuyNew => 'Buy new with a warranty';

  @override
  String get townBought => 'You chose a new laptop with support included.';

  @override
  String get townBorrow => 'Borrow a laptop and postpone the repair';

  @override
  String get townBorrowed =>
      'You borrowed a laptop for this month. Visit the workshop or thrift store next month to avoid a callout.';

  @override
  String get townCredit => 'Grocery coverage';

  @override
  String get townAlternative => 'Compare laptop options';

  @override
  String get townKept => 'Already included this month';

  @override
  String get townSingle => '1 unit';

  @override
  String get townAdd => 'Add to basket';

  @override
  String get townVisit => '1 session';

  @override
  String get townTime => '1 hour';

  @override
  String get townInstantNoodles => 'Instant noodles';

  @override
  String get townInstantNoodlesInfo => 'Five quick portions for a tight week.';

  @override
  String get townPremiumRice => 'Premium fragrant rice';

  @override
  String get townPremiumRiceInfo =>
      'Aromatic grains. Covers the same grocery needs as the other 5 kg bags.';

  @override
  String get townFrozenMeal => 'Frozen chicken rice';

  @override
  String get townFrozenMealInfo => 'A ready meal for a busy evening.';

  @override
  String get townFreshFruit => 'Local fruit basket';

  @override
  String get townFreshFruitInfo => 'Bananas, mangoes and apples to share.';

  @override
  String get townTofu => 'Fresh tofu';

  @override
  String get townTofuInfo =>
      'An affordable centrepiece for a home-cooked meal.';

  @override
  String get townRolledOats => 'Rolled oats';

  @override
  String get townRolledOatsInfo => 'Prepare several breakfasts at home.';

  @override
  String get townLaptopRepair => 'Laptop repair';

  @override
  String get townLaptopRepairInfo =>
      'Fix the faulty charging port and keep your laptop.';

  @override
  String get townShoeRepair => 'Shoe repair';

  @override
  String get townShoeRepairInfo =>
      'Mend a worn pair instead of buying new shoes.';

  @override
  String get townUsedLaptop => 'Used laptop';

  @override
  String get townUsedLaptopInfo =>
      'A tested second-hand laptop for study or work.';

  @override
  String get townUsedBackpack => 'Used backpack';

  @override
  String get townUsedBackpackInfo =>
      'A sturdy patched bag. Counts towards school supplies.';

  @override
  String get townKaraoke => 'Karaoke session';

  @override
  String get townKaraokeInfo => 'A one-hour singalong with friends.';

  @override
  String get townRollerSkating => 'Roller skating';

  @override
  String get townRollerSkatingInfo =>
      'An active hour at the rink, including skate hire.';

  @override
  String get townStudyDelay =>
      'Limited computer access disrupts study. Repair or buy used in the Shop to avoid the callout and catch-up work.';

  @override
  String get townAvoid =>
      'Keep this purchase through month-end to avoid the laptop callout and disruption.';

  @override
  String get townCalled =>
      'The callout fee was charged because the laptop still needed a repair.';

  @override
  String get shelfCompare => 'Compare';

  @override
  String get shelfVersus => 'Compare options';

  @override
  String get shelfOther => 'Compare with';

  @override
  String get shelfLowest => 'Lowest price';

  @override
  String shelfLess(String item, String amount) {
    return '$item costs $amount less.';
  }

  @override
  String get shelfSame => 'Both options cost the same.';

  @override
  String get shelfNet => 'Monthly net with one more';

  @override
  String shelfSwap(String item, String amount) {
    return 'Switch to $item and save $amount';
  }

  @override
  String get shelfRice => 'All three 5 kg packs cover the same grocery needs.';

  @override
  String shelfAdded(String item) {
    return 'Added $item to your basket';
  }

  @override
  String get shelfDetails => 'Details';

  @override
  String get shelfHousing => 'Monthly rent';

  @override
  String get shelfUpfront => 'Full price';

  @override
  String get shelfWellbeing => 'Extra points at month-end';

  @override
  String get shelfNoChange => 'No change';

  @override
  String get homeLight => 'Scene lighting';

  @override
  String get homeClock => 'Follow device time';

  @override
  String get homeDay => 'Daytime';

  @override
  String get homeDusk => 'Sunset';

  @override
  String get homeNight => 'Night';

  @override
  String get homeUnsettled => 'No stable housing';

  @override
  String get homeFamily => 'Family home';

  @override
  String get moodSteady => 'Steady';

  @override
  String get moodCheerful => 'Cheerful';

  @override
  String get moodWorried => 'Worried';

  @override
  String get moodTired => 'Tired';

  @override
  String get moodLow => 'Feeling down';

  @override
  String get moodDisappointed => 'Disappointed';

  @override
  String get moodExcited => 'Excited';

  @override
  String get moodProud => 'Proud';

  @override
  String get moodCelebrating => 'Celebrating';

  @override
  String get moodSteadyTip =>
      'Keep an eye on how your choices affect all three scores.';

  @override
  String get moodCheerfulTip =>
      'High Joy or a good balance across all three scores is lifting your spirits.';

  @override
  String get moodWorriedTip =>
      'Stress is high. Check your workload and essential expenses.';

  @override
  String get moodTiredTip =>
      'Health is low. Check whether you can cover groceries and healthcare.';

  @override
  String get moodLowTip =>
      'Joy is low. Look for an affordable activity that brings you Joy.';

  @override
  String get moodGraduation => 'You graduated!';

  @override
  String get moodPromotion => 'You accepted a promotion!';

  @override
  String get reviewWork => 'Work & education';

  @override
  String get reviewMoney => 'First month budget';

  @override
  String get reviewStarting => 'Starting savings';

  @override
  String get reviewIncome => 'Monthly income';

  @override
  String get reviewAvailable => 'Left after essentials';

  @override
  String get reviewShort => 'Monthly shortfall';

  @override
  String get reviewBefore => 'Estimate before extra spending and life events.';

  @override
  String get reviewBase => 'Estimated at base prices. Actual costs may change.';

  @override
  String get reviewAllowance => 'Student allowance';

  @override
  String get reviewSalary => 'Base salary';

  @override
  String get reviewFees => 'Tuition due';

  @override
  String get reviewWorkload => 'Workload per month';

  @override
  String get reviewIncluded => 'Shift pay is included in monthly income.';

  @override
  String get reviewStudy => 'Currently studying';

  @override
  String get reviewStudyProgress => 'Months completed';

  @override
  String get reviewSupport => 'Scholarship';

  @override
  String get reviewPTPTN => 'PTPTN balance';

  @override
  String get reviewNext =>
      'Choose work or further study when you start. Your income depends on that choice.';

  @override
  String get reviewSchool =>
      'Your family covers school fees, groceries and healthcare. Plan how to spend and save your allowance.';

  @override
  String get reviewRange => 'Possible monthly salary';

  @override
  String get reviewOffer =>
      'Your exact salary and savings will be set when you start.';

  @override
  String get reviewAgeStart => 'Your starting point';

  @override
  String get reviewHousing => 'Home';

  @override
  String get reviewVehicle => 'Vehicle';

  @override
  String get reviewYear => 'Year';

  @override
  String get reviewEdit => 'Change avatar';

  @override
  String get reviewNew => 'Choose how to start';

  @override
  String get reviewBegin => 'Starting household…';

  @override
  String get balanceMissing =>
      'Cover every essential to reach 80. Missing a target adds at least 1 Stress before recovery.';

  @override
  String get balanceShort =>
      'A regular shortfall raises Stress. Check next month’s fixed costs before buying extras.';

  @override
  String get balanceWarning =>
      'New promotion offers are paused during a job warning.';

  @override
  String get reviewNoCredential => 'None recorded';

  @override
  String get reviewFailed =>
      'Couldn’t start this household. Your choices are still here. Try again.';

  @override
  String get avatarPick => 'Choose your avatar';

  @override
  String get avatarRandom => 'Randomise avatar';

  @override
  String get avatarEdit => 'Change avatar';

  @override
  String get avatarSave => 'Save';

  @override
  String get avatarMalayM => 'Malay male';

  @override
  String get avatarMalayF => 'Malay female';

  @override
  String get avatarChineseM => 'Chinese male';

  @override
  String get avatarChineseF => 'Chinese female';

  @override
  String get avatarIndianM => 'Indian male';

  @override
  String get avatarIndianF => 'Indian female';

  @override
  String get avatarIndigenousM => 'Indigenous East Malaysian male';

  @override
  String get avatarIndigenousF => 'Indigenous East Malaysian female';

  @override
  String get dineInclusive => 'Charges included';

  @override
  String get dineFast => 'Fast food';

  @override
  String get dineCasual => 'Casual dining';

  @override
  String get dineMenu => 'Menu subtotal';

  @override
  String get dineService => 'Service charge (10%)';

  @override
  String get dineTax => 'Service tax (6%)';

  @override
  String get dineNone => 'No service charge or SST';

  @override
  String get dineFinal => 'Total payable';

  @override
  String get dineCheck => 'View receipt';

  @override
  String get dineRates =>
      'Both charges use the menu price. Service tax excludes the service charge.';

  @override
  String get dineOnce =>
      'Each restaurant affects wellbeing once per month, even with repeat orders.';

  @override
  String get netPay => 'Take-home pay';

  @override
  String get paySlip => 'Monthly payslip';

  @override
  String get payIncome => 'Available income';

  @override
  String get payGross => 'Gross wages';

  @override
  String get payShift => 'Part-time wages';

  @override
  String get payEpf => 'Employee EPF';

  @override
  String get paySocso => 'SOCSO';

  @override
  String get payEis => 'EIS';

  @override
  String get payPcb => 'Estimated tax (PCB)';

  @override
  String get payTotal => 'Total deductions';

  @override
  String get payEmployer => 'Employer EPF';

  @override
  String get paySaved => 'EPF savings';

  @override
  String get payRetirement => 'Retirement savings';

  @override
  String get payEducation => 'Education balance';

  @override
  String get payCredit => 'Added this month';

  @override
  String get payRelief => 'Estimated annual taxable income';

  @override
  String get payMore => 'How is this calculated?';

  @override
  String get payNote =>
      'Game estimate for a Malaysian resident using 2025 tax bands. We project 12 months of current wages from all jobs, deduct personal, EPF and social security reliefs, apply progressive rates and the individual rebate, then divide by 12. Allowances are excluded. Actual payroll deductions may differ.';

  @override
  String get payFundNote =>
      'Balances are from previous months. At month-end both EPF shares are credited once. In this game, 3% of wages goes to education savings and the rest to retirement. Employer contributions do not reduce your pay.';

  @override
  String get payOffer => 'Estimated take-home range';

  @override
  String get payAfter => 'After deductions';

  @override
  String get payAllowance => 'No payroll deductions on your allowance.';

  @override
  String get payChange => 'Change in take-home pay';

  @override
  String get payForecast => 'Estimated take-home';

  @override
  String get payDeduct => 'Payroll deductions';

  @override
  String get payStudy => 'Allowance and net pay';

  @override
  String get dishRotiCanai => 'Roti Canai';

  @override
  String get dishRotiCanaiDetails => 'Flaky flatbread with a bowl of dhal.';

  @override
  String get dishMeeGoreng => 'Mee Goreng';

  @override
  String get dishMeeGorengDetails =>
      'Wok-fried noodles with a sunny-side-up egg.';

  @override
  String get dishTehTarik => 'Teh Tarik';

  @override
  String get dishTehTarikDetails =>
      'Freshly pulled milk tea with a frothy top.';

  @override
  String get dishChickenCombo => 'Fried Chicken Combo';

  @override
  String get dishChickenComboDetails =>
      'Crispy fried chicken, fries and a drink.';

  @override
  String get dishChickenBurger => 'Chicken Burger';

  @override
  String get dishChickenBurgerDetails =>
      'Crispy chicken, tomato and lettuce in a toasted bun.';

  @override
  String get dishChickenWrap => 'Grilled Chicken Wrap';

  @override
  String get dishChickenWrapDetails =>
      'Grilled chicken and crunchy vegetables in a tortilla.';

  @override
  String get dishFries => 'French Fries';

  @override
  String get dishFriesDetails => 'A small carton of golden fries.';

  @override
  String get dishSoda => 'Soft Drink';

  @override
  String get dishSodaDetails => 'A chilled fizzy drink with ice.';

  @override
  String get dishFamilyBucket => 'Family Chicken Bucket';

  @override
  String get dishFamilyBucketDetails => 'A bucket of fried chicken to share.';

  @override
  String get dishChickenChop => 'Chicken Chop';

  @override
  String get dishChickenChopDetails =>
      'Grilled chicken with black pepper sauce and salad.';

  @override
  String get dishFishChips => 'Fish and Chips';

  @override
  String get dishFishChipsDetails => 'Battered fish, fries and a lemon wedge.';

  @override
  String get dishNasiKerabu => 'Nasi Kerabu';

  @override
  String get dishNasiKerabuDetails =>
      'Butterfly pea rice with chicken, herbs and crackers.';

  @override
  String get dishGrilledSalmon => 'Grilled Salmon';

  @override
  String get dishGrilledSalmonDetails =>
      'Grilled salmon with broccoli and roasted vegetables.';

  @override
  String get dishMushroomPasta => 'Mushroom Carbonara';

  @override
  String get dishMushroomPastaDetails =>
      'Spaghetti tossed in creamy mushroom sauce.';

  @override
  String get dishLavaCake => 'Chocolate Lava Cake';

  @override
  String get dishLavaCakeDetails =>
      'Warm chocolate cake with a melting centre.';

  @override
  String get dishLemonTea => 'Iced Lemon Tea';

  @override
  String get dishLemonTeaDetails =>
      'Black tea over ice with fresh lemon slices.';

  @override
  String get expressRates => 'Prices include 6% service tax (SST).';

  @override
  String get seriRates =>
      'Prices include a 10% service charge and 6% service tax (SST).';

  @override
  String get coverTitle => 'Insurance';

  @override
  String get coverBills => 'Insurance premiums';

  @override
  String get coverOff => 'No cover selected';

  @override
  String get coverMedical => 'Medical cover';

  @override
  String get coverVehicle => 'Vehicle cover';

  @override
  String get coverRenewal => 'Renews monthly, even without a claim.';

  @override
  String get coverDetails => 'Details & examples';

  @override
  String get coverClinicEvent => 'Unexpected clinic visit';

  @override
  String get coverCarEvent => 'Car breakdown';

  @override
  String get coverMonthlyCost => 'Monthly cost';

  @override
  String get coverStart =>
      'Choose before you end the month. Your selection renews each month until you change it. You pay the premium even in a quiet month.';

  @override
  String get coverHealthOnly =>
      'Only the unexpected clinic visit counts. Shop purchases and routine healthcare are excluded.';

  @override
  String get coverVehicleOnly =>
      'Covers the car breakdown event, whichever repair you choose. Excludes instalments and other transport costs. Ends when you sell your last car.';

  @override
  String get coverNeedCar => 'Available when your household owns a car.';

  @override
  String coverRate(String rate, String limit) {
    return 'Pays $rate% up to $limit per event';
  }

  @override
  String coverExample(String bill, String share) {
    return 'If the bill is $bill, you pay $share plus the premium.';
  }

  @override
  String get coverForecast => 'Monthly net before an event';

  @override
  String get coverConfirm => 'Save selection';

  @override
  String get coverGame =>
      'Ringgit Savvy sets the premiums, coverage percentages and payout limits for this simulation. No insurer supplied these figures.';

  @override
  String get coverBill => 'Original bill';

  @override
  String get coverPaid => 'Insurance paid';

  @override
  String get coverShare => 'Your share';

  @override
  String get coverNone =>
      'No covered bill this month. Your premium still applies.';

  @override
  String get coverUninsured =>
      'You paid the full bill. Compare optional cover in Assets for future months.';

  @override
  String coverBefore(String bill, String paid) {
    return 'Bill $bill · Insurance pays $paid';
  }

  @override
  String coverChoice(String amount) {
    return 'You pay $amount';
  }

  @override
  String get coachWages => 'Find your take-home pay';

  @override
  String get coachSlip =>
      'Tap the payslip under your bank balance. Compare gross wages with available income, then close it. Use available income for your budget.';

  @override
  String get coachCoverTitle => 'Is cover worth the cost?';

  @override
  String get coachCover =>
      'Open Insurance and try medical cover. Watch the monthly net change. Save your choice or close to continue.';

  @override
  String get questMenuTitle => 'Compare restaurant bills';

  @override
  String get questMenuHint =>
      'Open a dish at each of two different restaurants. Compare the final prices, including charges.';

  @override
  String get questWagesTitle => 'Read your payslip';

  @override
  String get questWagesHint =>
      'Open your payslip on Home to check how much of your wages you can spend.';

  @override
  String get questCoverTitle => 'What will the clinic cost?';

  @override
  String get questCoverHint =>
      'Practise adding the premium to your share of a medical bill.';

  @override
  String get questCoverQ =>
      'A clinic visit costs RM200. Your plan pays 80% and costs RM30 a month. How much do you spend this month including the premium?';

  @override
  String get questCoverWhy =>
      'The plan pays RM160. You pay RM40 for the visit and RM30 for the premium. In a quiet month you still pay RM30.';

  @override
  String get recapDining => 'Restaurant charges included in spending';

  @override
  String get coverCompare => 'With this selection';

  @override
  String get coverNoPlan => 'Without cover';

  @override
  String get coverSpend => 'After purchases, loans and premiums';

  @override
  String get glossSstTitle => 'SST / Service tax';

  @override
  String get glossSstMeaning =>
      'Service tax is a tax on certain services. A restaurant’s service charge is a separate fee.';

  @override
  String get glossSstGame =>
      'Ayam Express adds 6% tax. Dapur Seri also adds a 10% fee. Both use the menu price. Compare the final price on each card.';

  @override
  String get glossPcbTitle => 'PCB / Monthly tax deduction';

  @override
  String get glossPcbMeaning =>
      'An employer deducts estimated income tax from wages each month.';

  @override
  String get glossPcbGame =>
      'The game combines job earnings for the estimate and excludes allowances. Open your payslip on Home to see the calculation.';

  @override
  String get glossSocsoTitle => 'SOCSO / PERKESO';

  @override
  String get glossSocsoMeaning =>
      'Social security contributions help protect workers against employment injuries and invalidity.';

  @override
  String get glossSocsoGame =>
      'Your payslip shows the employee contribution. Optional clinic cover in Assets is separate.';

  @override
  String get glossEisTitle => 'EIS / Employment Insurance System';

  @override
  String get glossEisMeaning =>
      'Employment insurance supports eligible workers who lose their jobs.';

  @override
  String get glossEisGame =>
      'The payslip includes the contribution. Losing a job in the game does not trigger an EIS payout.';

  @override
  String get glossInsuranceTitle => 'Insurance and premiums';

  @override
  String get glossInsuranceMeaning =>
      'A premium is the price of cover. The policy pays part of an eligible bill up to a limit. You pay the rest.';

  @override
  String get glossInsuranceGame =>
      'Compare the monthly premium with your share of a surprise bill in Assets. Cover renews until you change it. No bill means no payout. Ringgit Savvy uses fictional insurance rates for budgeting practice.';

  @override
  String get workMonth => 'Month';

  @override
  String get workLoadLabel => 'Workload';

  @override
  String get workLimit => 'You already have two active commitments.';

  @override
  String get workStudyLimit =>
      'Leave your side job before starting or resuming studies.';

  @override
  String get cloudSaveConflict =>
      'A newer save exists. Reload to use the cloud version. Unsynced changes will be lost.';

  @override
  String get accountChangedLoading => 'Account changed while loading.';

  @override
  String get historyUnavailable => 'History is unavailable.';
}

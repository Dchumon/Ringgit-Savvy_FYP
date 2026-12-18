import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ms.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ms')
  ];

  /// No description provided for @setupCharacter.
  ///
  /// In en, this message translates to:
  /// **'Create your character'**
  String get setupCharacter;

  /// No description provided for @setupBadge.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get setupBadge;

  /// No description provided for @setupLower.
  ///
  /// In en, this message translates to:
  /// **'Lower income'**
  String get setupLower;

  /// No description provided for @setupMiddle.
  ///
  /// In en, this message translates to:
  /// **'Middle income'**
  String get setupMiddle;

  /// No description provided for @setupHigher.
  ///
  /// In en, this message translates to:
  /// **'Higher income'**
  String get setupHigher;

  /// No description provided for @setupPayNote.
  ///
  /// In en, this message translates to:
  /// **'Your job determines your salary.'**
  String get setupPayNote;

  /// No description provided for @setupPolish.
  ///
  /// In en, this message translates to:
  /// **'Household setup'**
  String get setupPolish;

  /// No description provided for @setupRelease.
  ///
  /// In en, this message translates to:
  /// **'Choose a starting mode, set your avatar and age together in custom setup, and edit your choices from the review.'**
  String get setupRelease;

  /// No description provided for @youthRules.
  ///
  /// In en, this message translates to:
  /// **'Stay within your allowance (30). Save 20% for up to 25. Solve the Shop lesson (25). Complete two other learning quests (10 each).'**
  String get youthRules;

  /// No description provided for @youthDecision.
  ///
  /// In en, this message translates to:
  /// **'Shop decision'**
  String get youthDecision;

  /// No description provided for @youthLearn.
  ///
  /// In en, this message translates to:
  /// **'Learning quests'**
  String get youthLearn;

  /// No description provided for @youthSave.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get youthSave;

  /// No description provided for @insightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial insights'**
  String get insightsTitle;

  /// No description provided for @insightsRecovered.
  ///
  /// In en, this message translates to:
  /// **'You returned to a surplus after last month’s shortfall.'**
  String get insightsRecovered;

  /// No description provided for @insightsRun.
  ///
  /// In en, this message translates to:
  /// **'Three months in a row ended in deficit. Review recurring costs before adding another bill.'**
  String get insightsRun;

  /// No description provided for @insightsNeeds.
  ///
  /// In en, this message translates to:
  /// **'Some essentials went uncovered. Set aside those amounts before optional purchases.'**
  String get insightsNeeds;

  /// No description provided for @insightsLesson.
  ///
  /// In en, this message translates to:
  /// **'Try the Shop lesson next month. You can earn decision points without buying anything.'**
  String get insightsLesson;

  /// No description provided for @insightsFlat.
  ///
  /// In en, this message translates to:
  /// **'You broke even. Try leaving a small buffer for surprises.'**
  String get insightsFlat;

  /// No description provided for @insightsDebt.
  ///
  /// In en, this message translates to:
  /// **'Loan repayments used {value}% of available income. Check the monthly plan before borrowing again.'**
  String insightsDebt(String value);

  /// No description provided for @insightsDining.
  ///
  /// In en, this message translates to:
  /// **'Dining used {value}% of available income. Compare meal prices including charges.'**
  String insightsDining(String value);

  /// No description provided for @insightsSaved.
  ///
  /// In en, this message translates to:
  /// **'You kept {value}% of available income this month.'**
  String insightsSaved(String value);

  /// No description provided for @insightsGap.
  ///
  /// In en, this message translates to:
  /// **'This month’s shortfall was {value}. Review your largest expense before next month.'**
  String insightsGap(String value);

  /// No description provided for @insightsRelease.
  ///
  /// In en, this message translates to:
  /// **'Student budgets and monthly feedback'**
  String get insightsRelease;

  /// No description provided for @insightsReleaseBody.
  ///
  /// In en, this message translates to:
  /// **'Earn Budget Score points through Shop lessons and learning quests before age 18. Review personalised tips after each month.'**
  String get insightsReleaseBody;

  /// No description provided for @headphonesLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Save for headphones'**
  String get headphonesLessonTitle;

  /// No description provided for @headphonesQuestion.
  ///
  /// In en, this message translates to:
  /// **'You need RM150 for headphones in three months. How much should you save each month?'**
  String get headphonesQuestion;

  /// No description provided for @headphonesAnswer.
  ///
  /// In en, this message translates to:
  /// **'Three deposits of RM50 reach RM150.'**
  String get headphonesAnswer;

  /// No description provided for @repairLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Repair or replace?'**
  String get repairLessonTitle;

  /// No description provided for @repairQuestion.
  ///
  /// In en, this message translates to:
  /// **'A RM90 repair and a RM360 replacement both keep your phone working for a year. Which costs less?'**
  String get repairQuestion;

  /// No description provided for @repairAnswer.
  ///
  /// In en, this message translates to:
  /// **'Repairing saves RM270 for the same year of use.'**
  String get repairAnswer;

  /// No description provided for @tripLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'An unexpected school trip'**
  String get tripLessonTitle;

  /// No description provided for @tripQuestion.
  ///
  /// In en, this message translates to:
  /// **'You have RM80 left. A school trip costs RM35 and lunch costs RM25. How much can you still spend?'**
  String get tripQuestion;

  /// No description provided for @tripAnswer.
  ///
  /// In en, this message translates to:
  /// **'Reserve both costs first. RM80 minus RM60 leaves RM20.'**
  String get tripAnswer;

  /// No description provided for @weeklyLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan four weeks'**
  String get weeklyLessonTitle;

  /// No description provided for @weeklyQuestion.
  ///
  /// In en, this message translates to:
  /// **'From RM100, save RM20 first. What weekly limit will last four weeks?'**
  String get weeklyQuestion;

  /// No description provided for @weeklyAnswer.
  ///
  /// In en, this message translates to:
  /// **'Divide the remaining RM80 by four to get RM20 per week.'**
  String get weeklyAnswer;

  /// No description provided for @bankService.
  ///
  /// In en, this message translates to:
  /// **'Banking services'**
  String get bankService;

  /// No description provided for @bankSave.
  ///
  /// In en, this message translates to:
  /// **'Savings account'**
  String get bankSave;

  /// No description provided for @bankDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get bankDeposit;

  /// No description provided for @bankWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get bankWithdraw;

  /// No description provided for @bankInterest.
  ///
  /// In en, this message translates to:
  /// **'Savings interest'**
  String get bankInterest;

  /// No description provided for @bankCovered.
  ///
  /// In en, this message translates to:
  /// **'Savings covered {amount} of the shortfall.'**
  String bankCovered(String amount);

  /// No description provided for @bankRules.
  ///
  /// In en, this message translates to:
  /// **'Simulated 2% per year. Each month, savings earn 2% ÷ 12 before any shortfall is covered automatically. Transfers are free.'**
  String get bankRules;

  /// No description provided for @bankAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount (RM)'**
  String get bankAmount;

  /// No description provided for @bankMinimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum deposit RM 10'**
  String get bankMinimum;

  /// No description provided for @bankLimit.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount within the available balance.'**
  String get bankLimit;

  /// No description provided for @bankDone.
  ///
  /// In en, this message translates to:
  /// **'Transferred {amount}'**
  String bankDone(String amount);

  /// No description provided for @bankAfter.
  ///
  /// In en, this message translates to:
  /// **'Savings after transfer'**
  String get bankAfter;

  /// No description provided for @bankCash.
  ///
  /// In en, this message translates to:
  /// **'Spending balance'**
  String get bankCash;

  /// No description provided for @bankExpected.
  ///
  /// In en, this message translates to:
  /// **'Interest at month-end'**
  String get bankExpected;

  /// No description provided for @bankLoans.
  ///
  /// In en, this message translates to:
  /// **'Compare offers, review repayments or settle early.'**
  String get bankLoans;

  /// No description provided for @bankRelease.
  ///
  /// In en, this message translates to:
  /// **'Bank Seri Makmur'**
  String get bankRelease;

  /// No description provided for @bankNew.
  ///
  /// In en, this message translates to:
  /// **'Visit the bank on Shopping Street to manage savings and loans.'**
  String get bankNew;

  /// No description provided for @bankAtm.
  ///
  /// In en, this message translates to:
  /// **'Savings ATM'**
  String get bankAtm;

  /// No description provided for @bankRetry.
  ///
  /// In en, this message translates to:
  /// **'Balance changed. Check the amount and try again.'**
  String get bankRetry;

  /// No description provided for @centreTitle.
  ///
  /// In en, this message translates to:
  /// **'Help Centre'**
  String get centreTitle;

  /// No description provided for @centreWelcome.
  ///
  /// In en, this message translates to:
  /// **'Your first month'**
  String get centreWelcome;

  /// No description provided for @centreIntro.
  ///
  /// In en, this message translates to:
  /// **'Practise a month or look up a financial term.'**
  String get centreIntro;

  /// No description provided for @centreStart.
  ///
  /// In en, this message translates to:
  /// **'Quick start'**
  String get centreStart;

  /// No description provided for @centreExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore game features'**
  String get centreExplore;

  /// No description provided for @centreFaq.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get centreFaq;

  /// No description provided for @centrePlan.
  ///
  /// In en, this message translates to:
  /// **'Plan your month'**
  String get centrePlan;

  /// No description provided for @centrePlanTip.
  ///
  /// In en, this message translates to:
  /// **'Tap your balance on Home to see what will be left after bills.'**
  String get centrePlanTip;

  /// No description provided for @centreBuy.
  ///
  /// In en, this message translates to:
  /// **'Make purchases'**
  String get centreBuy;

  /// No description provided for @centreBuyTip.
  ///
  /// In en, this message translates to:
  /// **'Check essential targets in Spending before you shop for extras.'**
  String get centreBuyTip;

  /// No description provided for @centreQuest.
  ///
  /// In en, this message translates to:
  /// **'Complete quests'**
  String get centreQuest;

  /// No description provided for @centreQuestTip.
  ///
  /// In en, this message translates to:
  /// **'Open Quests to see your goals. Try a price comparison for XP.'**
  String get centreQuestTip;

  /// No description provided for @centreEnd.
  ///
  /// In en, this message translates to:
  /// **'End the month'**
  String get centreEnd;

  /// No description provided for @centreEndTip.
  ///
  /// In en, this message translates to:
  /// **'Pay any utility bill, then end the month on Home. Compare the costs of event choices.'**
  String get centreEndTip;

  /// No description provided for @centreScore.
  ///
  /// In en, this message translates to:
  /// **'Read your score'**
  String get centreScore;

  /// No description provided for @centreScoreTip.
  ///
  /// In en, this message translates to:
  /// **'Check the recap for missed goals and tips for next month.'**
  String get centreScoreTip;

  /// No description provided for @centreGrow.
  ///
  /// In en, this message translates to:
  /// **'Level up'**
  String get centreGrow;

  /// No description provided for @centreGrowTip.
  ///
  /// In en, this message translates to:
  /// **'Every 500 XP earns a level. Tap your level on Home to track progress.'**
  String get centreGrowTip;

  /// No description provided for @centreBank.
  ///
  /// In en, this message translates to:
  /// **'Banking and loans'**
  String get centreBank;

  /// No description provided for @centreBankTip.
  ///
  /// In en, this message translates to:
  /// **'Open Bank Seri Makmur in Shop to deposit or withdraw savings. From age 18, compare personal loans there. You can have one at a time. Repayments start next month.'**
  String get centreBankTip;

  /// No description provided for @centreStudy.
  ///
  /// In en, this message translates to:
  /// **'Education and PTPTN'**
  String get centreStudy;

  /// No description provided for @centreStudyTip.
  ///
  /// In en, this message translates to:
  /// **'Open Education on Home to compare courses, fees and funding. A degree requires Foundation, A-Levels or a diploma. PTPTN is a loan you must repay even if you withdraw.'**
  String get centreStudyTip;

  /// No description provided for @centreWork.
  ///
  /// In en, this message translates to:
  /// **'Careers and promotions'**
  String get centreWork;

  /// No description provided for @centreWorkTip.
  ///
  /// In en, this message translates to:
  /// **'Open Career on Home to compare jobs. A salary stays fixed until you change jobs or accept a promotion. Review the new pay before accepting.'**
  String get centreWorkTip;

  /// No description provided for @centreHealth.
  ///
  /// In en, this message translates to:
  /// **'Household wellbeing'**
  String get centreHealth;

  /// No description provided for @centreHealthTip.
  ///
  /// In en, this message translates to:
  /// **'Tap the wellbeing meters on Home. Lower Stress is better. A shortfall can raise Stress, and sustained high Stress can reduce Health and Joy.'**
  String get centreHealthTip;

  /// No description provided for @centreHomes.
  ///
  /// In en, this message translates to:
  /// **'Housing and vehicles'**
  String get centreHomes;

  /// No description provided for @centreHomesTip.
  ///
  /// In en, this message translates to:
  /// **'From age 18, compare rent, full payment and instalments in Shop. Check monthly payments in Assets. Renting or owning a home adds utility bills.'**
  String get centreHomesTip;

  /// No description provided for @centreCover.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get centreCover;

  /// No description provided for @centreCoverTip.
  ///
  /// In en, this message translates to:
  /// **'Choose cover in Assets before ending the month. Medical cover helps with unexpected clinic visits and vehicle cover helps with breakdowns. Premiums apply even without a claim.'**
  String get centreCoverTip;

  /// No description provided for @centreTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel and airport'**
  String get centreTravel;

  /// No description provided for @centreTravelTip.
  ///
  /// In en, this message translates to:
  /// **'From age 18, visit Lapangan Terbang Seri Bayu in Shop. Compare destinations and cabin fares. To change your one return trip for the month, remove the booking in Spending first.'**
  String get centreTravelTip;

  /// No description provided for @centreReset.
  ///
  /// In en, this message translates to:
  /// **'Bankruptcy and restarting'**
  String get centreReset;

  /// No description provided for @centreResetTip.
  ///
  /// In en, this message translates to:
  /// **'Review your final results and spending history. Start again asks you to confirm before clearing this household. Your other household stays saved.'**
  String get centreResetTip;

  /// No description provided for @centreWhy.
  ///
  /// In en, this message translates to:
  /// **'Why did my Budget Score drop?'**
  String get centreWhy;

  /// No description provided for @centreWhyTip.
  ///
  /// In en, this message translates to:
  /// **'Check Spending for gaps in groceries, healthcare and utilities. Missing any required target keeps your score below 80. A deficit can also reduce your score.'**
  String get centreWhyTip;

  /// No description provided for @centreFired.
  ///
  /// In en, this message translates to:
  /// **'Why did I lose my job?'**
  String get centreFired;

  /// No description provided for @centreFiredTip.
  ///
  /// In en, this message translates to:
  /// **'Three consecutive Budget Scores below 35 trigger a warning. A fourth ends the job. Apply again from Home.'**
  String get centreFiredTip;

  /// No description provided for @centreCombine.
  ///
  /// In en, this message translates to:
  /// **'Can I study while working?'**
  String get centreCombine;

  /// No description provided for @centreCombineTip.
  ///
  /// In en, this message translates to:
  /// **'Yes. Studying while working adds 2 Stress per month. A full-time job plus a second job adds 4. You can combine up to two commitments.'**
  String get centreCombineTip;

  /// No description provided for @centreEmpty.
  ///
  /// In en, this message translates to:
  /// **'What happens if I run out of money?'**
  String get centreEmpty;

  /// No description provided for @centreEmptyTip.
  ///
  /// In en, this message translates to:
  /// **'At month-end, savings automatically cover a negative spending balance where possible. A balance of RM 0 is safe. If it stays below zero after savings, the run ends.'**
  String get centreEmptyTip;

  /// No description provided for @centreInterest.
  ///
  /// In en, this message translates to:
  /// **'How does savings interest work?'**
  String get centreInterest;

  /// No description provided for @centreInterestTip.
  ///
  /// In en, this message translates to:
  /// **'The game credits 2% per year divided by 12 each month. RM 600 earns RM 1 in the first month. Leave it in savings and the next calculation uses RM 601.'**
  String get centreInterestTip;

  /// No description provided for @centreData.
  ///
  /// In en, this message translates to:
  /// **'Household tiers and data sources'**
  String get centreData;

  /// No description provided for @centreRelease.
  ///
  /// In en, this message translates to:
  /// **'Replay the tutorial, browse six steps and find answers by topic.'**
  String get centreRelease;

  /// No description provided for @releaseTitle.
  ///
  /// In en, this message translates to:
  /// **'What’s new'**
  String get releaseTitle;

  /// No description provided for @releaseLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get releaseLatest;

  /// No description provided for @releaseVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get releaseVersion;

  /// No description provided for @releaseDate.
  ///
  /// In en, this message translates to:
  /// **'17 December 2026'**
  String get releaseDate;

  /// No description provided for @releaseAll.
  ///
  /// In en, this message translates to:
  /// **'View all updates'**
  String get releaseAll;

  /// No description provided for @releaseDismiss.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get releaseDismiss;

  /// No description provided for @releaseOlder.
  ///
  /// In en, this message translates to:
  /// **'Previous updates'**
  String get releaseOlder;

  /// No description provided for @archiveMoney.
  ///
  /// In en, this message translates to:
  /// **'Dining, payslips and insurance'**
  String get archiveMoney;

  /// No description provided for @archiveHousehold.
  ///
  /// In en, this message translates to:
  /// **'Household setup and budgeting'**
  String get archiveHousehold;

  /// No description provided for @archiveHome.
  ///
  /// In en, this message translates to:
  /// **'Home and avatars'**
  String get archiveHome;

  /// No description provided for @archiveTown.
  ///
  /// In en, this message translates to:
  /// **'Shops and life events'**
  String get archiveTown;

  /// No description provided for @releaseArchive.
  ///
  /// In en, this message translates to:
  /// **'Update archive'**
  String get releaseArchive;

  /// No description provided for @releaseRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent updates'**
  String get releaseRecent;

  /// No description provided for @releaseStability.
  ///
  /// In en, this message translates to:
  /// **'Cloud saves and screen layouts'**
  String get releaseStability;

  /// No description provided for @releaseStabilityBody.
  ///
  /// In en, this message translates to:
  /// **'The game warns you when another session has a newer save. Home scores fit smaller screens, and spending and history are easier to read on desktop.'**
  String get releaseStabilityBody;

  /// No description provided for @releaseLessons.
  ///
  /// In en, this message translates to:
  /// **'Everyday money decisions'**
  String get releaseLessons;

  /// No description provided for @releaseLessonsBody.
  ///
  /// In en, this message translates to:
  /// **'Try insurance in the tutorial. New quests let you compare restaurant bills, read a payslip and work out your share of a clinic bill.'**
  String get releaseLessonsBody;

  /// No description provided for @releaseCover.
  ///
  /// In en, this message translates to:
  /// **'Optional insurance'**
  String get releaseCover;

  /// No description provided for @releaseCoverBody.
  ///
  /// In en, this message translates to:
  /// **'Compare your budget with and without medical or vehicle cover in Assets. Premiums apply every month, even without a claim.'**
  String get releaseCoverBody;

  /// No description provided for @releasePayslipBody.
  ///
  /// In en, this message translates to:
  /// **'Tap your income on Home to see deductions. Your budget and savings quests use take-home pay.'**
  String get releasePayslipBody;

  /// No description provided for @releaseDining.
  ///
  /// In en, this message translates to:
  /// **'Restaurants and receipts'**
  String get releaseDining;

  /// No description provided for @releaseDiningBody.
  ///
  /// In en, this message translates to:
  /// **'Compare final prices at Warung Sudut Kita, Ayam Express and Dapur Seri. Receipts show any service charge and service tax separately.'**
  String get releaseDiningBody;

  /// No description provided for @releasePerformance.
  ///
  /// In en, this message translates to:
  /// **'Smoother browsing'**
  String get releasePerformance;

  /// No description provided for @releasePerformanceBody.
  ///
  /// In en, this message translates to:
  /// **'Home draws the street separately from the moving sky. The basket loads smaller product images.'**
  String get releasePerformanceBody;

  /// No description provided for @releaseSetup.
  ///
  /// In en, this message translates to:
  /// **'Household review'**
  String get releaseSetup;

  /// No description provided for @releaseSetupBody.
  ///
  /// In en, this message translates to:
  /// **'Check income, essential costs, tuition and what’s left for your first month before you start. Change your avatar without rerolling your household.'**
  String get releaseSetupBody;

  /// No description provided for @releaseBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget Score and Stress'**
  String get releaseBudget;

  /// No description provided for @releaseBudgetBody.
  ///
  /// In en, this message translates to:
  /// **'Cover all essentials to score 80 or higher. Missing essentials or running a monthly deficit raises Stress.'**
  String get releaseBudgetBody;

  /// No description provided for @releaseMood.
  ///
  /// In en, this message translates to:
  /// **'Avatar expressions'**
  String get releaseMood;

  /// No description provided for @releaseMoodBody.
  ///
  /// In en, this message translates to:
  /// **'Your avatar reacts to household wellbeing. Tap the meters on Home for a mood update and a tip.'**
  String get releaseMoodBody;

  /// No description provided for @releaseScene.
  ///
  /// In en, this message translates to:
  /// **'Your home and car'**
  String get releaseScene;

  /// No description provided for @releaseSceneBody.
  ///
  /// In en, this message translates to:
  /// **'See your current home and most recently acquired car on Home. Switch between daytime, sunset and night views.'**
  String get releaseSceneBody;

  /// No description provided for @releaseShops.
  ///
  /// In en, this message translates to:
  /// **'Shopping street and checkout'**
  String get releaseShops;

  /// No description provided for @releaseShopsBody.
  ///
  /// In en, this message translates to:
  /// **'Explore Malaysian storefronts, compare two products side by side and try cheaper swaps for rice or a school backpack before paying.'**
  String get releaseShopsBody;

  /// No description provided for @releaseChoices.
  ///
  /// In en, this message translates to:
  /// **'Shopping and life events'**
  String get releaseChoices;

  /// No description provided for @releaseChoicesBody.
  ///
  /// In en, this message translates to:
  /// **'Visit Bengkel Maju, Kedai Kitar and Ria Arena. Check how choices such as postponing a repair can affect next month’s budget.'**
  String get releaseChoicesBody;

  /// No description provided for @releaseQuests.
  ///
  /// In en, this message translates to:
  /// **'Quests and achievements'**
  String get releaseQuests;

  /// No description provided for @releaseQuestsBody.
  ///
  /// In en, this message translates to:
  /// **'Take on five different quests each month and earn bonus XP for eight milestones. Replay the practice month to compare your decisions.'**
  String get releaseQuestsBody;

  /// No description provided for @releaseNew.
  ///
  /// In en, this message translates to:
  /// **'New feature'**
  String get releaseNew;

  /// No description provided for @releaseDesign.
  ///
  /// In en, this message translates to:
  /// **'UI improvement'**
  String get releaseDesign;

  /// No description provided for @releaseBalance.
  ///
  /// In en, this message translates to:
  /// **'Gameplay balance'**
  String get releaseBalance;

  /// No description provided for @releaseFix.
  ///
  /// In en, this message translates to:
  /// **'Fix'**
  String get releaseFix;

  /// No description provided for @releaseHistory.
  ///
  /// In en, this message translates to:
  /// **'Update history'**
  String get releaseHistory;

  /// No description provided for @releaseHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Revisit release notes anytime in Settings.'**
  String get releaseHistoryBody;

  /// No description provided for @releaseStudy.
  ///
  /// In en, this message translates to:
  /// **'Study after job loss'**
  String get releaseStudy;

  /// No description provided for @releaseStudyBody.
  ///
  /// In en, this message translates to:
  /// **'Start or resume studies while looking for work.'**
  String get releaseStudyBody;

  /// No description provided for @releaseAirport.
  ///
  /// In en, this message translates to:
  /// **'Seri Bayu Airport'**
  String get releaseAirport;

  /// No description provided for @releaseAirportBody.
  ///
  /// In en, this message translates to:
  /// **'Compare return fares across three cabin classes.'**
  String get releaseAirportBody;

  /// No description provided for @releaseLoans.
  ///
  /// In en, this message translates to:
  /// **'Loan dashboard'**
  String get releaseLoans;

  /// No description provided for @releaseLoansBody.
  ///
  /// In en, this message translates to:
  /// **'See what’s due this month and track repayment progress.'**
  String get releaseLoansBody;

  /// No description provided for @releaseStress.
  ///
  /// In en, this message translates to:
  /// **'Studying alone adds no extra Stress. Working while studying adds 2 Stress per month.'**
  String get releaseStress;

  /// No description provided for @releasePaths.
  ///
  /// In en, this message translates to:
  /// **'Education and careers'**
  String get releasePaths;

  /// No description provided for @releasePathsBody.
  ///
  /// In en, this message translates to:
  /// **'Compare tuition by field and see which roles your qualification can unlock.'**
  String get releasePathsBody;

  /// No description provided for @releasePrices.
  ///
  /// In en, this message translates to:
  /// **'Price challenges'**
  String get releasePrices;

  /// No description provided for @releasePricesBody.
  ///
  /// In en, this message translates to:
  /// **'Compare everyday costs in rotating monthly quests.'**
  String get releasePricesBody;

  /// No description provided for @airTitle.
  ///
  /// In en, this message translates to:
  /// **'Lapangan Terbang Seri Bayu'**
  String get airTitle;

  /// No description provided for @airService.
  ///
  /// In en, this message translates to:
  /// **'Services · Flights'**
  String get airService;

  /// No description provided for @airHero.
  ///
  /// In en, this message translates to:
  /// **'Where to next?'**
  String get airHero;

  /// No description provided for @airFrom.
  ///
  /// In en, this message translates to:
  /// **'Return flights from Kuala Lumpur'**
  String get airFrom;

  /// No description provided for @airWhere.
  ///
  /// In en, this message translates to:
  /// **'Choose a destination'**
  String get airWhere;

  /// No description provided for @airSeat.
  ///
  /// In en, this message translates to:
  /// **'Choose a cabin'**
  String get airSeat;

  /// No description provided for @airUnit.
  ///
  /// In en, this message translates to:
  /// **'Return fare per person'**
  String get airUnit;

  /// No description provided for @airPeople.
  ///
  /// In en, this message translates to:
  /// **'Travellers'**
  String get airPeople;

  /// No description provided for @airEconomy.
  ///
  /// In en, this message translates to:
  /// **'Economy'**
  String get airEconomy;

  /// No description provided for @airBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get airBusiness;

  /// No description provided for @airFirst.
  ///
  /// In en, this message translates to:
  /// **'First Class'**
  String get airFirst;

  /// No description provided for @airBag.
  ///
  /// In en, this message translates to:
  /// **'7 kg cabin bag'**
  String get airBag;

  /// No description provided for @airLeg.
  ///
  /// In en, this message translates to:
  /// **'Extra legroom'**
  String get airLeg;

  /// No description provided for @airSuite.
  ///
  /// In en, this message translates to:
  /// **'Private suite'**
  String get airSuite;

  /// No description provided for @airTrip.
  ///
  /// In en, this message translates to:
  /// **'Your trip'**
  String get airTrip;

  /// No description provided for @airReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get airReturn;

  /// No description provided for @airAvailable.
  ///
  /// In en, this message translates to:
  /// **'After bills and essentials'**
  String get airAvailable;

  /// No description provided for @airCost.
  ///
  /// In en, this message translates to:
  /// **'Flight cost'**
  String get airCost;

  /// No description provided for @airRemaining.
  ///
  /// In en, this message translates to:
  /// **'Left this month'**
  String get airRemaining;

  /// No description provided for @airShort.
  ///
  /// In en, this message translates to:
  /// **'Monthly shortfall'**
  String get airShort;

  /// No description provided for @airReview.
  ///
  /// In en, this message translates to:
  /// **'Review flight'**
  String get airReview;

  /// No description provided for @airBook.
  ///
  /// In en, this message translates to:
  /// **'Confirm booking'**
  String get airBook;

  /// No description provided for @airBack.
  ///
  /// In en, this message translates to:
  /// **'Change flight'**
  String get airBack;

  /// No description provided for @airDebit.
  ///
  /// In en, this message translates to:
  /// **'Bank balance after booking'**
  String get airDebit;

  /// No description provided for @airBudget.
  ///
  /// In en, this message translates to:
  /// **'Estimate before unexpected events. Unpaid basket items are excluded.'**
  String get airBudget;

  /// No description provided for @airTiming.
  ///
  /// In en, this message translates to:
  /// **'At month-end'**
  String get airTiming;

  /// No description provided for @airWarning.
  ///
  /// In en, this message translates to:
  /// **'This trip leaves a shortfall after essentials. A deficit can increase Stress.'**
  String get airWarning;

  /// No description provided for @airNoCash.
  ///
  /// In en, this message translates to:
  /// **'Not enough bank balance for this payment.'**
  String get airNoCash;

  /// No description provided for @airSuccess.
  ///
  /// In en, this message translates to:
  /// **'Trip booked'**
  String get airSuccess;

  /// No description provided for @airRefund.
  ///
  /// In en, this message translates to:
  /// **'You can remove tickets in Spending before month-end.'**
  String get airRefund;

  /// No description provided for @airLimit.
  ///
  /// In en, this message translates to:
  /// **'One return trip per month. Remove the current booking in Spending to change it.'**
  String get airLimit;

  /// No description provided for @airAge.
  ///
  /// In en, this message translates to:
  /// **'Flight bookings open at age 18.'**
  String get airAge;

  /// No description provided for @airChanged.
  ///
  /// In en, this message translates to:
  /// **'Your monthly plan changed. Please review the fare again.'**
  String get airChanged;

  /// No description provided for @airCompareTitle.
  ///
  /// In en, this message translates to:
  /// **'Compare return fares'**
  String get airCompareTitle;

  /// No description provided for @airCompareDesc.
  ///
  /// In en, this message translates to:
  /// **'Review flights to two different destinations at Seri Bayu Airport. No booking needed.'**
  String get airCompareDesc;

  /// No description provided for @airBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave room for the journey'**
  String get airBudgetTitle;

  /// No description provided for @airBudgetDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose a return fare that leaves enough for food and local transport.'**
  String get airBudgetDesc;

  /// No description provided for @airQuiz.
  ///
  /// In en, this message translates to:
  /// **'You have RM 800 for a trip and need RM 180 for food and local transport. Which return fare fits?'**
  String get airQuiz;

  /// No description provided for @airWhy.
  ///
  /// In en, this message translates to:
  /// **'You can spend up to RM 620 on flights. The RM 240 fare leaves RM 380 after food and transport.'**
  String get airWhy;

  /// No description provided for @airOpen.
  ///
  /// In en, this message translates to:
  /// **'Open airport'**
  String get airOpen;

  /// No description provided for @airDone.
  ///
  /// In en, this message translates to:
  /// **'Back to Shop'**
  String get airDone;

  /// No description provided for @airWallet.
  ///
  /// In en, this message translates to:
  /// **'Bank balance'**
  String get airWallet;

  /// No description provided for @airManage.
  ///
  /// In en, this message translates to:
  /// **'View tickets'**
  String get airManage;

  /// No description provided for @airOne.
  ///
  /// In en, this message translates to:
  /// **'1 traveller'**
  String get airOne;

  /// No description provided for @airCount.
  ///
  /// In en, this message translates to:
  /// **'{count} travellers'**
  String airCount(int count);

  /// No description provided for @airFlight.
  ///
  /// In en, this message translates to:
  /// **'Flight'**
  String get airFlight;

  /// No description provided for @airReviewOnly.
  ///
  /// In en, this message translates to:
  /// **'Compare fares for free. You only pay when you confirm.'**
  String get airReviewOnly;

  /// No description provided for @studySeeking.
  ///
  /// In en, this message translates to:
  /// **'You can study while looking for work. Budget for tuition without a salary or student allowance. You can take part-time shifts in Career.'**
  String get studySeeking;

  /// No description provided for @studyEmployerLocked.
  ///
  /// In en, this message translates to:
  /// **'Employer support requires a full-time job at enrolment.'**
  String get studyEmployerLocked;

  /// No description provided for @studySelfPay.
  ///
  /// In en, this message translates to:
  /// **'No funding is available for this course without employer support.'**
  String get studySelfPay;

  /// No description provided for @studyShiftsOnly.
  ///
  /// In en, this message translates to:
  /// **'You keep your part-time pay. No student allowance is added.'**
  String get studyShiftsOnly;

  /// No description provided for @studySeekingStress.
  ///
  /// In en, this message translates to:
  /// **'Study alone adds no Stress. Working while studying adds 2 Stress per month.'**
  String get studySeekingStress;

  /// No description provided for @studyJobLimit.
  ///
  /// In en, this message translates to:
  /// **'Pause your studies or leave your part-time job before applying for full-time work.'**
  String get studyJobLimit;

  /// No description provided for @studyPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your studies'**
  String get studyPlanTitle;

  /// No description provided for @studyChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose your programme'**
  String get studyChoose;

  /// No description provided for @studyEntry.
  ///
  /// In en, this message translates to:
  /// **'Entry requirements'**
  String get studyEntry;

  /// No description provided for @studyFundingTitle.
  ///
  /// In en, this message translates to:
  /// **'How will you pay?'**
  String get studyFundingTitle;

  /// No description provided for @studyToFunding.
  ///
  /// In en, this message translates to:
  /// **'Choose funding'**
  String get studyToFunding;

  /// No description provided for @studyOther.
  ///
  /// In en, this message translates to:
  /// **'Other funding options'**
  String get studyOther;

  /// No description provided for @studyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable funding'**
  String get studyUnavailable;

  /// No description provided for @studyFullFee.
  ///
  /// In en, this message translates to:
  /// **'Monthly tuition'**
  String get studyFullFee;

  /// No description provided for @studyDue.
  ///
  /// In en, this message translates to:
  /// **'First payment'**
  String get studyDue;

  /// No description provided for @studyNoSupport.
  ///
  /// In en, this message translates to:
  /// **'Without funding'**
  String get studyNoSupport;

  /// No description provided for @studyRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund next month'**
  String get studyRefund;

  /// No description provided for @studyEmployer.
  ///
  /// In en, this message translates to:
  /// **'Employer pays'**
  String get studyEmployer;

  /// No description provided for @studySavings.
  ///
  /// In en, this message translates to:
  /// **'From KWSP'**
  String get studySavings;

  /// No description provided for @studyOptional.
  ///
  /// In en, this message translates to:
  /// **'All requests are optional.'**
  String get studyOptional;

  /// No description provided for @studyWork.
  ///
  /// In en, this message translates to:
  /// **'Keep your salary'**
  String get studyWork;

  /// No description provided for @studyLoanNote.
  ///
  /// In en, this message translates to:
  /// **'PTPTN adds to your debt.'**
  String get studyLoanNote;

  /// No description provided for @priceQuestbreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast on a budget'**
  String get priceQuestbreakfast;

  /// No description provided for @priceHintbreakfast.
  ///
  /// In en, this message translates to:
  /// **'Compare nasi lemak and roti canai.'**
  String get priceHintbreakfast;

  /// No description provided for @priceQuestfares.
  ///
  /// In en, this message translates to:
  /// **'Cheapest commute'**
  String get priceQuestfares;

  /// No description provided for @priceHintfares.
  ///
  /// In en, this message translates to:
  /// **'Compare two fares for the bus, train or ride-hailing.'**
  String get priceHintfares;

  /// No description provided for @priceQuestdrinks.
  ///
  /// In en, this message translates to:
  /// **'Better value drinks'**
  String get priceQuestdrinks;

  /// No description provided for @priceHintdrinks.
  ///
  /// In en, this message translates to:
  /// **'Compare two drinks from teh tarik, bubble tea and lemon tea.'**
  String get priceHintdrinks;

  /// No description provided for @priceQuesthealth.
  ///
  /// In en, this message translates to:
  /// **'Affordable healthcare'**
  String get priceQuesthealth;

  /// No description provided for @priceHinthealth.
  ///
  /// In en, this message translates to:
  /// **'Compare a first aid kit and a thermometer.'**
  String get priceHinthealth;

  /// No description provided for @priceQuestdining.
  ///
  /// In en, this message translates to:
  /// **'Dining decisions'**
  String get priceQuestdining;

  /// No description provided for @priceHintdining.
  ///
  /// In en, this message translates to:
  /// **'Compare the final prices of a chicken burger and chicken chop at two restaurants.'**
  String get priceHintdining;

  /// No description provided for @priceQuestessentials.
  ///
  /// In en, this message translates to:
  /// **'Household essentials'**
  String get priceQuestessentials;

  /// No description provided for @priceHintessentials.
  ///
  /// In en, this message translates to:
  /// **'Check the prices of shampoo and body wash.'**
  String get priceHintessentials;

  /// No description provided for @priceQuestsnacks.
  ///
  /// In en, this message translates to:
  /// **'Snack smart'**
  String get priceQuestsnacks;

  /// No description provided for @priceHintsnacks.
  ///
  /// In en, this message translates to:
  /// **'Compare the prices of kuih and a fruit cup.'**
  String get priceHintsnacks;

  /// No description provided for @priceQuestdigital.
  ///
  /// In en, this message translates to:
  /// **'Digital subscriptions'**
  String get priceQuestdigital;

  /// No description provided for @priceHintdigital.
  ///
  /// In en, this message translates to:
  /// **'Compare two passes for music, video or digital books.'**
  String get priceHintdigital;

  /// No description provided for @priceQuestmeals.
  ///
  /// In en, this message translates to:
  /// **'Eating in or out'**
  String get priceQuestmeals;

  /// No description provided for @priceHintmeals.
  ///
  /// In en, this message translates to:
  /// **'Compare a pack of ten eggs with ready-made sandwiches.'**
  String get priceHintmeals;

  /// No description provided for @pathDiploma.
  ///
  /// In en, this message translates to:
  /// **'Diploma'**
  String get pathDiploma;

  /// No description provided for @pathDegree.
  ///
  /// In en, this message translates to:
  /// **'Degree'**
  String get pathDegree;

  /// No description provided for @pathWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get pathWork;

  /// No description provided for @pathEarning.
  ///
  /// In en, this message translates to:
  /// **'Start earning'**
  String get pathEarning;

  /// No description provided for @pathTotal.
  ///
  /// In en, this message translates to:
  /// **'Total fees'**
  String get pathTotal;

  /// No description provided for @pathMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly fee'**
  String get pathMonthly;

  /// No description provided for @pathOdds.
  ///
  /// In en, this message translates to:
  /// **'{percent}% chance'**
  String pathOdds(int percent);

  /// No description provided for @pathSupport.
  ///
  /// In en, this message translates to:
  /// **'Covers the remaining fees'**
  String get pathSupport;

  /// No description provided for @pathAward.
  ///
  /// In en, this message translates to:
  /// **'Covers half the fees'**
  String get pathAward;

  /// No description provided for @pathLoan.
  ///
  /// In en, this message translates to:
  /// **'Borrow up to the loan limit'**
  String get pathLoan;

  /// No description provided for @pathLoanNote.
  ///
  /// In en, this message translates to:
  /// **'Repay up to RM150 a month once you start work.'**
  String get pathLoanNote;

  /// No description provided for @pathRules.
  ///
  /// In en, this message translates to:
  /// **'Funding is decided when you enrol.'**
  String get pathRules;

  /// No description provided for @pathBudget.
  ///
  /// In en, this message translates to:
  /// **'Your first month'**
  String get pathBudget;

  /// No description provided for @pathAllowance.
  ///
  /// In en, this message translates to:
  /// **'Living allowance'**
  String get pathAllowance;

  /// No description provided for @pathShifts.
  ///
  /// In en, this message translates to:
  /// **'Part-time pay after deductions'**
  String get pathShifts;

  /// No description provided for @pathTuition.
  ///
  /// In en, this message translates to:
  /// **'Tuition you pay'**
  String get pathTuition;

  /// No description provided for @pathLoanDraw.
  ///
  /// In en, this message translates to:
  /// **'Added to PTPTN debt'**
  String get pathLoanDraw;

  /// No description provided for @pathBalance.
  ///
  /// In en, this message translates to:
  /// **'Left after tuition'**
  String get pathBalance;

  /// No description provided for @pathShort.
  ///
  /// In en, this message translates to:
  /// **'Tuition shortfall'**
  String get pathShort;

  /// No description provided for @pathConditional.
  ///
  /// In en, this message translates to:
  /// **'If all requests are approved'**
  String get pathConditional;

  /// No description provided for @pathWithout.
  ///
  /// In en, this message translates to:
  /// **'Left without funding'**
  String get pathWithout;

  /// No description provided for @pathBeforeLiving.
  ///
  /// In en, this message translates to:
  /// **'Before living costs'**
  String get pathBeforeLiving;

  /// No description provided for @pathEnrol.
  ///
  /// In en, this message translates to:
  /// **'Enrol now'**
  String get pathEnrol;

  /// No description provided for @pathJobHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a full-time career or start with part-time shifts.'**
  String get pathJobHint;

  /// No description provided for @pathStudyShift.
  ///
  /// In en, this message translates to:
  /// **'+2 Stress each month'**
  String get pathStudyShift;

  /// No description provided for @pathRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove shifts'**
  String get pathRemove;

  /// No description provided for @pathDetails.
  ///
  /// In en, this message translates to:
  /// **'How funding works'**
  String get pathDetails;

  /// No description provided for @eduFoundation.
  ///
  /// In en, this message translates to:
  /// **'Foundation'**
  String get eduFoundation;

  /// No description provided for @eduALevels.
  ///
  /// In en, this message translates to:
  /// **'A-Levels'**
  String get eduALevels;

  /// No description provided for @eduPreU.
  ///
  /// In en, this message translates to:
  /// **'Pre-university'**
  String get eduPreU;

  /// No description provided for @eduPreUShort.
  ///
  /// In en, this message translates to:
  /// **'Pre-U'**
  String get eduPreUShort;

  /// No description provided for @eduDiplomaCredit.
  ///
  /// In en, this message translates to:
  /// **'A degree in the same field takes 12 fewer months.'**
  String get eduDiplomaCredit;

  /// No description provided for @eduField.
  ///
  /// In en, this message translates to:
  /// **'Field of study'**
  String get eduField;

  /// No description provided for @eduBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business & Finance'**
  String get eduBusiness;

  /// No description provided for @eduTech.
  ///
  /// In en, this message translates to:
  /// **'Information Technology'**
  String get eduTech;

  /// No description provided for @eduScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get eduScience;

  /// No description provided for @eduEngineering.
  ///
  /// In en, this message translates to:
  /// **'Engineering'**
  String get eduEngineering;

  /// No description provided for @eduArts.
  ///
  /// In en, this message translates to:
  /// **'Arts & Communication'**
  String get eduArts;

  /// No description provided for @eduDegreeLocked.
  ///
  /// In en, this message translates to:
  /// **'Unlock a degree with Foundation, A-Levels or a diploma.'**
  String get eduDegreeLocked;

  /// No description provided for @eduTransfer.
  ///
  /// In en, this message translates to:
  /// **'12 months of credit applied. You pay for 24 months.'**
  String get eduTransfer;

  /// No description provided for @eduSwitchField.
  ///
  /// In en, this message translates to:
  /// **'A different field takes the full 36 months.'**
  String get eduSwitchField;

  /// No description provided for @eduLegacyField.
  ///
  /// In en, this message translates to:
  /// **'No diploma field on record. The full 36 months apply.'**
  String get eduLegacyField;

  /// No description provided for @eduALevelPrivate.
  ///
  /// In en, this message translates to:
  /// **'A-Levels are private only in this game.'**
  String get eduALevelPrivate;

  /// No description provided for @eduNoPreLoan.
  ///
  /// In en, this message translates to:
  /// **'In this game, only private Foundation students can request PTPTN before a diploma or degree.'**
  String get eduNoPreLoan;

  /// No description provided for @eduPreWorkAid.
  ///
  /// In en, this message translates to:
  /// **'Work-study funding for pre-university courses is limited to employer support.'**
  String get eduPreWorkAid;

  /// No description provided for @eduContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue studying or start work'**
  String get eduContinue;

  /// No description provided for @eduFieldSaved.
  ///
  /// In en, this message translates to:
  /// **'Qualification field'**
  String get eduFieldSaved;

  /// No description provided for @eduFundingLimit.
  ///
  /// In en, this message translates to:
  /// **'Monthly loan limit'**
  String get eduFundingLimit;

  /// No description provided for @careerAfter.
  ///
  /// In en, this message translates to:
  /// **'After graduation'**
  String get careerAfter;

  /// No description provided for @careerMatch.
  ///
  /// In en, this message translates to:
  /// **'Field match'**
  String get careerMatch;

  /// No description provided for @careerBonus.
  ///
  /// In en, this message translates to:
  /// **'Qualification'**
  String get careerBonus;

  /// No description provided for @careerBase.
  ///
  /// In en, this message translates to:
  /// **'Base hiring chance'**
  String get careerBase;

  /// No description provided for @careerMax.
  ///
  /// In en, this message translates to:
  /// **'With two correct answers'**
  String get careerMax;

  /// No description provided for @careerFuture.
  ///
  /// In en, this message translates to:
  /// **'Estimated monthly salaries at your current experience. Apply for a new role to change your pay.'**
  String get careerFuture;

  /// No description provided for @careerLeadRule.
  ///
  /// In en, this message translates to:
  /// **'Lead applications require 36 paid months in the matching career for the master’s shortcut.'**
  String get careerLeadRule;

  /// No description provided for @careerPre.
  ///
  /// In en, this message translates to:
  /// **'Unlocks diploma and degree study. No field bonus yet.'**
  String get careerPre;

  /// No description provided for @careerPoints.
  ///
  /// In en, this message translates to:
  /// **'Hiring bonus (percentage points)'**
  String get careerPoints;

  /// No description provided for @careerRole.
  ///
  /// In en, this message translates to:
  /// **'Eligible roles'**
  String get careerRole;

  /// No description provided for @careerWork.
  ///
  /// In en, this message translates to:
  /// **'Starting work'**
  String get careerWork;

  /// No description provided for @goalQuest.
  ///
  /// In en, this message translates to:
  /// **'Save for a school bag'**
  String get goalQuest;

  /// No description provided for @annualQuest.
  ///
  /// In en, this message translates to:
  /// **'Prepare for an annual bill'**
  String get annualQuest;

  /// No description provided for @goalQuiz.
  ///
  /// In en, this message translates to:
  /// **'A school bag costs RM60. You have RM15 and three months to save. How much each month?'**
  String get goalQuiz;

  /// No description provided for @goalFeedback.
  ///
  /// In en, this message translates to:
  /// **'Save RM15 for three months to cover the remaining RM45.'**
  String get goalFeedback;

  /// No description provided for @annualQuiz.
  ///
  /// In en, this message translates to:
  /// **'A RM360 bill is due in six months. How much should you set aside each month?'**
  String get annualQuiz;

  /// No description provided for @annualFeedback.
  ///
  /// In en, this message translates to:
  /// **'Six monthly savings of RM60 cover the full RM360 bill.'**
  String get annualFeedback;

  /// No description provided for @questNeedsIncome.
  ///
  /// In en, this message translates to:
  /// **'Monthly income is needed for this savings goal.'**
  String get questNeedsIncome;

  /// No description provided for @pantryStocked.
  ///
  /// In en, this message translates to:
  /// **'Kitchen stocked'**
  String get pantryStocked;

  /// No description provided for @pantryGap.
  ///
  /// In en, this message translates to:
  /// **'{amount} of pantry essentials left to cover.'**
  String pantryGap(String amount);

  /// No description provided for @afterOuting.
  ///
  /// In en, this message translates to:
  /// **'After this outing and essentials: {amount}'**
  String afterOuting(String amount);

  /// No description provided for @recapHeading.
  ///
  /// In en, this message translates to:
  /// **'Monthly recap'**
  String get recapHeading;

  /// No description provided for @recapEssentials.
  ///
  /// In en, this message translates to:
  /// **'Essentials still to cover'**
  String get recapEssentials;

  /// No description provided for @recapQuestCount.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} completed'**
  String recapQuestCount(String done, String total);

  /// No description provided for @streetTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopping street'**
  String get streetTitle;

  /// No description provided for @streetProperty.
  ///
  /// In en, this message translates to:
  /// **'Property & services'**
  String get streetProperty;

  /// No description provided for @streetLeisure.
  ///
  /// In en, this message translates to:
  /// **'Leisure & lifestyle'**
  String get streetLeisure;

  /// No description provided for @optionalIdea.
  ///
  /// In en, this message translates to:
  /// **'Shopping idea · Optional'**
  String get optionalIdea;

  /// No description provided for @streetGroceries.
  ///
  /// In en, this message translates to:
  /// **'Shop groceries'**
  String get streetGroceries;

  /// No description provided for @streetOutings.
  ///
  /// In en, this message translates to:
  /// **'Compare outings'**
  String get streetOutings;

  /// No description provided for @streetFare.
  ///
  /// In en, this message translates to:
  /// **'Compare fares'**
  String get streetFare;

  /// No description provided for @streetSchool.
  ///
  /// In en, this message translates to:
  /// **'Find school supplies'**
  String get streetSchool;

  /// No description provided for @streetLunch.
  ///
  /// In en, this message translates to:
  /// **'Compare lunches'**
  String get streetLunch;

  /// No description provided for @streetXp.
  ///
  /// In en, this message translates to:
  /// **'XP quest'**
  String get streetXp;

  /// No description provided for @streetAdded.
  ///
  /// In en, this message translates to:
  /// **'XP added'**
  String get streetAdded;

  /// No description provided for @streetCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare grocery prices'**
  String get streetCompare;

  /// No description provided for @streetCompareYouth.
  ///
  /// In en, this message translates to:
  /// **'Compare lunch prices'**
  String get streetCompareYouth;

  /// No description provided for @streetRiceHint.
  ///
  /// In en, this message translates to:
  /// **'Check the price per kg of two rice packs.'**
  String get streetRiceHint;

  /// No description provided for @streetYouthHint.
  ///
  /// In en, this message translates to:
  /// **'Check two different lunch options in the shop.'**
  String get streetYouthHint;

  /// No description provided for @valueRice.
  ///
  /// In en, this message translates to:
  /// **'Value rice'**
  String get valueRice;

  /// No description provided for @valueRiceHint.
  ///
  /// In en, this message translates to:
  /// **'A budget 5 kg pack of rice for home cooking.'**
  String get valueRiceHint;

  /// No description provided for @householdArrangements.
  ///
  /// In en, this message translates to:
  /// **'Household arrangements'**
  String get householdArrangements;

  /// No description provided for @householdCount.
  ///
  /// In en, this message translates to:
  /// **'People in this household'**
  String get householdCount;

  /// No description provided for @familyShelter.
  ///
  /// In en, this message translates to:
  /// **'Staying with family'**
  String get familyShelter;

  /// No description provided for @familyShelterHint.
  ///
  /// In en, this message translates to:
  /// **'You have a stable place to stay with your family.'**
  String get familyShelterHint;

  /// No description provided for @familyShelterOff.
  ///
  /// In en, this message translates to:
  /// **'You need to arrange your own accommodation.'**
  String get familyShelterOff;

  /// No description provided for @loanDueNow.
  ///
  /// In en, this message translates to:
  /// **'Due at month-end'**
  String get loanDueNow;

  /// No description provided for @loanOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Total outstanding'**
  String get loanOutstanding;

  /// No description provided for @loanBalance.
  ///
  /// In en, this message translates to:
  /// **'Remaining balance'**
  String get loanBalance;

  /// No description provided for @loanInstalment.
  ///
  /// In en, this message translates to:
  /// **'Monthly instalment'**
  String get loanInstalment;

  /// No description provided for @loanBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Repayment details'**
  String get loanBreakdown;

  /// No description provided for @loanRepaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Repaid'**
  String get loanRepaidLabel;

  /// No description provided for @loanClosed.
  ///
  /// In en, this message translates to:
  /// **'Paid off'**
  String get loanClosed;

  /// No description provided for @loanMinIncome.
  ///
  /// In en, this message translates to:
  /// **'Minimum monthly income'**
  String get loanMinIncome;

  /// No description provided for @loanRange.
  ///
  /// In en, this message translates to:
  /// **'Loan amount'**
  String get loanRange;

  /// No description provided for @loanTerm.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get loanTerm;

  /// No description provided for @loanYearsRange.
  ///
  /// In en, this message translates to:
  /// **'2–{years} years'**
  String loanYearsRange(int years);

  /// No description provided for @loanLowIncome.
  ///
  /// In en, this message translates to:
  /// **'Income below minimum'**
  String get loanLowIncome;

  /// No description provided for @loanNoDebt.
  ///
  /// In en, this message translates to:
  /// **'No outstanding repayments'**
  String get loanNoDebt;

  /// No description provided for @loanNoStudyDue.
  ///
  /// In en, this message translates to:
  /// **'PTPTN repayments are paused this month.'**
  String get loanNoStudyDue;

  /// No description provided for @loanDetailRate.
  ///
  /// In en, this message translates to:
  /// **'Annual flat rate'**
  String get loanDetailRate;

  /// No description provided for @loanOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original amount'**
  String get loanOriginal;

  /// No description provided for @loanTotalCost.
  ///
  /// In en, this message translates to:
  /// **'Total repayment'**
  String get loanTotalCost;

  /// No description provided for @loanHow.
  ///
  /// In en, this message translates to:
  /// **'How loans work'**
  String get loanHow;

  /// No description provided for @walkCommute.
  ///
  /// In en, this message translates to:
  /// **'Can walk or share a regular ride'**
  String get walkCommute;

  /// No description provided for @walkCommuteHint.
  ///
  /// In en, this message translates to:
  /// **'Bus and train tickets also cover transport this month.'**
  String get walkCommuteHint;

  /// No description provided for @shelterResult.
  ///
  /// In en, this message translates to:
  /// **'Unstable housing reduced Health and Joy and increased Stress.'**
  String get shelterResult;

  /// No description provided for @commuteResult.
  ///
  /// In en, this message translates to:
  /// **'Unreliable transport increased Stress and reduced Joy.'**
  String get commuteResult;

  /// No description provided for @onTrackBeforeEvent.
  ///
  /// In en, this message translates to:
  /// **'On track before surprise expenses'**
  String get onTrackBeforeEvent;

  /// No description provided for @lessonAllowance.
  ///
  /// In en, this message translates to:
  /// **'Stretch your lunch allowance'**
  String get lessonAllowance;

  /// No description provided for @lessonBorrow.
  ///
  /// In en, this message translates to:
  /// **'Compare total repayments'**
  String get lessonBorrow;

  /// No description provided for @allowanceQuestion.
  ///
  /// In en, this message translates to:
  /// **'You have RM25 for five school days. Which daily limit lasts all week?'**
  String get allowanceQuestion;

  /// No description provided for @loanQuestion.
  ///
  /// In en, this message translates to:
  /// **'Two loans cover the same purchase. Which costs less in total?'**
  String get loanQuestion;

  /// No description provided for @allowanceAnswer.
  ///
  /// In en, this message translates to:
  /// **'RM5 per day covers all five lunches.'**
  String get allowanceAnswer;

  /// No description provided for @borrowAnswer.
  ///
  /// In en, this message translates to:
  /// **'The totals are RM720 and RM810. The smaller instalment costs RM90 more overall.'**
  String get borrowAnswer;

  /// No description provided for @outingRoom.
  ///
  /// In en, this message translates to:
  /// **'After bills and essentials: {amount}'**
  String outingRoom(String amount);

  /// No description provided for @netShortfall.
  ///
  /// In en, this message translates to:
  /// **'Monthly net is {amount} below goal.'**
  String netShortfall(String amount);

  /// No description provided for @compareProgress.
  ///
  /// In en, this message translates to:
  /// **'Compare prices · {done}/{total}'**
  String compareProgress(String done, String total);

  /// No description provided for @shopSearchItems.
  ///
  /// In en, this message translates to:
  /// **'Search shop items'**
  String get shopSearchItems;

  /// No description provided for @shopClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get shopClearSearch;

  /// No description provided for @shopSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get shopSortBy;

  /// No description provided for @shopSortFeatured.
  ///
  /// In en, this message translates to:
  /// **'Catalogue order'**
  String get shopSortFeatured;

  /// No description provided for @shopSortPriceAscending.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get shopSortPriceAscending;

  /// No description provided for @shopSortPriceDescending.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get shopSortPriceDescending;

  /// No description provided for @shopSortNameAscending.
  ///
  /// In en, this message translates to:
  /// **'Name: A–Z'**
  String get shopSortNameAscending;

  /// No description provided for @shopNoMatchingItems.
  ///
  /// In en, this message translates to:
  /// **'No matching items. Try another search or category.'**
  String get shopNoMatchingItems;

  /// No description provided for @eduProgrammeTotal.
  ///
  /// In en, this message translates to:
  /// **'Programme fee before funding'**
  String get eduProgrammeTotal;

  /// No description provided for @eduLivingCostsSeparate.
  ///
  /// In en, this message translates to:
  /// **'Living costs are separate from these fees.'**
  String get eduLivingCostsSeparate;

  /// No description provided for @eduEstimatedAfterFunding.
  ///
  /// In en, this message translates to:
  /// **'First month if selected funding is approved: {amount} from your bank balance after any reimbursement'**
  String eduEstimatedAfterFunding(String amount);

  /// No description provided for @eduTuitionUpfront.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} upfront before reimbursement.'**
  String eduTuitionUpfront(String amount);

  /// No description provided for @eduEstimatedLoanDraw.
  ///
  /// In en, this message translates to:
  /// **'Estimated loan draw this month: {amount}. You’ll repay this later.'**
  String eduEstimatedLoanDraw(String amount);

  /// No description provided for @lessonTitleUnit.
  ///
  /// In en, this message translates to:
  /// **'Compare the unit price'**
  String get lessonTitleUnit;

  /// No description provided for @lessonTitleDeal.
  ///
  /// In en, this message translates to:
  /// **'Spot the deal trap'**
  String get lessonTitleDeal;

  /// No description provided for @lessonTitleNeeds.
  ///
  /// In en, this message translates to:
  /// **'Cover needs first'**
  String get lessonTitleNeeds;

  /// No description provided for @lessonDescription.
  ///
  /// In en, this message translates to:
  /// **'Make a smart choice in a Shop practice scenario.'**
  String get lessonDescription;

  /// No description provided for @lessonOpen.
  ///
  /// In en, this message translates to:
  /// **'Try shopping quest'**
  String get lessonOpen;

  /// No description provided for @lessonComplete.
  ///
  /// In en, this message translates to:
  /// **'Practice completed'**
  String get lessonComplete;

  /// No description provided for @lessonCheck.
  ///
  /// In en, this message translates to:
  /// **'Check answer'**
  String get lessonCheck;

  /// No description provided for @lessonCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get lessonCorrect;

  /// No description provided for @lessonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get lessonTryAgain;

  /// No description provided for @lessonSingle.
  ///
  /// In en, this message translates to:
  /// **'One pack · {price}'**
  String lessonSingle(String price);

  /// No description provided for @lessonBundle.
  ///
  /// In en, this message translates to:
  /// **'{count} packs · {price}'**
  String lessonBundle(String count, String price);

  /// No description provided for @lessonUnitQuestion.
  ///
  /// In en, this message translates to:
  /// **'You’re comparing identical packs of {item}. Which option costs less per pack?'**
  String lessonUnitQuestion(String item);

  /// No description provided for @lessonDealQuestion.
  ///
  /// In en, this message translates to:
  /// **'You only need one pack of {item}. Which option lets you spend the least?'**
  String lessonDealQuestion(String item);

  /// No description provided for @lessonUnitFeedback.
  ///
  /// In en, this message translates to:
  /// **'The single pack costs {single} per pack. The bundle costs {perPack} per pack. The bundle only gives better value if you use the extra packs.'**
  String lessonUnitFeedback(String single, String perPack);

  /// No description provided for @lessonDealFeedback.
  ///
  /// In en, this message translates to:
  /// **'The bundle has a lower price per pack, but you spend {extra} more than buying the one pack you need.'**
  String lessonDealFeedback(String extra);

  /// No description provided for @lessonNeedsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Your practice budget is {budget}. Add both essentials and keep at least {reserve} for later.'**
  String lessonNeedsQuestion(String budget, String reserve);

  /// No description provided for @lessonNeedsFeedback.
  ///
  /// In en, this message translates to:
  /// **'Buy both essentials. Leave the optional item out to protect your cash buffer.'**
  String get lessonNeedsFeedback;

  /// No description provided for @lessonEssential.
  ///
  /// In en, this message translates to:
  /// **'Essential · {price}'**
  String lessonEssential(String price);

  /// No description provided for @lessonOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional · {price}'**
  String lessonOptional(String price);

  /// No description provided for @lessonBasketRemaining.
  ///
  /// In en, this message translates to:
  /// **'Cash left in the practice budget: {amount}'**
  String lessonBasketRemaining(String amount);

  /// No description provided for @wellbeingHealthTip.
  ///
  /// In en, this message translates to:
  /// **'Cover your essentials when you’re responsible for them.'**
  String get wellbeingHealthTip;

  /// No description provided for @wellbeingStressTip.
  ///
  /// In en, this message translates to:
  /// **'Check your projected monthly balance before paying.'**
  String get wellbeingStressTip;

  /// No description provided for @wellbeingJoyTip.
  ///
  /// In en, this message translates to:
  /// **'Choose a free outing or time with family when it’s offered.'**
  String get wellbeingJoyTip;

  /// No description provided for @wellbeingLowXpAndRecovery.
  ///
  /// In en, this message translates to:
  /// **'Less quest bonus XP and a recovery choice'**
  String get wellbeingLowXpAndRecovery;

  /// No description provided for @wellbeingLowXpEffect.
  ///
  /// In en, this message translates to:
  /// **'Less quest bonus XP'**
  String get wellbeingLowXpEffect;

  /// No description provided for @wellbeingHealthXpEffect.
  ///
  /// In en, this message translates to:
  /// **'+8 XP at month end'**
  String get wellbeingHealthXpEffect;

  /// No description provided for @wellbeingMaxStressRecovery.
  ///
  /// In en, this message translates to:
  /// **'−3 health, −3 joy and a recovery choice'**
  String get wellbeingMaxStressRecovery;

  /// No description provided for @wellbeingAppliesNow.
  ///
  /// In en, this message translates to:
  /// **'Applies at your current score'**
  String get wellbeingAppliesNow;

  /// No description provided for @gameSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get gameSettings;

  /// No description provided for @englishLanguage.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLanguage;

  /// No description provided for @malayLanguage.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Melayu'**
  String get malayLanguage;

  /// No description provided for @gameAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get gameAppearance;

  /// No description provided for @openSecondHousehold.
  ///
  /// In en, this message translates to:
  /// **'Open household 2'**
  String get openSecondHousehold;

  /// No description provided for @openFirstHousehold.
  ///
  /// In en, this message translates to:
  /// **'Open household 1'**
  String get openFirstHousehold;

  /// No description provided for @householdSwitchDetails.
  ///
  /// In en, this message translates to:
  /// **'Each household has its own progress and spending history.'**
  String get householdSwitchDetails;

  /// No description provided for @householdResetDetails.
  ///
  /// In en, this message translates to:
  /// **'Return to setup for this household. Starting again replaces this household’s progress and keeps its past spending history.'**
  String get householdResetDetails;

  /// No description provided for @householdFinishSaving.
  ///
  /// In en, this message translates to:
  /// **'Finish saving before switching households.'**
  String get householdFinishSaving;

  /// No description provided for @householdRetrySaving.
  ///
  /// In en, this message translates to:
  /// **'Retry cloud save before switching households.'**
  String get householdRetrySaving;

  /// No description provided for @householdLoadOtherFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the other household.'**
  String get householdLoadOtherFailed;

  /// No description provided for @tierPromotionTitle.
  ///
  /// In en, this message translates to:
  /// **'{tier} promotion offer'**
  String tierPromotionTitle(String tier);

  /// No description provided for @tierPromotionPay.
  ///
  /// In en, this message translates to:
  /// **'Monthly pay: {current} → {offered}'**
  String tierPromotionPay(String current, String offered);

  /// No description provided for @reviewTierPromotionOnHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home to accept or decline this offer.'**
  String get reviewTierPromotionOnHome;

  /// No description provided for @monthEndPendingPromotion.
  ///
  /// In en, this message translates to:
  /// **'You still have a promotion offer. Review it before ending the month, or continue and decide later.'**
  String get monthEndPendingPromotion;

  /// No description provided for @monthEndContinueAnyway.
  ///
  /// In en, this message translates to:
  /// **'End month anyway'**
  String get monthEndContinueAnyway;

  /// No description provided for @monthEndDecideLater.
  ///
  /// In en, this message translates to:
  /// **'Decide later'**
  String get monthEndDecideLater;

  /// No description provided for @monthEndBasketTitle.
  ///
  /// In en, this message translates to:
  /// **'Items left in your basket'**
  String get monthEndBasketTitle;

  /// No description provided for @monthEndBasketDetails.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You have 1 unpaid item in your basket. Ending the month clears the basket.} other{You have {count} unpaid items in your basket. Ending the month clears the basket.}}'**
  String monthEndBasketDetails(int count);

  /// No description provided for @monthEndReviewBasket.
  ///
  /// In en, this message translates to:
  /// **'Review basket'**
  String get monthEndReviewBasket;

  /// No description provided for @acceptTierPromotion.
  ///
  /// In en, this message translates to:
  /// **'Accept promotion'**
  String get acceptTierPromotion;

  /// No description provided for @declineTierPromotion.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get declineTierPromotion;

  /// No description provided for @debtSettleEarly.
  ///
  /// In en, this message translates to:
  /// **'Settle debt early'**
  String get debtSettleEarly;

  /// No description provided for @debtPayoffAmount.
  ///
  /// In en, this message translates to:
  /// **'Payoff amount: {amount}'**
  String debtPayoffAmount(String amount);

  /// No description provided for @debtCashAfterSettlement.
  ///
  /// In en, this message translates to:
  /// **'Bank balance after settlement: {amount}'**
  String debtCashAfterSettlement(String amount);

  /// No description provided for @debtSettlementShortfall.
  ///
  /// In en, this message translates to:
  /// **'You need {amount} more in your bank balance.'**
  String debtSettlementShortfall(String amount);

  /// No description provided for @debtInstalmentRemoved.
  ///
  /// In en, this message translates to:
  /// **'Monthly instalment removed: {amount}'**
  String debtInstalmentRemoved(String amount);

  /// No description provided for @debtNoLongerOutstanding.
  ///
  /// In en, this message translates to:
  /// **'This debt is no longer outstanding.'**
  String get debtNoLongerOutstanding;

  /// No description provided for @debtSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Debt changes are saved for this session. Retry cloud save before reloading.'**
  String get debtSaveFailed;

  /// No description provided for @debtHomeVehicle.
  ///
  /// In en, this message translates to:
  /// **'Home and vehicle financing'**
  String get debtHomeVehicle;

  /// No description provided for @earlyDebtSettlements.
  ///
  /// In en, this message translates to:
  /// **'Early debt settlements'**
  String get earlyDebtSettlements;

  /// No description provided for @wellbeingXpAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Wellbeing XP adjustment'**
  String get wellbeingXpAdjustment;

  /// No description provided for @wellbeingHealthRules.
  ///
  /// In en, this message translates to:
  /// **'Health improves when essentials are covered. At 20 or below, it can reduce quest bonus XP. At 80 or above, earn 8 XP, with Excellent Health at 100. At 0, choose a recovery activity.'**
  String get wellbeingHealthRules;

  /// No description provided for @wellbeingStressRules.
  ///
  /// In en, this message translates to:
  /// **'A monthly shortfall can raise stress. At 20 or below, gain 2 health. At 0, also gain 3 joy. At 80 or above, lose 3 health and 3 joy. At 100, choose a recovery activity.'**
  String get wellbeingStressRules;

  /// No description provided for @wellbeingJoyRules.
  ///
  /// In en, this message translates to:
  /// **'Life choices can lift joy. At 20 or below, it can reduce quest bonus XP. At 80 or above, lose 3 stress. At 100, also earn 6 XP. At 0, choose a recovery activity.'**
  String get wellbeingJoyRules;

  /// No description provided for @wellbeingTiming.
  ///
  /// In en, this message translates to:
  /// **'Effects use your scores at the start of the month and apply at month end. Quest XP lost is capped at 6. Recovery always has a free option.'**
  String get wellbeingTiming;

  /// No description provided for @wellbeingScoreGuide.
  ///
  /// In en, this message translates to:
  /// **'What affects these scores?'**
  String get wellbeingScoreGuide;

  /// No description provided for @wellbeingHealthRecovery.
  ///
  /// In en, this message translates to:
  /// **'Health needs recovery at month end.'**
  String get wellbeingHealthRecovery;

  /// No description provided for @wellbeingHealthLow.
  ///
  /// In en, this message translates to:
  /// **'Low health reduces quest bonus XP.'**
  String get wellbeingHealthLow;

  /// No description provided for @wellbeingHealthMax.
  ///
  /// In en, this message translates to:
  /// **'Excellent health · +8 XP at month end'**
  String get wellbeingHealthMax;

  /// No description provided for @wellbeingHealthHigh.
  ///
  /// In en, this message translates to:
  /// **'Good health · +8 XP at month end'**
  String get wellbeingHealthHigh;

  /// No description provided for @wellbeingStressMin.
  ///
  /// In en, this message translates to:
  /// **'Fully relaxed · +2 health and +3 joy'**
  String get wellbeingStressMin;

  /// No description provided for @wellbeingStressLow.
  ///
  /// In en, this message translates to:
  /// **'Low stress · +2 health'**
  String get wellbeingStressLow;

  /// No description provided for @wellbeingStressMax.
  ///
  /// In en, this message translates to:
  /// **'A recovery choice is available at month end.'**
  String get wellbeingStressMax;

  /// No description provided for @wellbeingStressHigh.
  ///
  /// In en, this message translates to:
  /// **'High stress · −3 health and −3 joy'**
  String get wellbeingStressHigh;

  /// No description provided for @wellbeingJoyRecovery.
  ///
  /// In en, this message translates to:
  /// **'Joy needs recovery at month end.'**
  String get wellbeingJoyRecovery;

  /// No description provided for @wellbeingJoyLow.
  ///
  /// In en, this message translates to:
  /// **'Low joy reduces quest bonus XP.'**
  String get wellbeingJoyLow;

  /// No description provided for @wellbeingJoyMax.
  ///
  /// In en, this message translates to:
  /// **'Thriving · +6 XP and −3 stress'**
  String get wellbeingJoyMax;

  /// No description provided for @wellbeingJoyHigh.
  ///
  /// In en, this message translates to:
  /// **'High joy · −3 stress'**
  String get wellbeingJoyHigh;

  /// No description provided for @wellbeingRecoveryEvent.
  ///
  /// In en, this message translates to:
  /// **'Time to recover'**
  String get wellbeingRecoveryEvent;

  /// No description provided for @wellbeingRecoveryDescription.
  ///
  /// In en, this message translates to:
  /// **'A wellbeing score reached its limit. Pick an activity to help your household recover.'**
  String get wellbeingRecoveryDescription;

  /// No description provided for @wellbeingExtraCare.
  ///
  /// In en, this message translates to:
  /// **'Get extra care'**
  String get wellbeingExtraCare;

  /// No description provided for @wellbeingExtraCareResult.
  ///
  /// In en, this message translates to:
  /// **'Your household paid for extra care and took time to recover.'**
  String get wellbeingExtraCareResult;

  /// No description provided for @shopCartCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String shopCartCount(int count);

  /// No description provided for @shopContinueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue shopping'**
  String get shopContinueShopping;

  /// No description provided for @shopCheckoutPreview.
  ///
  /// In en, this message translates to:
  /// **'Checkout preview'**
  String get shopCheckoutPreview;

  /// No description provided for @shopUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} each'**
  String shopUnitPrice(String price);

  /// No description provided for @shopRemoveItem.
  ///
  /// In en, this message translates to:
  /// **'Remove {item}'**
  String shopRemoveItem(String item);

  /// No description provided for @shopPantryTitle.
  ///
  /// In en, this message translates to:
  /// **'Restock the kitchen'**
  String get shopPantryTitle;

  /// No description provided for @shopPantryPrompt.
  ///
  /// In en, this message translates to:
  /// **'Compare pantry staples with a grocery bundle. What covers your needs while leaving room for savings?'**
  String get shopPantryPrompt;

  /// No description provided for @shopOutingTitle.
  ///
  /// In en, this message translates to:
  /// **'Make room for a day out'**
  String get shopOutingTitle;

  /// No description provided for @shopOutingPrompt.
  ///
  /// In en, this message translates to:
  /// **'Pick an affordable outing, or save the money for another month. Check what you would have left before deciding.'**
  String get shopOutingPrompt;

  /// No description provided for @shopCommuteTitle.
  ///
  /// In en, this message translates to:
  /// **'Find a ride across town'**
  String get shopCommuteTitle;

  /// No description provided for @shopCommutePrompt.
  ///
  /// In en, this message translates to:
  /// **'Compare bus, train and ride-hailing fares. How much extra would you pay for a more convenient ride?'**
  String get shopCommutePrompt;

  /// No description provided for @shopSchoolTitle.
  ///
  /// In en, this message translates to:
  /// **'Get ready for school'**
  String get shopSchoolTitle;

  /// No description provided for @shopSchoolPrompt.
  ///
  /// In en, this message translates to:
  /// **'Compare stationery, shoes and a school bag. Choose what you need now and leave some allowance for later.'**
  String get shopSchoolPrompt;

  /// No description provided for @shopLunchTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your school lunch'**
  String get shopLunchTitle;

  /// No description provided for @shopLunchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Compare a snack pack, ingredients for a packed lunch and a ready-made meal. Which fits your allowance today?'**
  String get shopLunchPrompt;

  /// No description provided for @shopNeedsCoveredByFamily.
  ///
  /// In en, this message translates to:
  /// **'Your family covers household essentials. Plan with your own allowance.'**
  String get shopNeedsCoveredByFamily;

  /// No description provided for @shopNeedCovered.
  ///
  /// In en, this message translates to:
  /// **'{category} covered'**
  String shopNeedCovered(String category);

  /// No description provided for @shopNeedRemaining.
  ///
  /// In en, this message translates to:
  /// **'{category} needs {amount}'**
  String shopNeedRemaining(String category, String amount);

  /// No description provided for @shopChoicePrice.
  ///
  /// In en, this message translates to:
  /// **'{current} this month · {base} base game price'**
  String shopChoicePrice(String current, String base);

  /// No description provided for @shopCompareChoices.
  ///
  /// In en, this message translates to:
  /// **'Compare choices'**
  String get shopCompareChoices;

  /// No description provided for @shopPlanEssentials.
  ///
  /// In en, this message translates to:
  /// **'Add suggested essentials'**
  String get shopPlanEssentials;

  /// No description provided for @shopReviewBasket.
  ///
  /// In en, this message translates to:
  /// **'Review basket · {total}'**
  String shopReviewBasket(String total);

  /// No description provided for @shopBasket.
  ///
  /// In en, this message translates to:
  /// **'Your basket'**
  String get shopBasket;

  /// No description provided for @shopEmptyBasket.
  ///
  /// In en, this message translates to:
  /// **'Your basket is empty.'**
  String get shopEmptyBasket;

  /// No description provided for @shopNeedsAfterBasket.
  ///
  /// In en, this message translates to:
  /// **'Essentials after checkout'**
  String get shopNeedsAfterBasket;

  /// No description provided for @shopNetPreview.
  ///
  /// In en, this message translates to:
  /// **'Projected monthly net after scheduled bills: {amount}'**
  String shopNetPreview(String amount);

  /// No description provided for @shopForecastNote.
  ///
  /// In en, this message translates to:
  /// **'Life events can change this estimate.'**
  String get shopForecastNote;

  /// No description provided for @shopSavingsGoal.
  ///
  /// In en, this message translates to:
  /// **'Monthly savings goal: {amount}'**
  String shopSavingsGoal(String amount);

  /// No description provided for @shopSavingsWarning.
  ///
  /// In en, this message translates to:
  /// **'This plan would use some of your existing savings.'**
  String get shopSavingsWarning;

  /// No description provided for @shopCheckout.
  ///
  /// In en, this message translates to:
  /// **'Pay {total}'**
  String shopCheckout(String total);

  /// No description provided for @shopBasketPurchased.
  ///
  /// In en, this message translates to:
  /// **'Paid {total}. Projected monthly net: {net}.'**
  String shopBasketPurchased(String total, String net);

  /// No description provided for @shopAddToBasket.
  ///
  /// In en, this message translates to:
  /// **'Add to basket · {total}'**
  String shopAddToBasket(String total);

  /// No description provided for @recapPurchases.
  ///
  /// In en, this message translates to:
  /// **'Purchases & bills'**
  String get recapPurchases;

  /// No description provided for @recapFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured items included'**
  String get recapFeatured;

  /// No description provided for @recapReached.
  ///
  /// In en, this message translates to:
  /// **'Savings goal reached'**
  String get recapReached;

  /// No description provided for @recapRemaining.
  ///
  /// In en, this message translates to:
  /// **'Still to save'**
  String get recapRemaining;

  /// No description provided for @recapSavingsUsed.
  ///
  /// In en, this message translates to:
  /// **'Savings used'**
  String get recapSavingsUsed;

  /// No description provided for @shopRecapSpent.
  ///
  /// In en, this message translates to:
  /// **'Purchases and paid bills this month: {amount}'**
  String shopRecapSpent(String amount);

  /// No description provided for @shopRecapUsedSavings.
  ///
  /// In en, this message translates to:
  /// **'This month used {amount} from your savings.'**
  String shopRecapUsedSavings(String amount);

  /// No description provided for @shopRecapGoalMet.
  ///
  /// In en, this message translates to:
  /// **'You reached your {goal} savings goal.'**
  String shopRecapGoalMet(String goal);

  /// No description provided for @shopRecapGoalMissed.
  ///
  /// In en, this message translates to:
  /// **'You were {amount} short of your savings goal.'**
  String shopRecapGoalMissed(String amount);

  /// No description provided for @shopCashAfterBasket.
  ///
  /// In en, this message translates to:
  /// **'Cash left immediately after checkout: {amount}'**
  String shopCashAfterBasket(String amount);

  /// No description provided for @shopShoppingRoom.
  ///
  /// In en, this message translates to:
  /// **'Monthly budget left after scheduled bills: {amount}'**
  String shopShoppingRoom(String amount);

  /// No description provided for @shopRecapChoice.
  ///
  /// In en, this message translates to:
  /// **'You spent {amount} on the choices featured in this month’s shop.'**
  String shopRecapChoice(String amount);

  /// No description provided for @wirelessMouse.
  ///
  /// In en, this message translates to:
  /// **'Wireless Mouse'**
  String get wirelessMouse;

  /// No description provided for @chargingCable.
  ///
  /// In en, this message translates to:
  /// **'Charging Cable'**
  String get chargingCable;

  /// No description provided for @phoneCase.
  ///
  /// In en, this message translates to:
  /// **'Phone Case'**
  String get phoneCase;

  /// No description provided for @laptopStand.
  ///
  /// In en, this message translates to:
  /// **'Laptop Stand'**
  String get laptopStand;

  /// No description provided for @screenCleaningKit.
  ///
  /// In en, this message translates to:
  /// **'Screen Cleaning Kit'**
  String get screenCleaningKit;

  /// No description provided for @portableCharger.
  ///
  /// In en, this message translates to:
  /// **'Portable Charger'**
  String get portableCharger;

  /// No description provided for @earphones.
  ///
  /// In en, this message translates to:
  /// **'Earphones'**
  String get earphones;

  /// No description provided for @uSBDrive.
  ///
  /// In en, this message translates to:
  /// **'USB Drive'**
  String get uSBDrive;

  /// No description provided for @customPhoneAccessory.
  ///
  /// In en, this message translates to:
  /// **'Custom Phone Accessory'**
  String get customPhoneAccessory;

  /// No description provided for @streetwearTee.
  ///
  /// In en, this message translates to:
  /// **'Streetwear Tee'**
  String get streetwearTee;

  /// No description provided for @everydaySneakers.
  ///
  /// In en, this message translates to:
  /// **'Everyday Sneakers'**
  String get everydaySneakers;

  /// No description provided for @personalizedBracelet.
  ///
  /// In en, this message translates to:
  /// **'Personalized Bracelet'**
  String get personalizedBracelet;

  /// No description provided for @preLovedDenimJacket.
  ///
  /// In en, this message translates to:
  /// **'Pre-loved Denim Jacket'**
  String get preLovedDenimJacket;

  /// No description provided for @everydayTrousers.
  ///
  /// In en, this message translates to:
  /// **'Everyday Trousers'**
  String get everydayTrousers;

  /// No description provided for @sportswear.
  ///
  /// In en, this message translates to:
  /// **'Sportswear'**
  String get sportswear;

  /// No description provided for @socks.
  ///
  /// In en, this message translates to:
  /// **'Socks'**
  String get socks;

  /// No description provided for @raincoat.
  ///
  /// In en, this message translates to:
  /// **'Raincoat'**
  String get raincoat;

  /// No description provided for @faceWash.
  ///
  /// In en, this message translates to:
  /// **'Face Wash'**
  String get faceWash;

  /// No description provided for @lipBalm.
  ///
  /// In en, this message translates to:
  /// **'Lip Balm'**
  String get lipBalm;

  /// No description provided for @sunscreen.
  ///
  /// In en, this message translates to:
  /// **'Sunscreen'**
  String get sunscreen;

  /// No description provided for @cleanBeautyBalm.
  ///
  /// In en, this message translates to:
  /// **'Clean Beauty Balm'**
  String get cleanBeautyBalm;

  /// No description provided for @tintedLipGloss.
  ///
  /// In en, this message translates to:
  /// **'Tinted Lip Gloss'**
  String get tintedLipGloss;

  /// No description provided for @shampoo.
  ///
  /// In en, this message translates to:
  /// **'Shampoo'**
  String get shampoo;

  /// No description provided for @bodyWash.
  ///
  /// In en, this message translates to:
  /// **'Body Wash'**
  String get bodyWash;

  /// No description provided for @teenSkincareKit.
  ///
  /// In en, this message translates to:
  /// **'Teen Skincare Kit'**
  String get teenSkincareKit;

  /// No description provided for @schoolBackpack.
  ///
  /// In en, this message translates to:
  /// **'School Backpack'**
  String get schoolBackpack;

  /// No description provided for @schoolShoes.
  ///
  /// In en, this message translates to:
  /// **'School Shoes'**
  String get schoolShoes;

  /// No description provided for @schoolStationerySet.
  ///
  /// In en, this message translates to:
  /// **'School Stationery Set'**
  String get schoolStationerySet;

  /// No description provided for @schoolSnackPack.
  ///
  /// In en, this message translates to:
  /// **'School Snack Pack'**
  String get schoolSnackPack;

  /// No description provided for @packedLunchIngredients.
  ///
  /// In en, this message translates to:
  /// **'Packed Lunch Ingredients'**
  String get packedLunchIngredients;

  /// No description provided for @bubbleTea.
  ///
  /// In en, this message translates to:
  /// **'Bubble Tea'**
  String get bubbleTea;

  /// No description provided for @viralDessertCup.
  ///
  /// In en, this message translates to:
  /// **'Viral Dessert Cup'**
  String get viralDessertCup;

  /// No description provided for @chickenRice.
  ///
  /// In en, this message translates to:
  /// **'Chicken Rice'**
  String get chickenRice;

  /// No description provided for @specialtyCoffee.
  ///
  /// In en, this message translates to:
  /// **'Specialty Coffee'**
  String get specialtyCoffee;

  /// No description provided for @sandwiches.
  ///
  /// In en, this message translates to:
  /// **'Sandwiches'**
  String get sandwiches;

  /// No description provided for @fruitCup.
  ///
  /// In en, this message translates to:
  /// **'Fruit Cup'**
  String get fruitCup;

  /// No description provided for @casualDiningSet.
  ///
  /// In en, this message translates to:
  /// **'Casual Dining Set'**
  String get casualDiningSet;

  /// No description provided for @musicStreamingPass.
  ///
  /// In en, this message translates to:
  /// **'Music Streaming Pass'**
  String get musicStreamingPass;

  /// No description provided for @videoStreamingPass.
  ///
  /// In en, this message translates to:
  /// **'Video Streaming Pass'**
  String get videoStreamingPass;

  /// No description provided for @gamingPass.
  ///
  /// In en, this message translates to:
  /// **'Gaming Pass'**
  String get gamingPass;

  /// No description provided for @digitalBookPass.
  ///
  /// In en, this message translates to:
  /// **'Digital Book Pass'**
  String get digitalBookPass;

  /// No description provided for @cloudStorage.
  ///
  /// In en, this message translates to:
  /// **'Cloud Storage'**
  String get cloudStorage;

  /// No description provided for @languageLearningSubscription.
  ///
  /// In en, this message translates to:
  /// **'Language-learning Subscription'**
  String get languageLearningSubscription;

  /// No description provided for @digitalNewspaper.
  ///
  /// In en, this message translates to:
  /// **'Digital Newspaper'**
  String get digitalNewspaper;

  /// No description provided for @learningPlatform.
  ///
  /// In en, this message translates to:
  /// **'Learning Platform'**
  String get learningPlatform;

  /// No description provided for @deliveredMeal.
  ///
  /// In en, this message translates to:
  /// **'Delivered Meal'**
  String get deliveredMeal;

  /// No description provided for @deliveredBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Delivered Breakfast'**
  String get deliveredBreakfast;

  /// No description provided for @vegetarianLunch.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian Lunch'**
  String get vegetarianLunch;

  /// No description provided for @familyMealBundle.
  ///
  /// In en, this message translates to:
  /// **'Family Meal Bundle'**
  String get familyMealBundle;

  /// No description provided for @dinnerSet.
  ///
  /// In en, this message translates to:
  /// **'Dinner Set'**
  String get dinnerSet;

  /// No description provided for @groceryDelivery.
  ///
  /// In en, this message translates to:
  /// **'Grocery Delivery'**
  String get groceryDelivery;

  /// No description provided for @cinemaTicket.
  ///
  /// In en, this message translates to:
  /// **'Cinema Ticket'**
  String get cinemaTicket;

  /// No description provided for @concertTicket.
  ///
  /// In en, this message translates to:
  /// **'Concert Ticket'**
  String get concertTicket;

  /// No description provided for @weekendGetaway.
  ///
  /// In en, this message translates to:
  /// **'Weekend Getaway'**
  String get weekendGetaway;

  /// No description provided for @bowlingSession.
  ///
  /// In en, this message translates to:
  /// **'Bowling Session'**
  String get bowlingSession;

  /// No description provided for @museumEntry.
  ///
  /// In en, this message translates to:
  /// **'Museum Entry'**
  String get museumEntry;

  /// No description provided for @fitnessClass.
  ///
  /// In en, this message translates to:
  /// **'Fitness Class'**
  String get fitnessClass;

  /// No description provided for @comicBook.
  ///
  /// In en, this message translates to:
  /// **'Comic Book'**
  String get comicBook;

  /// No description provided for @novel.
  ///
  /// In en, this message translates to:
  /// **'Novel'**
  String get novel;

  /// No description provided for @boardGame.
  ///
  /// In en, this message translates to:
  /// **'Board Game'**
  String get boardGame;

  /// No description provided for @badmintonSet.
  ///
  /// In en, this message translates to:
  /// **'Badminton Set'**
  String get badmintonSet;

  /// No description provided for @haircut.
  ///
  /// In en, this message translates to:
  /// **'Haircut'**
  String get haircut;

  /// No description provided for @laundry.
  ///
  /// In en, this message translates to:
  /// **'Laundry'**
  String get laundry;

  /// No description provided for @phoneRepair.
  ///
  /// In en, this message translates to:
  /// **'Phone Repair'**
  String get phoneRepair;

  /// No description provided for @tuitionSession.
  ///
  /// In en, this message translates to:
  /// **'Tuition Session'**
  String get tuitionSession;

  /// No description provided for @houseCleaning.
  ///
  /// In en, this message translates to:
  /// **'House Cleaning'**
  String get houseCleaning;

  /// No description provided for @homeRepairVisit.
  ///
  /// In en, this message translates to:
  /// **'Home Repair Visit'**
  String get homeRepairVisit;

  /// No description provided for @childcareDayPack.
  ///
  /// In en, this message translates to:
  /// **'Childcare Day Pack'**
  String get childcareDayPack;

  /// No description provided for @communityContribution.
  ///
  /// In en, this message translates to:
  /// **'Community Contribution'**
  String get communityContribution;

  /// No description provided for @rentalRoom.
  ///
  /// In en, this message translates to:
  /// **'Rental Room'**
  String get rentalRoom;

  /// No description provided for @studioApartment.
  ///
  /// In en, this message translates to:
  /// **'Studio Apartment'**
  String get studioApartment;

  /// No description provided for @affordableApartment.
  ///
  /// In en, this message translates to:
  /// **'Affordable Apartment'**
  String get affordableApartment;

  /// No description provided for @semiDetachedHouse.
  ///
  /// In en, this message translates to:
  /// **'Semi-detached House'**
  String get semiDetachedHouse;

  /// No description provided for @usedCompactCar.
  ///
  /// In en, this message translates to:
  /// **'Used Compact Car'**
  String get usedCompactCar;

  /// No description provided for @usedSedan.
  ///
  /// In en, this message translates to:
  /// **'Used Sedan'**
  String get usedSedan;

  /// No description provided for @hybridCar.
  ///
  /// In en, this message translates to:
  /// **'Hybrid Car'**
  String get hybridCar;

  /// No description provided for @familyMPV.
  ///
  /// In en, this message translates to:
  /// **'Family MPV'**
  String get familyMPV;

  /// No description provided for @pantryBulkPack.
  ///
  /// In en, this message translates to:
  /// **'Pantry Bulk Pack'**
  String get pantryBulkPack;

  /// No description provided for @rice.
  ///
  /// In en, this message translates to:
  /// **'Rice'**
  String get rice;

  /// No description provided for @cookingOil.
  ///
  /// In en, this message translates to:
  /// **'Cooking Oil'**
  String get cookingOil;

  /// No description provided for @eggs.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get eggs;

  /// No description provided for @bread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get bread;

  /// No description provided for @milk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get milk;

  /// No description provided for @vegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get vegetables;

  /// No description provided for @chicken.
  ///
  /// In en, this message translates to:
  /// **'Chicken'**
  String get chicken;

  /// No description provided for @busTicket.
  ///
  /// In en, this message translates to:
  /// **'Bus Ticket'**
  String get busTicket;

  /// No description provided for @trainFare.
  ///
  /// In en, this message translates to:
  /// **'Train Fare'**
  String get trainFare;

  /// No description provided for @transitMonthlyPass.
  ///
  /// In en, this message translates to:
  /// **'Transit Monthly Pass'**
  String get transitMonthlyPass;

  /// No description provided for @petrolTopUp.
  ///
  /// In en, this message translates to:
  /// **'Petrol Top-up'**
  String get petrolTopUp;

  /// No description provided for @parkingFee.
  ///
  /// In en, this message translates to:
  /// **'Parking Fee'**
  String get parkingFee;

  /// No description provided for @rideHailingTrip.
  ///
  /// In en, this message translates to:
  /// **'Ride-hailing Trip'**
  String get rideHailingTrip;

  /// No description provided for @vehicleService.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Service'**
  String get vehicleService;

  /// No description provided for @clinicVisit.
  ///
  /// In en, this message translates to:
  /// **'Clinic Visit'**
  String get clinicVisit;

  /// No description provided for @dentalCheckUp.
  ///
  /// In en, this message translates to:
  /// **'Dental Check-up'**
  String get dentalCheckUp;

  /// No description provided for @eyeExamination.
  ///
  /// In en, this message translates to:
  /// **'Eye Examination'**
  String get eyeExamination;

  /// No description provided for @prescriptionGlasses.
  ///
  /// In en, this message translates to:
  /// **'Prescription Glasses'**
  String get prescriptionGlasses;

  /// No description provided for @firstAidKit.
  ///
  /// In en, this message translates to:
  /// **'First-aid Kit'**
  String get firstAidKit;

  /// No description provided for @thermometer.
  ///
  /// In en, this message translates to:
  /// **'Thermometer'**
  String get thermometer;

  /// No description provided for @electricityBill.
  ///
  /// In en, this message translates to:
  /// **'Electricity Bill'**
  String get electricityBill;

  /// No description provided for @waterBill.
  ///
  /// In en, this message translates to:
  /// **'Water Bill'**
  String get waterBill;

  /// No description provided for @cookingGas.
  ///
  /// In en, this message translates to:
  /// **'Cooking Gas'**
  String get cookingGas;

  /// No description provided for @homeInternet.
  ///
  /// In en, this message translates to:
  /// **'Home Internet'**
  String get homeInternet;

  /// No description provided for @prepaidMobileData.
  ///
  /// In en, this message translates to:
  /// **'Prepaid Mobile Data'**
  String get prepaidMobileData;

  /// No description provided for @aPortableMouseForStudyAndWork.
  ///
  /// In en, this message translates to:
  /// **'A portable mouse for study and work.'**
  String get aPortableMouseForStudyAndWork;

  /// No description provided for @aUSBChargingCableForEverydayDevices.
  ///
  /// In en, this message translates to:
  /// **'A USB charging cable for everyday devices.'**
  String get aUSBChargingCableForEverydayDevices;

  /// No description provided for @aProtectiveCaseWithAPatternedFinish.
  ///
  /// In en, this message translates to:
  /// **'A protective case with a patterned finish.'**
  String get aProtectiveCaseWithAPatternedFinish;

  /// No description provided for @aStandToRaiseYourLaptopScreen.
  ///
  /// In en, this message translates to:
  /// **'A stand to raise your laptop screen.'**
  String get aStandToRaiseYourLaptopScreen;

  /// No description provided for @aClothAndCleanerForYourDevices.
  ///
  /// In en, this message translates to:
  /// **'A cloth and cleaner for your devices.'**
  String get aClothAndCleanerForYourDevices;

  /// No description provided for @backupPowerForADayOut.
  ///
  /// In en, this message translates to:
  /// **'Backup power for a day out.'**
  String get backupPowerForADayOut;

  /// No description provided for @wiredEarphonesForMusicAndCalls.
  ///
  /// In en, this message translates to:
  /// **'Wired earphones for music and calls.'**
  String get wiredEarphonesForMusicAndCalls;

  /// No description provided for @portableStorageForSchoolAndWorkFiles.
  ///
  /// In en, this message translates to:
  /// **'Portable storage for school and work files.'**
  String get portableStorageForSchoolAndWorkFiles;

  /// No description provided for @aPersonalizedAccessoryForYourPhone.
  ///
  /// In en, this message translates to:
  /// **'A personalized accessory for your phone.'**
  String get aPersonalizedAccessoryForYourPhone;

  /// No description provided for @aRelaxedGraphicTee.
  ///
  /// In en, this message translates to:
  /// **'A relaxed graphic tee.'**
  String get aRelaxedGraphicTee;

  /// No description provided for @casualSneakersForDailyWear.
  ///
  /// In en, this message translates to:
  /// **'Casual sneakers for daily wear.'**
  String get casualSneakersForDailyWear;

  /// No description provided for @aBraceletWithACustomInitial.
  ///
  /// In en, this message translates to:
  /// **'A bracelet with a custom initial.'**
  String get aBraceletWithACustomInitial;

  /// No description provided for @aSecondhandWardrobeStaple.
  ///
  /// In en, this message translates to:
  /// **'A secondhand wardrobe staple.'**
  String get aSecondhandWardrobeStaple;

  /// No description provided for @comfortableTrousersForDailyWear.
  ///
  /// In en, this message translates to:
  /// **'Comfortable trousers for daily wear.'**
  String get comfortableTrousersForDailyWear;

  /// No description provided for @aComfortableOutfitForExercise.
  ///
  /// In en, this message translates to:
  /// **'A comfortable outfit for exercise.'**
  String get aComfortableOutfitForExercise;

  /// No description provided for @aPackOfThreePairsOfEveryday.
  ///
  /// In en, this message translates to:
  /// **'A pack of three pairs of everyday socks.'**
  String get aPackOfThreePairsOfEveryday;

  /// No description provided for @aLightweightCoatForRainyDays.
  ///
  /// In en, this message translates to:
  /// **'A lightweight coat for rainy days.'**
  String get aLightweightCoatForRainyDays;

  /// No description provided for @aGentleDailyFacialCleanser.
  ///
  /// In en, this message translates to:
  /// **'A gentle daily facial cleanser.'**
  String get aGentleDailyFacialCleanser;

  /// No description provided for @aMoisturizingBalmForDryLips.
  ///
  /// In en, this message translates to:
  /// **'A moisturizing balm for dry lips.'**
  String get aMoisturizingBalmForDryLips;

  /// No description provided for @aBottleOfEverydaySunProtection.
  ///
  /// In en, this message translates to:
  /// **'A bottle of everyday sun protection.'**
  String get aBottleOfEverydaySunProtection;

  /// No description provided for @aFragranceFreeMultipurposeBalm.
  ///
  /// In en, this message translates to:
  /// **'A fragrance-free multipurpose balm.'**
  String get aFragranceFreeMultipurposeBalm;

  /// No description provided for @aLightEverydayTint.
  ///
  /// In en, this message translates to:
  /// **'A light everyday tint.'**
  String get aLightEverydayTint;

  /// No description provided for @aBottleOfShampooForRegularHair.
  ///
  /// In en, this message translates to:
  /// **'A bottle of shampoo for regular hair care.'**
  String get aBottleOfShampooForRegularHair;

  /// No description provided for @aBottleOfEverydayBodyWash.
  ///
  /// In en, this message translates to:
  /// **'A bottle of everyday body wash.'**
  String get aBottleOfEverydayBodyWash;

  /// No description provided for @gentleCleanserAndMoisturizer.
  ///
  /// In en, this message translates to:
  /// **'Gentle cleanser and moisturizer.'**
  String get gentleCleanserAndMoisturizer;

  /// No description provided for @anEverydayBagForBooksAndSchool.
  ///
  /// In en, this message translates to:
  /// **'An everyday bag for books and school supplies.'**
  String get anEverydayBagForBooksAndSchool;

  /// No description provided for @aPairOfEverydaySchoolShoes.
  ///
  /// In en, this message translates to:
  /// **'A pair of everyday school shoes.'**
  String get aPairOfEverydaySchoolShoes;

  /// No description provided for @pensPencilsAndNotebooksForSchool.
  ///
  /// In en, this message translates to:
  /// **'Pens, pencils and notebooks for school.'**
  String get pensPencilsAndNotebooksForSchool;

  /// No description provided for @fruitCrackersAndADrinkForYour.
  ///
  /// In en, this message translates to:
  /// **'Fruit, crackers and a drink for your school day.'**
  String get fruitCrackersAndADrinkForYour;

  /// No description provided for @breadEggsAndFruitToPrepareLunch.
  ///
  /// In en, this message translates to:
  /// **'Bread, eggs and fruit to prepare lunch at home.'**
  String get breadEggsAndFruitToPrepareLunch;

  /// No description provided for @milkTeaWithChewyPearls.
  ///
  /// In en, this message translates to:
  /// **'Milk tea with chewy pearls.'**
  String get milkTeaWithChewyPearls;

  /// No description provided for @aLayeredChocolateAndPistachioTreat.
  ///
  /// In en, this message translates to:
  /// **'A layered chocolate and pistachio treat.'**
  String get aLayeredChocolateAndPistachioTreat;

  /// No description provided for @coconutRiceWithSambalAndTraditionalSides.
  ///
  /// In en, this message translates to:
  /// **'Coconut rice with sambal and traditional sides.'**
  String get coconutRiceWithSambalAndTraditionalSides;

  /// No description provided for @aServingOfChickenWithRiceAnd.
  ///
  /// In en, this message translates to:
  /// **'A serving of chicken with rice and soup.'**
  String get aServingOfChickenWithRiceAnd;

  /// No description provided for @aCafMadeSingleOriginCoffee.
  ///
  /// In en, this message translates to:
  /// **'A café-made single-origin coffee.'**
  String get aCafMadeSingleOriginCoffee;

  /// No description provided for @aSmallSelectionOfTraditionalKuih.
  ///
  /// In en, this message translates to:
  /// **'A small selection of traditional kuih.'**
  String get aSmallSelectionOfTraditionalKuih;

  /// No description provided for @freshlyPreparedSandwichesForAQuickMeal.
  ///
  /// In en, this message translates to:
  /// **'Freshly prepared sandwiches for a quick meal.'**
  String get freshlyPreparedSandwichesForAQuickMeal;

  /// No description provided for @aCupOfFreshlyCutFruit.
  ///
  /// In en, this message translates to:
  /// **'A cup of freshly cut fruit.'**
  String get aCupOfFreshlyCutFruit;

  /// No description provided for @aMainDishAndADrink.
  ///
  /// In en, this message translates to:
  /// **'A main dish and a drink.'**
  String get aMainDishAndADrink;

  /// No description provided for @oneMonthOfMusicStreaming.
  ///
  /// In en, this message translates to:
  /// **'One month of music streaming.'**
  String get oneMonthOfMusicStreaming;

  /// No description provided for @oneMonthOfVideoStreaming.
  ///
  /// In en, this message translates to:
  /// **'One month of video streaming.'**
  String get oneMonthOfVideoStreaming;

  /// No description provided for @accessToACollectionOfGamesFor.
  ///
  /// In en, this message translates to:
  /// **'Access to a collection of games for one month.'**
  String get accessToACollectionOfGamesFor;

  /// No description provided for @oneMonthOfAccessToADigital.
  ///
  /// In en, this message translates to:
  /// **'One month of access to a digital book library.'**
  String get oneMonthOfAccessToADigital;

  /// No description provided for @oneMonthOfExtraOnlineFileStorage.
  ///
  /// In en, this message translates to:
  /// **'One month of extra online file storage.'**
  String get oneMonthOfExtraOnlineFileStorage;

  /// No description provided for @oneMonthOfLanguageLessonsAndPractice.
  ///
  /// In en, this message translates to:
  /// **'One month of language lessons and practice.'**
  String get oneMonthOfLanguageLessonsAndPractice;

  /// No description provided for @oneMonthOfDigitalNewsAccess.
  ///
  /// In en, this message translates to:
  /// **'One month of digital news access.'**
  String get oneMonthOfDigitalNewsAccess;

  /// No description provided for @oneMonthOfAccessToOnlineStudy.
  ///
  /// In en, this message translates to:
  /// **'One month of access to online study materials.'**
  String get oneMonthOfAccessToOnlineStudy;

  /// No description provided for @aReadyToEatMealIncludingDelivery.
  ///
  /// In en, this message translates to:
  /// **'A ready-to-eat meal including delivery.'**
  String get aReadyToEatMealIncludingDelivery;

  /// No description provided for @aBreakfastMealIncludingDelivery.
  ///
  /// In en, this message translates to:
  /// **'A breakfast meal including delivery.'**
  String get aBreakfastMealIncludingDelivery;

  /// No description provided for @aMeatFreeLunchIncludingDelivery.
  ///
  /// In en, this message translates to:
  /// **'A meat-free lunch including delivery.'**
  String get aMeatFreeLunchIncludingDelivery;

  /// No description provided for @aSharedFamilyMealIncludingDelivery.
  ///
  /// In en, this message translates to:
  /// **'A shared family meal including delivery.'**
  String get aSharedFamilyMealIncludingDelivery;

  /// No description provided for @aMainDishAndSidesIncludingDelivery.
  ///
  /// In en, this message translates to:
  /// **'A main dish and sides including delivery.'**
  String get aMainDishAndSidesIncludingDelivery;

  /// No description provided for @aSmallGroceryOrderIncludingDelivery.
  ///
  /// In en, this message translates to:
  /// **'A small grocery order including delivery.'**
  String get aSmallGroceryOrderIncludingDelivery;

  /// No description provided for @admissionToOneMovieScreening.
  ///
  /// In en, this message translates to:
  /// **'Admission to one movie screening.'**
  String get admissionToOneMovieScreening;

  /// No description provided for @admissionToALiveShow.
  ///
  /// In en, this message translates to:
  /// **'Admission to a live show.'**
  String get admissionToALiveShow;

  /// No description provided for @aShortLocalTripPackage.
  ///
  /// In en, this message translates to:
  /// **'A short local trip package.'**
  String get aShortLocalTripPackage;

  /// No description provided for @oneGameOfBowlingWithShoeRental.
  ///
  /// In en, this message translates to:
  /// **'One game of bowling with shoe rental.'**
  String get oneGameOfBowlingWithShoeRental;

  /// No description provided for @admissionToALocalMuseum.
  ///
  /// In en, this message translates to:
  /// **'Admission to a local museum.'**
  String get admissionToALocalMuseum;

  /// No description provided for @aSingleInstructorLedClass.
  ///
  /// In en, this message translates to:
  /// **'A single instructor-led class.'**
  String get aSingleInstructorLedClass;

  /// No description provided for @aPaperbackStoryForLeisureReading.
  ///
  /// In en, this message translates to:
  /// **'A paperback story for leisure reading.'**
  String get aPaperbackStoryForLeisureReading;

  /// No description provided for @aNewStoryToReadInYour.
  ///
  /// In en, this message translates to:
  /// **'A new story to read in your free time.'**
  String get aNewStoryToReadInYour;

  /// No description provided for @aTabletopGameToPlayWithFamily.
  ///
  /// In en, this message translates to:
  /// **'A tabletop game to play with family or friends.'**
  String get aTabletopGameToPlayWithFamily;

  /// No description provided for @aRacketAndShuttlecocksForGamesWith.
  ///
  /// In en, this message translates to:
  /// **'A racket and shuttlecocks for games with friends.'**
  String get aRacketAndShuttlecocksForGamesWith;

  /// No description provided for @aBasicHaircutAtALocalSalon.
  ///
  /// In en, this message translates to:
  /// **'A basic haircut at a local salon.'**
  String get aBasicHaircutAtALocalSalon;

  /// No description provided for @aWashAndDryLoadOfEveryday.
  ///
  /// In en, this message translates to:
  /// **'A wash-and-dry load of everyday clothes.'**
  String get aWashAndDryLoadOfEveryday;

  /// No description provided for @aBasicPhoneRepairService.
  ///
  /// In en, this message translates to:
  /// **'A basic phone repair service.'**
  String get aBasicPhoneRepairService;

  /// No description provided for @oneGuidedAcademicTuitionSession.
  ///
  /// In en, this message translates to:
  /// **'One guided academic tuition session.'**
  String get oneGuidedAcademicTuitionSession;

  /// No description provided for @aBasicHouseholdCleaningSession.
  ///
  /// In en, this message translates to:
  /// **'A basic household cleaning session.'**
  String get aBasicHouseholdCleaningSession;

  /// No description provided for @basicPlumbingOrElectricalCallOut.
  ///
  /// In en, this message translates to:
  /// **'Basic plumbing or electrical call-out.'**
  String get basicPlumbingOrElectricalCallOut;

  /// No description provided for @flexibleSupervisedChildcareSupport.
  ///
  /// In en, this message translates to:
  /// **'Flexible supervised childcare support.'**
  String get flexibleSupervisedChildcareSupport;

  /// No description provided for @supportAVerifiedLocalCommunityProgramme.
  ///
  /// In en, this message translates to:
  /// **'Support a verified local community programme.'**
  String get supportAVerifiedLocalCommunityProgramme;

  /// No description provided for @aMonthlyRentalForIndependentLiving.
  ///
  /// In en, this message translates to:
  /// **'A monthly rental for independent living.'**
  String get aMonthlyRentalForIndependentLiving;

  /// No description provided for @compactCityLivingNearTransit.
  ///
  /// In en, this message translates to:
  /// **'Compact city living near transit.'**
  String get compactCityLivingNearTransit;

  /// No description provided for @aHomeWithPurchaseAndInstalmentOptions.
  ///
  /// In en, this message translates to:
  /// **'A home with purchase and instalment options.'**
  String get aHomeWithPurchaseAndInstalmentOptions;

  /// No description provided for @aModestFreeholdHomeWithRoomTo.
  ///
  /// In en, this message translates to:
  /// **'A modest freehold home with room to grow.'**
  String get aModestFreeholdHomeWithRoomTo;

  /// No description provided for @aPracticalFamilyTerraceHouse.
  ///
  /// In en, this message translates to:
  /// **'A practical family terrace house.'**
  String get aPracticalFamilyTerraceHouse;

  /// No description provided for @aRentedCondominiumWithSharedFacilities.
  ///
  /// In en, this message translates to:
  /// **'A rented condominium with shared facilities.'**
  String get aRentedCondominiumWithSharedFacilities;

  /// No description provided for @aPrestigeHomeForAResilientHousehold.
  ///
  /// In en, this message translates to:
  /// **'A prestige home for a resilient household.'**
  String get aPrestigeHomeForAResilientHousehold;

  /// No description provided for @fuelEfficientEverydayTransport.
  ///
  /// In en, this message translates to:
  /// **'Fuel-efficient everyday transport.'**
  String get fuelEfficientEverydayTransport;

  /// No description provided for @comfortAndBootSpaceForTheFamily.
  ///
  /// In en, this message translates to:
  /// **'Comfort and boot space for the family.'**
  String get comfortAndBootSpaceForTheFamily;

  /// No description provided for @anEverydayVehicleWithPurchaseAndInstalment.
  ///
  /// In en, this message translates to:
  /// **'An everyday vehicle with purchase and instalment options.'**
  String get anEverydayVehicleWithPurchaseAndInstalment;

  /// No description provided for @electricDrivingWithLowerRoutineFuelCost.
  ///
  /// In en, this message translates to:
  /// **'Electric driving with lower routine fuel cost.'**
  String get electricDrivingWithLowerRoutineFuelCost;

  /// No description provided for @riceVegetablesProteinAndStaples.
  ///
  /// In en, this message translates to:
  /// **'Rice, vegetables, protein and staples.'**
  String get riceVegetablesProteinAndStaples;

  /// No description provided for @largerValueHouseholdPantryBundle.
  ///
  /// In en, this message translates to:
  /// **'Larger-value household pantry bundle.'**
  String get largerValueHouseholdPantryBundle;

  /// No description provided for @a5KgBagOfRiceFor.
  ///
  /// In en, this message translates to:
  /// **'A 5 kg bag of rice for home cooking.'**
  String get a5KgBagOfRiceFor;

  /// No description provided for @a2KgBottleOfCookingOil.
  ///
  /// In en, this message translates to:
  /// **'A 2 kg bottle of cooking oil.'**
  String get a2KgBottleOfCookingOil;

  /// No description provided for @aPackOfTenEggs.
  ///
  /// In en, this message translates to:
  /// **'A pack of ten eggs.'**
  String get aPackOfTenEggs;

  /// No description provided for @aLoafOfSlicedBread.
  ///
  /// In en, this message translates to:
  /// **'A loaf of sliced bread.'**
  String get aLoafOfSlicedBread;

  /// No description provided for @a1LitreCartonOfMilk.
  ///
  /// In en, this message translates to:
  /// **'A 1 litre carton of milk.'**
  String get a1LitreCartonOfMilk;

  /// No description provided for @aSelectionOfFreshVegetables.
  ///
  /// In en, this message translates to:
  /// **'A selection of fresh vegetables.'**
  String get aSelectionOfFreshVegetables;

  /// No description provided for @a1KgPortionOfFreshChicken.
  ///
  /// In en, this message translates to:
  /// **'A 1 kg portion of fresh chicken.'**
  String get a1KgPortionOfFreshChicken;

  /// No description provided for @aSingleLocalBusJourney.
  ///
  /// In en, this message translates to:
  /// **'A single local bus journey.'**
  String get aSingleLocalBusJourney;

  /// No description provided for @aSingleLocalTrainJourney.
  ///
  /// In en, this message translates to:
  /// **'A single local train journey.'**
  String get aSingleLocalTrainJourney;

  /// No description provided for @predictablePublicTransportSpending.
  ///
  /// In en, this message translates to:
  /// **'Predictable public-transport spending.'**
  String get predictablePublicTransportSpending;

  /// No description provided for @aFuelTopUpForEverydayDriving.
  ///
  /// In en, this message translates to:
  /// **'A fuel top-up for everyday driving.'**
  String get aFuelTopUpForEverydayDriving;

  /// No description provided for @aShortParkingSession.
  ///
  /// In en, this message translates to:
  /// **'A short parking session.'**
  String get aShortParkingSession;

  /// No description provided for @aShortLocalRideHailingJourney.
  ///
  /// In en, this message translates to:
  /// **'A short local ride-hailing journey.'**
  String get aShortLocalRideHailingJourney;

  /// No description provided for @preventiveMaintenanceBeforeABreakdown.
  ///
  /// In en, this message translates to:
  /// **'Preventive maintenance before a breakdown.'**
  String get preventiveMaintenanceBeforeABreakdown;

  /// No description provided for @primaryCareConsultationAndBasicMedicine.
  ///
  /// In en, this message translates to:
  /// **'Primary-care consultation and basic medicine.'**
  String get primaryCareConsultationAndBasicMedicine;

  /// No description provided for @routineExaminationAndCleaning.
  ///
  /// In en, this message translates to:
  /// **'Routine examination and cleaning.'**
  String get routineExaminationAndCleaning;

  /// No description provided for @aRoutineVisionExamination.
  ///
  /// In en, this message translates to:
  /// **'A routine vision examination.'**
  String get aRoutineVisionExamination;

  /// No description provided for @aBasicFrameAndPrescriptionLenses.
  ///
  /// In en, this message translates to:
  /// **'A basic frame and prescription lenses.'**
  String get aBasicFrameAndPrescriptionLenses;

  /// No description provided for @basicDressingsAndSuppliesForMinorInjuries.
  ///
  /// In en, this message translates to:
  /// **'Basic dressings and supplies for minor injuries.'**
  String get basicDressingsAndSuppliesForMinorInjuries;

  /// No description provided for @aDigitalThermometerForCheckingTemperature.
  ///
  /// In en, this message translates to:
  /// **'A digital thermometer for checking temperature.'**
  String get aDigitalThermometerForCheckingTemperature;

  /// No description provided for @oneMonthOfHouseholdElectricityUsage.
  ///
  /// In en, this message translates to:
  /// **'One month of household electricity usage.'**
  String get oneMonthOfHouseholdElectricityUsage;

  /// No description provided for @oneMonthOfHouseholdWaterUsage.
  ///
  /// In en, this message translates to:
  /// **'One month of household water usage.'**
  String get oneMonthOfHouseholdWaterUsage;

  /// No description provided for @aHouseholdCookingGasTopUpFor.
  ///
  /// In en, this message translates to:
  /// **'A household cooking gas top-up for the month.'**
  String get aHouseholdCookingGasTopUpFor;

  /// No description provided for @oneMonthOfHouseholdConnectivity.
  ///
  /// In en, this message translates to:
  /// **'One month of household connectivity.'**
  String get oneMonthOfHouseholdConnectivity;

  /// No description provided for @aPrepaidDataTopUpForStaying.
  ///
  /// In en, this message translates to:
  /// **'A prepaid data top-up for staying connected.'**
  String get aPrepaidDataTopUpForStaying;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {arg0}'**
  String welcome(String arg0);

  /// No description provided for @welcomeToRinggitSavvy.
  ///
  /// In en, this message translates to:
  /// **'Welcome to RinggitSavvy'**
  String get welcomeToRinggitSavvy;

  /// No description provided for @buildAHomeBuildResilience.
  ///
  /// In en, this message translates to:
  /// **'Build a home.\nBuild resilience.'**
  String get buildAHomeBuildResilience;

  /// No description provided for @mALAYSIANMONEYSIM.
  ///
  /// In en, this message translates to:
  /// **'MALAYSIAN MONEY SIM'**
  String get mALAYSIANMONEYSIM;

  /// No description provided for @chooseHowYouWantToPlay.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to play.'**
  String get chooseHowYouWantToPlay;

  /// No description provided for @playAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Play as guest'**
  String get playAsGuest;

  /// No description provided for @playingAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Playing as guest'**
  String get playingAsGuest;

  /// No description provided for @guestProgressLastsOnlyForThisSession.
  ///
  /// In en, this message translates to:
  /// **'Guest progress lasts only for this session.'**
  String get guestProgressLastsOnlyForThisSession;

  /// No description provided for @createAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAnAccount;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @enterAValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get enterAValidEmail;

  /// No description provided for @useAtLeast6Characters.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters'**
  String get useAtLeast6Characters;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @alreadyHaveAnAccountLogIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get alreadyHaveAnAccountLogIn;

  /// No description provided for @newHereRegister.
  ///
  /// In en, this message translates to:
  /// **'New here? Register'**
  String get newHereRegister;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @accountSignInNeedsSupabaseConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Account sign in needs Supabase configuration.'**
  String get accountSignInNeedsSupabaseConfiguration;

  /// No description provided for @checkYourEmailToConfirmYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Check your email to confirm your account, then log in.'**
  String get checkYourEmailToConfirmYourAccount;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed: {arg0}'**
  String signInFailed(String arg0);

  /// No description provided for @googleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign in failed: {arg0}'**
  String googleSignInFailed(String arg0);

  /// No description provided for @ifAnAccountExistsForThisEmail.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for this email, you will receive a password reset link. Check your inbox and spam folder.'**
  String get ifAnAccountExistsForThisEmail;

  /// No description provided for @couldNotSendTheResetEmailCheck.
  ///
  /// In en, this message translates to:
  /// **'Could not send the reset email. Check your connection and try again.'**
  String get couldNotSendTheResetEmailCheck;

  /// No description provided for @couldNotCompleteThisRequestCheckYour.
  ///
  /// In en, this message translates to:
  /// **'Could not complete this request. Check your connection and try again.'**
  String get couldNotCompleteThisRequestCheckYour;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordUpdated;

  /// No description provided for @resetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetYourPassword;

  /// No description provided for @yourNewPasswordIsReadyToUse.
  ///
  /// In en, this message translates to:
  /// **'Your new password is ready to use.'**
  String get yourNewPasswordIsReadyToUse;

  /// No description provided for @continueToRinggitSavvy.
  ///
  /// In en, this message translates to:
  /// **'Continue to RinggitSavvy'**
  String get continueToRinggitSavvy;

  /// No description provided for @openAValidResetLinkFromYour.
  ///
  /// In en, this message translates to:
  /// **'Open a valid reset link from your email to choose a new password.'**
  String get openAValidResetLinkFromYour;

  /// No description provided for @openAValidPasswordResetLinkFrom.
  ///
  /// In en, this message translates to:
  /// **'Open a valid password reset link from your email.'**
  String get openAValidPasswordResetLinkFrom;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get updatePassword;

  /// No description provided for @backToLogIn.
  ///
  /// In en, this message translates to:
  /// **'Back to log in'**
  String get backToLogIn;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @yourResetSessionHasExpiredRequestA.
  ///
  /// In en, this message translates to:
  /// **'Your reset session has expired. Request a new reset email.'**
  String get yourResetSessionHasExpiredRequestA;

  /// No description provided for @thisResetLinkIsInvalidOrHas.
  ///
  /// In en, this message translates to:
  /// **'This reset link is invalid or has expired. Request a new reset email.'**
  String get thisResetLinkIsInvalidOrHas;

  /// No description provided for @invalidLoginCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid login credentials'**
  String get invalidLoginCredentials;

  /// No description provided for @emailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Email not confirmed'**
  String get emailNotConfirmed;

  /// No description provided for @userAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'User already registered'**
  String get userAlreadyRegistered;

  /// No description provided for @signupRequiresAValidPassword.
  ///
  /// In en, this message translates to:
  /// **'Signup requires a valid password'**
  String get signupRequiresAValidPassword;

  /// No description provided for @emailRateLimitExceeded.
  ///
  /// In en, this message translates to:
  /// **'Email rate limit exceeded'**
  String get emailRateLimitExceeded;

  /// No description provided for @couldNotRestoreYourGame.
  ///
  /// In en, this message translates to:
  /// **'Could not restore your game'**
  String get couldNotRestoreYourGame;

  /// No description provided for @retryLoading.
  ///
  /// In en, this message translates to:
  /// **'Retry loading'**
  String get retryLoading;

  /// No description provided for @couldNotLoadYourSavedGameCheck.
  ///
  /// In en, this message translates to:
  /// **'Could not load your saved game. Check your connection and the game_saves table permissions, then retry. Your cloud save has not been replaced.'**
  String get couldNotLoadYourSavedGameCheck;

  /// No description provided for @restoreYourSavedGameBeforeStartingA.
  ///
  /// In en, this message translates to:
  /// **'Restore your saved game before starting a new one.'**
  String get restoreYourSavedGameBeforeStartingA;

  /// No description provided for @manageAHouseholdMonthByMonthYour.
  ///
  /// In en, this message translates to:
  /// **'Manage a household month by month. Your choices shape your bank balance, home and future.'**
  String get manageAHouseholdMonthByMonthYour;

  /// No description provided for @householdName.
  ///
  /// In en, this message translates to:
  /// **'Household name'**
  String get householdName;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @under18YouReceiveAParentalAllowance.
  ///
  /// In en, this message translates to:
  /// **'Under 18: you receive a parental allowance and age-appropriate expenses and quests.'**
  String get under18YouReceiveAParentalAllowance;

  /// No description provided for @message18YouIndependentlyManageHouseholdIncomeBills.
  ///
  /// In en, this message translates to:
  /// **'18+: you independently manage household income, bills, assets and debt.'**
  String get message18YouIndependentlyManageHouseholdIncomeBills;

  /// No description provided for @chooseAHouseholdClass.
  ///
  /// In en, this message translates to:
  /// **'Choose a household class'**
  String get chooseAHouseholdClass;

  /// No description provided for @yourMonthlyAllowanceIsRandomizedBetweenRM150.
  ///
  /// In en, this message translates to:
  /// **'Your monthly allowance varies by age and household tier. Each month the game picks an amount within the displayed range.'**
  String get yourMonthlyAllowanceIsRandomizedBetweenRM150;

  /// No description provided for @averageForPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Average for {arg0} · {arg1} per month'**
  String averageForPerMonth(String arg0, String arg1);

  /// No description provided for @chooseOneOfThreeOccupations.
  ///
  /// In en, this message translates to:
  /// **'Choose one of three occupations'**
  String get chooseOneOfThreeOccupations;

  /// No description provided for @illustrativeGameRolesIncomeFollowsYourHousehold.
  ///
  /// In en, this message translates to:
  /// **'Salary is based on your occupation. Your household class sets your starting household scenario.'**
  String get illustrativeGameRolesIncomeFollowsYourHousehold;

  /// No description provided for @startHousehold.
  ///
  /// In en, this message translates to:
  /// **'Start household'**
  String get startHousehold;

  /// No description provided for @retailFBStaff.
  ///
  /// In en, this message translates to:
  /// **'Retail & F&B staff'**
  String get retailFBStaff;

  /// No description provided for @retailFBManager.
  ///
  /// In en, this message translates to:
  /// **'Retail & F&B manager'**
  String get retailFBManager;

  /// No description provided for @salesDirector.
  ///
  /// In en, this message translates to:
  /// **'Sales director'**
  String get salesDirector;

  /// No description provided for @warehouseDeliveryWorker.
  ///
  /// In en, this message translates to:
  /// **'Warehouse & delivery worker'**
  String get warehouseDeliveryWorker;

  /// No description provided for @technicalLogisticsSpecialist.
  ///
  /// In en, this message translates to:
  /// **'Technical & logistics specialist'**
  String get technicalLogisticsSpecialist;

  /// No description provided for @seniorTechnologySpecialist.
  ///
  /// In en, this message translates to:
  /// **'Senior technology specialist'**
  String get seniorTechnologySpecialist;

  /// No description provided for @customerServiceAdminAssistant.
  ///
  /// In en, this message translates to:
  /// **'Customer service & admin assistant'**
  String get customerServiceAdminAssistant;

  /// No description provided for @businessFinanceExecutive.
  ///
  /// In en, this message translates to:
  /// **'Business & finance executive'**
  String get businessFinanceExecutive;

  /// No description provided for @studentParentalAllowance.
  ///
  /// In en, this message translates to:
  /// **'Student (parental allowance)'**
  String get studentParentalAllowance;

  /// No description provided for @allowanceMode.
  ///
  /// In en, this message translates to:
  /// **'Allowance mode'**
  String get allowanceMode;

  /// No description provided for @career.
  ///
  /// In en, this message translates to:
  /// **'{arg0} career'**
  String career(String arg0);

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @spending.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get spending;

  /// No description provided for @shop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// No description provided for @quests.
  ///
  /// In en, this message translates to:
  /// **'Quests'**
  String get quests;

  /// No description provided for @assets.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get assets;

  /// No description provided for @resetProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset progress'**
  String get resetProgress;

  /// No description provided for @resetProgress2.
  ///
  /// In en, this message translates to:
  /// **'Reset progress?'**
  String get resetProgress2;

  /// No description provided for @returnToHouseholdSetupAndStartAgain.
  ///
  /// In en, this message translates to:
  /// **'Return to household setup and start again. Your current household progress will be lost.'**
  String get returnToHouseholdSetupAndStartAgain;

  /// No description provided for @returnToHouseholdSetupStartingANew.
  ///
  /// In en, this message translates to:
  /// **'Return to household setup. Starting a new household will replace your saved game. Your account and past spending history will be kept.'**
  String get returnToHouseholdSetupStartingANew;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @colorTheme.
  ///
  /// In en, this message translates to:
  /// **'Color theme'**
  String get colorTheme;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @yellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get yellow;

  /// No description provided for @blue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get blue;

  /// No description provided for @green.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get green;

  /// No description provided for @pink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get pink;

  /// No description provided for @purple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get purple;

  /// No description provided for @orange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get orange;

  /// No description provided for @red.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get red;

  /// No description provided for @black.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get black;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'{arg0} · {arg1}%'**
  String message(String arg0, String arg1);

  /// No description provided for @spendingHistory.
  ///
  /// In en, this message translates to:
  /// **'Spending history'**
  String get spendingHistory;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @exitGuestGame.
  ///
  /// In en, this message translates to:
  /// **'Exit guest game'**
  String get exitGuestGame;

  /// No description provided for @howToPlay.
  ///
  /// In en, this message translates to:
  /// **'How to play'**
  String get howToPlay;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month {arg0} · {arg1}'**
  String month(String arg0, String arg1);

  /// No description provided for @month2.
  ///
  /// In en, this message translates to:
  /// **'Month {arg0}'**
  String month2(String arg0);

  /// No description provided for @allowanceMonth.
  ///
  /// In en, this message translates to:
  /// **'Allowance month {arg0}'**
  String allowanceMonth(String arg0);

  /// No description provided for @yourHouseholdCommandCentre.
  ///
  /// In en, this message translates to:
  /// **'Your household command centre'**
  String get yourHouseholdCommandCentre;

  /// No description provided for @bANKBALANCE.
  ///
  /// In en, this message translates to:
  /// **'BANK BALANCE'**
  String get bANKBALANCE;

  /// No description provided for @allowance.
  ///
  /// In en, this message translates to:
  /// **'Allowance'**
  String get allowance;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @month3.
  ///
  /// In en, this message translates to:
  /// **'{arg0} {arg1} / month'**
  String month3(String arg0, String arg1);

  /// No description provided for @healthScore.
  ///
  /// In en, this message translates to:
  /// **'Health score'**
  String get healthScore;

  /// No description provided for @householdClass.
  ///
  /// In en, this message translates to:
  /// **'Household class'**
  String get householdClass;

  /// No description provided for @spentThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Spent this month'**
  String get spentThisMonth;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level {arg0} · {arg1}'**
  String level(String arg0, String arg1);

  /// No description provided for @threeConsecutiveScores80CanPromoteYour.
  ///
  /// In en, this message translates to:
  /// **'Three consecutive scores ≥80 can promote your class; three below 35 can demote it.'**
  String get threeConsecutiveScores80CanPromoteYour;

  /// No description provided for @viewSpendingHistory.
  ///
  /// In en, this message translates to:
  /// **'View spending history'**
  String get viewSpendingHistory;

  /// No description provided for @endMonthCalculateResults.
  ///
  /// In en, this message translates to:
  /// **'End month & calculate results'**
  String get endMonthCalculateResults;

  /// No description provided for @guestSessionProgressResetsWhenYouReload.
  ///
  /// In en, this message translates to:
  /// **'Guest session · progress resets when you reload'**
  String get guestSessionProgressResetsWhenYouReload;

  /// No description provided for @cloudSavesAreNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Cloud saves are not configured'**
  String get cloudSavesAreNotConfigured;

  /// No description provided for @savingProgress.
  ///
  /// In en, this message translates to:
  /// **'Saving progress…'**
  String get savingProgress;

  /// No description provided for @cloudSaveConnected.
  ///
  /// In en, this message translates to:
  /// **'Cloud save connected'**
  String get cloudSaveConnected;

  /// No description provided for @cloudSaveUnavailableLogInOrRetry.
  ///
  /// In en, this message translates to:
  /// **'Cloud save unavailable · log in or retry'**
  String get cloudSaveUnavailableLogInOrRetry;

  /// No description provided for @cloudSaveFailedRetryBeforeReloading.
  ///
  /// In en, this message translates to:
  /// **'Cloud save failed · retry before reloading'**
  String get cloudSaveFailedRetryBeforeReloading;

  /// No description provided for @retryCloudSave.
  ///
  /// In en, this message translates to:
  /// **'Retry cloud save'**
  String get retryCloudSave;

  /// No description provided for @cloudSaveIsUnavailableRetryLoadingYour.
  ///
  /// In en, this message translates to:
  /// **'Cloud save is unavailable. Retry loading your account first.'**
  String get cloudSaveIsUnavailableRetryLoadingYour;

  /// No description provided for @logInAgainToSaveYourProgress.
  ///
  /// In en, this message translates to:
  /// **'Log in again to save your progress.'**
  String get logInAgainToSaveYourProgress;

  /// No description provided for @accountChangedBeforeSaving.
  ///
  /// In en, this message translates to:
  /// **'Account changed before saving.'**
  String get accountChangedBeforeSaving;

  /// No description provided for @couldNotLoadSavedSpendingHistory.
  ///
  /// In en, this message translates to:
  /// **'Could not load saved spending history.'**
  String get couldNotLoadSavedSpendingHistory;

  /// No description provided for @yourMonthlyResultIsAvailableInThis.
  ///
  /// In en, this message translates to:
  /// **'Your monthly result is available in this session, but spending history could not sync to the cloud.'**
  String get yourMonthlyResultIsAvailableInThis;

  /// No description provided for @releaseSpending.
  ///
  /// In en, this message translates to:
  /// **'Spending and receipts'**
  String get releaseSpending;

  /// No description provided for @releaseSpendingBody.
  ///
  /// In en, this message translates to:
  /// **'Check your projected net, filter purchases and review refunds. Tap the pencil on your Home portrait to change your avatar.'**
  String get releaseSpendingBody;

  /// No description provided for @spendShare.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of income spent'**
  String spendShare(String percent);

  /// No description provided for @spendNoIncome.
  ///
  /// In en, this message translates to:
  /// **'No income this month'**
  String get spendNoIncome;

  /// No description provided for @purchaseSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Purchases shown'**
  String get purchaseSubtotal;

  /// No description provided for @purchaseOutside.
  ///
  /// In en, this message translates to:
  /// **'Other spending this month'**
  String get purchaseOutside;

  /// No description provided for @purchaseCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get purchaseCategories;

  /// No description provided for @purchaseNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get purchaseNewest;

  /// No description provided for @purchaseHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest total'**
  String get purchaseHighest;

  /// No description provided for @purchaseLowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest total'**
  String get purchaseLowest;

  /// No description provided for @purchaseRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get purchaseRefund;

  /// No description provided for @purchaseUnit.
  ///
  /// In en, this message translates to:
  /// **'Price paid per item'**
  String get purchaseUnit;

  /// No description provided for @purchaseDeposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit paid'**
  String get purchaseDeposit;

  /// No description provided for @purchaseRent.
  ///
  /// In en, this message translates to:
  /// **'Rent paid'**
  String get purchaseRent;

  /// No description provided for @purchaseFull.
  ///
  /// In en, this message translates to:
  /// **'Paid in full'**
  String get purchaseFull;

  /// No description provided for @purchaseDetails.
  ///
  /// In en, this message translates to:
  /// **'Payment details'**
  String get purchaseDetails;

  /// No description provided for @monthlySpending.
  ///
  /// In en, this message translates to:
  /// **'Monthly spending'**
  String get monthlySpending;

  /// No description provided for @coverYourMonthlyEssentialsToBuildYour.
  ///
  /// In en, this message translates to:
  /// **'Cover your monthly essentials to build your health score. Purchases appear here automatically.'**
  String get coverYourMonthlyEssentialsToBuildYour;

  /// No description provided for @spentSoFar.
  ///
  /// In en, this message translates to:
  /// **'Spent so far'**
  String get spentSoFar;

  /// No description provided for @monthlyIncomeLessSpendingSoFar.
  ///
  /// In en, this message translates to:
  /// **'Monthly income less spending so far'**
  String get monthlyIncomeLessSpendingSoFar;

  /// No description provided for @spendingByCategory.
  ///
  /// In en, this message translates to:
  /// **'Spending by category'**
  String get spendingByCategory;

  /// No description provided for @noSpendingYetMakeAPurchaseTo.
  ///
  /// In en, this message translates to:
  /// **'No spending yet. Make a purchase to see your category breakdown.'**
  String get noSpendingYetMakeAPurchaseTo;

  /// No description provided for @currentMonthSPurchasesMonthEndCosts.
  ///
  /// In en, this message translates to:
  /// **'Current month’s purchases. Month-end costs are shown in history.'**
  String get currentMonthSPurchasesMonthEndCosts;

  /// No description provided for @spendingPieChartTotalSeeCategoryAmounts.
  ///
  /// In en, this message translates to:
  /// **'Spending pie chart. Total {arg0}. See category amounts and percentages below.'**
  String spendingPieChartTotalSeeCategoryAmounts(String arg0);

  /// No description provided for @viewInflationByCategory.
  ///
  /// In en, this message translates to:
  /// **'View inflation by category'**
  String get viewInflationByCategory;

  /// No description provided for @loans.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get loans;

  /// No description provided for @dueAtMonthEnd.
  ///
  /// In en, this message translates to:
  /// **'{arg0} due at month end'**
  String dueAtMonthEnd(String arg0);

  /// No description provided for @incomeAfterPurchasesAndLoanRepayments.
  ///
  /// In en, this message translates to:
  /// **'Income after purchases and loan repayments · {arg0}'**
  String incomeAfterPurchasesAndLoanRepayments(String arg0);

  /// No description provided for @loansAreUnavailableToPlayersUnder18.
  ///
  /// In en, this message translates to:
  /// **'Loans are unavailable to players under 18.'**
  String get loansAreUnavailableToPlayersUnder18;

  /// No description provided for @viewLoans.
  ///
  /// In en, this message translates to:
  /// **'View loans'**
  String get viewLoans;

  /// No description provided for @essentialTargetsAreMonthlyGameGoalsExtra.
  ///
  /// In en, this message translates to:
  /// **'Essential targets are monthly game goals. Extra spending above a target earns no extra coverage. Month-end costs appear in spending history.'**
  String get essentialTargetsAreMonthlyGameGoalsExtra;

  /// No description provided for @noMinimumRM000TargetCovered.
  ///
  /// In en, this message translates to:
  /// **'No minimum · RM 0.00 target\nCovered by parents or guardians'**
  String get noMinimumRM000TargetCovered;

  /// No description provided for @essentialCoveredTarget.
  ///
  /// In en, this message translates to:
  /// **'Essential covered · {arg0} target'**
  String essentialCoveredTarget(String arg0);

  /// No description provided for @essentialStillNeeded.
  ///
  /// In en, this message translates to:
  /// **'Essential · {arg0} still needed'**
  String essentialStillNeeded(String arg0);

  /// No description provided for @thisMonthSPurchases.
  ///
  /// In en, this message translates to:
  /// **'This month’s purchases'**
  String get thisMonthSPurchases;

  /// No description provided for @techAccessories.
  ///
  /// In en, this message translates to:
  /// **'Tech Accessories'**
  String get techAccessories;

  /// No description provided for @fashionApparel.
  ///
  /// In en, this message translates to:
  /// **'Fashion & Apparel'**
  String get fashionApparel;

  /// No description provided for @beautySkincare.
  ///
  /// In en, this message translates to:
  /// **'Beauty & Skincare'**
  String get beautySkincare;

  /// No description provided for @foodSnacks.
  ///
  /// In en, this message translates to:
  /// **'Food & Snacks'**
  String get foodSnacks;

  /// No description provided for @subscriptionServices.
  ///
  /// In en, this message translates to:
  /// **'Subscription Services'**
  String get subscriptionServices;

  /// No description provided for @foodDelivery.
  ///
  /// In en, this message translates to:
  /// **'Food Delivery'**
  String get foodDelivery;

  /// No description provided for @entertainmentExperiences.
  ///
  /// In en, this message translates to:
  /// **'Entertainment & Experiences'**
  String get entertainmentExperiences;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @homes.
  ///
  /// In en, this message translates to:
  /// **'Homes'**
  String get homes;

  /// No description provided for @cars.
  ///
  /// In en, this message translates to:
  /// **'Cars'**
  String get cars;

  /// No description provided for @groceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get groceries;

  /// No description provided for @transport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get transport;

  /// No description provided for @healthcare.
  ///
  /// In en, this message translates to:
  /// **'Healthcare'**
  String get healthcare;

  /// No description provided for @utilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get utilities;

  /// No description provided for @assetPayments.
  ///
  /// In en, this message translates to:
  /// **'Asset payments'**
  String get assetPayments;

  /// No description provided for @loanRepayments.
  ///
  /// In en, this message translates to:
  /// **'Loan repayments'**
  String get loanRepayments;

  /// No description provided for @lifeEvent.
  ///
  /// In en, this message translates to:
  /// **'Life event'**
  String get lifeEvent;

  /// No description provided for @utilityReceiptMonth.
  ///
  /// In en, this message translates to:
  /// **'Utility receipt · Month {arg0}'**
  String utilityReceiptMonth(String arg0);

  /// No description provided for @uTIL.
  ///
  /// In en, this message translates to:
  /// **'UTIL-{arg0} · {arg1}'**
  String uTIL(String arg0, String arg1);

  /// No description provided for @pAID.
  ///
  /// In en, this message translates to:
  /// **'PAID'**
  String get pAID;

  /// No description provided for @pAYMENTREQUIRED.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT REQUIRED'**
  String get pAYMENTREQUIRED;

  /// No description provided for @noHomeOwnedOrRentedNoUtility.
  ///
  /// In en, this message translates to:
  /// **'No home owned or rented. No utility fees apply.'**
  String get noHomeOwnedOrRentedNoUtility;

  /// No description provided for @monthlyUtilitiesForFeesUpdateWhenYou.
  ///
  /// In en, this message translates to:
  /// **'Monthly utilities for {arg0}. Fees update when you move home; payments already made this month remain credited.'**
  String monthlyUtilitiesForFeesUpdateWhenYou(String arg0);

  /// No description provided for @dOSMCPIBasePricesSep2026.
  ///
  /// In en, this message translates to:
  /// **'DOSM CPI: {arg0} · Base prices: Sep 2026'**
  String dOSMCPIBasePricesSep2026(String arg0);

  /// No description provided for @electricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get electricity;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get water;

  /// No description provided for @cookingGas2.
  ///
  /// In en, this message translates to:
  /// **'Cooking gas'**
  String get cookingGas2;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @paymentsCredited.
  ///
  /// In en, this message translates to:
  /// **'Payments credited'**
  String get paymentsCredited;

  /// No description provided for @outstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get outstanding;

  /// No description provided for @utilitiesSettledForThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Utilities settled for this month.'**
  String get utilitiesSettledForThisMonth;

  /// No description provided for @settleThisReceiptBeforeEndingTheMonth.
  ///
  /// In en, this message translates to:
  /// **'Settle this receipt before ending the month. Utility purchases count towards this bill.'**
  String get settleThisReceiptBeforeEndingTheMonth;

  /// No description provided for @insufficientFundsPayingWillMakeYourBank.
  ///
  /// In en, this message translates to:
  /// **'Insufficient funds: paying will make your bank balance negative.'**
  String get insufficientFundsPayingWillMakeYourBank;

  /// No description provided for @utilityReceiptPaid.
  ///
  /// In en, this message translates to:
  /// **'Utility receipt paid.'**
  String get utilityReceiptPaid;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay {arg0}'**
  String pay(String arg0);

  /// No description provided for @payYourUtilityReceiptBeforeEndingThe.
  ///
  /// In en, this message translates to:
  /// **'Pay your utility receipt before ending the month.'**
  String get payYourUtilityReceiptBeforeEndingThe;

  /// No description provided for @payYourUtilityReceiptOnHomeBefore.
  ///
  /// In en, this message translates to:
  /// **'Pay your utility receipt on Home before ending the month.'**
  String get payYourUtilityReceiptOnHomeBefore;

  /// No description provided for @utilitiesApplyOnlyWhenYouOwnOr.
  ///
  /// In en, this message translates to:
  /// **'Utilities apply only when you own or rent a home.'**
  String get utilitiesApplyOnlyWhenYouOwnOr;

  /// No description provided for @goodsServices.
  ///
  /// In en, this message translates to:
  /// **'Goods & services'**
  String get goodsServices;

  /// No description provided for @browseEverydayGoodsServicesAndHouseholdAssets.
  ///
  /// In en, this message translates to:
  /// **'Browse everyday goods, services and household assets.'**
  String get browseEverydayGoodsServicesAndHouseholdAssets;

  /// No description provided for @browseSchoolEssentialsSnacksHobbiesAndEveryday.
  ///
  /// In en, this message translates to:
  /// **'Browse school essentials, snacks, hobbies and everyday purchases.'**
  String get browseSchoolEssentialsSnacksHobbiesAndEveryday;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @mo.
  ///
  /// In en, this message translates to:
  /// **'{arg0}/mo'**
  String mo(String arg0);

  /// No description provided for @previousShopPage.
  ///
  /// In en, this message translates to:
  /// **'Previous shop page'**
  String get previousShopPage;

  /// No description provided for @nextShopPage.
  ///
  /// In en, this message translates to:
  /// **'Next shop page'**
  String get nextShopPage;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {arg0} of {arg1}'**
  String pageOf(String arg0, String arg1);

  /// No description provided for @addedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'{arg0} added successfully.'**
  String addedSuccessfully(String arg0);

  /// No description provided for @payInFull.
  ///
  /// In en, this message translates to:
  /// **'Pay in full · {arg0}'**
  String payInFull(String arg0);

  /// No description provided for @message10DepositMo.
  ///
  /// In en, this message translates to:
  /// **'10% deposit · {arg0} + {arg1}/mo'**
  String message10DepositMo(String arg0, String arg1);

  /// No description provided for @rentMo.
  ///
  /// In en, this message translates to:
  /// **'Rent · {arg0}/mo'**
  String rentMo(String arg0);

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy · {arg0}'**
  String buy(String arg0);

  /// No description provided for @notEnoughBankBalanceForThisPayment.
  ///
  /// In en, this message translates to:
  /// **'Not enough bank balance for this payment.'**
  String get notEnoughBankBalanceForThisPayment;

  /// No description provided for @notEnoughBankBalance.
  ///
  /// In en, this message translates to:
  /// **'Not enough bank balance.'**
  String get notEnoughBankBalance;

  /// No description provided for @paymentPlanUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payment plan unavailable.'**
  String get paymentPlanUnavailable;

  /// No description provided for @homesAndCarsAreAvailableFromAge.
  ///
  /// In en, this message translates to:
  /// **'Homes and cars are available from age 18.'**
  String get homesAndCarsAreAvailableFromAge;

  /// No description provided for @instalmentFinancingIsAvailableFromAge18.
  ///
  /// In en, this message translates to:
  /// **'Instalment financing is available from age 18.'**
  String get instalmentFinancingIsAvailableFromAge18;

  /// No description provided for @yourAssets.
  ///
  /// In en, this message translates to:
  /// **'Your assets'**
  String get yourAssets;

  /// No description provided for @tapAHomeOrCarToManage.
  ///
  /// In en, this message translates to:
  /// **'Tap a home or car to manage its financing or sell it.'**
  String get tapAHomeOrCarToManage;

  /// No description provided for @noHomesOrCarsYet.
  ///
  /// In en, this message translates to:
  /// **'No homes or cars yet'**
  String get noHomesOrCarsYet;

  /// No description provided for @visitTheShopToRentOrBuy.
  ///
  /// In en, this message translates to:
  /// **'Visit the shop to rent or buy your first asset.'**
  String get visitTheShopToRentOrBuy;

  /// No description provided for @monthTenancy.
  ///
  /// In en, this message translates to:
  /// **'{arg0}/month tenancy'**
  String monthTenancy(String arg0);

  /// No description provided for @remaining.
  ///
  /// In en, this message translates to:
  /// **'{arg0} remaining'**
  String remaining(String arg0);

  /// No description provided for @fullyPaid.
  ///
  /// In en, this message translates to:
  /// **'Fully paid'**
  String get fullyPaid;

  /// No description provided for @currentMonthlyRent.
  ///
  /// In en, this message translates to:
  /// **'Current monthly rent: {arg0}'**
  String currentMonthlyRent(String arg0);

  /// No description provided for @estimatedResaleValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated resale value: {arg0}'**
  String estimatedResaleValue(String arg0);

  /// No description provided for @isNowPaidInFull.
  ///
  /// In en, this message translates to:
  /// **'{arg0} is now paid in full.'**
  String isNowPaidInFull(String arg0);

  /// No description provided for @payRemainingBalanceInFull.
  ///
  /// In en, this message translates to:
  /// **'Pay remaining balance in full'**
  String get payRemainingBalanceInFull;

  /// No description provided for @tenancyEnded.
  ///
  /// In en, this message translates to:
  /// **'Tenancy ended.'**
  String get tenancyEnded;

  /// No description provided for @soldOutstandingFinanceWasSettled.
  ///
  /// In en, this message translates to:
  /// **'{arg0} sold; outstanding finance was settled.'**
  String soldOutstandingFinanceWasSettled(String arg0);

  /// No description provided for @endTenancy.
  ///
  /// In en, this message translates to:
  /// **'End tenancy'**
  String get endTenancy;

  /// No description provided for @sellAsset.
  ///
  /// In en, this message translates to:
  /// **'Sell asset'**
  String get sellAsset;

  /// No description provided for @thisAssetIsAlreadyFullyPaid.
  ///
  /// In en, this message translates to:
  /// **'This asset is already fully paid.'**
  String get thisAssetIsAlreadyFullyPaid;

  /// No description provided for @inflationByCategory.
  ///
  /// In en, this message translates to:
  /// **'Inflation by category'**
  String get inflationByCategory;

  /// No description provided for @categoryInflationRates.
  ///
  /// In en, this message translates to:
  /// **'Category inflation rates'**
  String get categoryInflationRates;

  /// No description provided for @malaysiaDOSMConsumerPriceIndexCPI.
  ///
  /// In en, this message translates to:
  /// **'Malaysia · DOSM Consumer Price Index (CPI)'**
  String get malaysiaDOSMConsumerPriceIndexCPI;

  /// No description provided for @cPIDataIsUnavailablePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'CPI data is unavailable. Please try again after restarting the app.'**
  String get cPIDataIsUnavailablePleaseTryAgain;

  /// No description provided for @cpiDataMonth.
  ///
  /// In en, this message translates to:
  /// **'Data month · {arg0}'**
  String cpiDataMonth(String arg0);

  /// No description provided for @yearEarlierComparisonUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Year-earlier comparison unavailable'**
  String get yearEarlierComparisonUnavailable;

  /// No description provided for @cpiIndexPoints.
  ///
  /// In en, this message translates to:
  /// **'CPI · {arg0} points'**
  String cpiIndexPoints(String arg0);

  /// No description provided for @cpiYearOnYearChange.
  ///
  /// In en, this message translates to:
  /// **'Change vs same month last year · {arg0}'**
  String cpiYearOnYearChange(String arg0);

  /// No description provided for @cpiReadingGuide.
  ///
  /// In en, this message translates to:
  /// **'CPI stands for Consumer Price Index. It tracks the price of a basket of goods and services. DOSM uses 2010 as the base year (2010 = 100). A CPI of 161.5 points means the basket costs 61.5% more than in 2010.\n\nYear-on-year change compares prices with the same month last year. At +1.7%, a basket that cost RM100 then would cost about RM101.70 now. A negative percentage means prices fell over that year.'**
  String get cpiReadingGuide;

  /// No description provided for @nA.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get nA;

  /// No description provided for @sourceDOSMMonthlyCPIDataLoadedBy.
  ///
  /// In en, this message translates to:
  /// **'Source: DOSM monthly CPI data loaded by the app, with bundled offline fallback. Coverage shows the 11 divisions used by game pricing. Game prices use CPI changes from September 2026; annual inflation is not applied again each game month.'**
  String get sourceDOSMMonthlyCPIDataLoadedBy;

  /// No description provided for @foodBeverages.
  ///
  /// In en, this message translates to:
  /// **'Food & beverages'**
  String get foodBeverages;

  /// No description provided for @clothingFootwear.
  ///
  /// In en, this message translates to:
  /// **'Clothing & footwear'**
  String get clothingFootwear;

  /// No description provided for @housingUtilities.
  ///
  /// In en, this message translates to:
  /// **'Housing & utilities'**
  String get housingUtilities;

  /// No description provided for @furnishingsHouseholdMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Furnishings & household maintenance'**
  String get furnishingsHouseholdMaintenance;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @informationCommunication.
  ///
  /// In en, this message translates to:
  /// **'Information & communication'**
  String get informationCommunication;

  /// No description provided for @recreationSportCulture.
  ///
  /// In en, this message translates to:
  /// **'Recreation, sport & culture'**
  String get recreationSportCulture;

  /// No description provided for @education.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get education;

  /// No description provided for @restaurantsAccommodation.
  ///
  /// In en, this message translates to:
  /// **'Restaurants & accommodation'**
  String get restaurantsAccommodation;

  /// No description provided for @personalCareMiscellaneousServices.
  ///
  /// In en, this message translates to:
  /// **'Personal care & miscellaneous services'**
  String get personalCareMiscellaneousServices;

  /// No description provided for @noCompletedMonthsYetEndAMonth.
  ///
  /// In en, this message translates to:
  /// **'No completed months yet. End a month to see your spending here.'**
  String get noCompletedMonthsYetEndAMonth;

  /// No description provided for @spentScore100.
  ///
  /// In en, this message translates to:
  /// **'Spent {arg0} · Budget Score {arg1}/100'**
  String spentScore100(String arg0, String arg1);

  /// No description provided for @netForTheMonth.
  ///
  /// In en, this message translates to:
  /// **'Net for the month'**
  String get netForTheMonth;

  /// No description provided for @thisOlderRecordHasCategorySpendingOnly.
  ///
  /// In en, this message translates to:
  /// **'This older record has category spending only; event and asset costs were not saved separately.'**
  String get thisOlderRecordHasCategorySpendingOnly;

  /// No description provided for @expenditures.
  ///
  /// In en, this message translates to:
  /// **'Expenditures'**
  String get expenditures;

  /// No description provided for @event.
  ///
  /// In en, this message translates to:
  /// **'Event: {arg0}'**
  String event(String arg0);

  /// No description provided for @quests2.
  ///
  /// In en, this message translates to:
  /// **'{arg0} quests'**
  String quests2(String arg0);

  /// No description provided for @youth.
  ///
  /// In en, this message translates to:
  /// **'Youth'**
  String get youth;

  /// No description provided for @progressUpdatesAutomaticallyFromYourPurchasesAnd.
  ///
  /// In en, this message translates to:
  /// **'Progress updates automatically from your purchases and month-end result.'**
  String get progressUpdatesAutomaticallyFromYourPurchasesAnd;

  /// No description provided for @aUTO.
  ///
  /// In en, this message translates to:
  /// **'AUTO'**
  String get aUTO;

  /// No description provided for @completedAutomatically.
  ///
  /// In en, this message translates to:
  /// **'Completed automatically'**
  String get completedAutomatically;

  /// No description provided for @waitingForMatchingAction.
  ///
  /// In en, this message translates to:
  /// **'{arg0} / {arg1} · waiting for matching action'**
  String waitingForMatchingAction(String arg0, String arg1);

  /// No description provided for @planYourAllowance.
  ///
  /// In en, this message translates to:
  /// **'Plan your allowance'**
  String get planYourAllowance;

  /// No description provided for @allowanceKeeper.
  ///
  /// In en, this message translates to:
  /// **'Allowance keeper'**
  String get allowanceKeeper;

  /// No description provided for @smartShopper.
  ///
  /// In en, this message translates to:
  /// **'Smart shopper'**
  String get smartShopper;

  /// No description provided for @chooseEssentials.
  ///
  /// In en, this message translates to:
  /// **'Choose essentials'**
  String get chooseEssentials;

  /// No description provided for @planTheJourney.
  ///
  /// In en, this message translates to:
  /// **'Plan the journey'**
  String get planTheJourney;

  /// No description provided for @everyRinggitHasAJob.
  ///
  /// In en, this message translates to:
  /// **'Every ringgit has a job'**
  String get everyRinggitHasAJob;

  /// No description provided for @compareBeforeBuying.
  ///
  /// In en, this message translates to:
  /// **'Compare before buying'**
  String get compareBeforeBuying;

  /// No description provided for @stockTheDapur.
  ///
  /// In en, this message translates to:
  /// **'Stock the dapur'**
  String get stockTheDapur;

  /// No description provided for @safetyBuffer.
  ///
  /// In en, this message translates to:
  /// **'Safety buffer'**
  String get safetyBuffer;

  /// No description provided for @utilityEssentials.
  ///
  /// In en, this message translates to:
  /// **'Utility essentials'**
  String get utilityEssentials;

  /// No description provided for @moveAffordably.
  ///
  /// In en, this message translates to:
  /// **'Move affordably'**
  String get moveAffordably;

  /// No description provided for @futureFund.
  ///
  /// In en, this message translates to:
  /// **'Future fund'**
  String get futureFund;

  /// No description provided for @emergencyBuilder.
  ///
  /// In en, this message translates to:
  /// **'Emergency builder'**
  String get emergencyBuilder;

  /// No description provided for @healthReady.
  ///
  /// In en, this message translates to:
  /// **'Health ready'**
  String get healthReady;

  /// No description provided for @wealthDiscipline.
  ///
  /// In en, this message translates to:
  /// **'Wealth discipline'**
  String get wealthDiscipline;

  /// No description provided for @clearTheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear the title'**
  String get clearTheTitle;

  /// No description provided for @communityFund.
  ///
  /// In en, this message translates to:
  /// **'Community fund'**
  String get communityFund;

  /// No description provided for @shopInThreeCategoriesAndFinishWithin.
  ///
  /// In en, this message translates to:
  /// **'Shop in three categories and finish within your allowance.'**
  String get shopInThreeCategoriesAndFinishWithin;

  /// No description provided for @coverEssentialsAndEndTheMonthWith.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials and end the month with at least 20% of your allowance unspent.'**
  String get coverEssentialsAndEndTheMonthWith;

  /// No description provided for @openAndCompare2CatalogItems.
  ///
  /// In en, this message translates to:
  /// **'Open and compare 2 catalog items.'**
  String get openAndCompare2CatalogItems;

  /// No description provided for @buyOneGroceryItemFromTheShop.
  ///
  /// In en, this message translates to:
  /// **'Buy one grocery item from the shop.'**
  String get buyOneGroceryItemFromTheShop;

  /// No description provided for @buyOneTransportItemOrService.
  ///
  /// In en, this message translates to:
  /// **'Buy one transport item or service.'**
  String get buyOneTransportItemOrService;

  /// No description provided for @shopInThreeCategoriesAndFinishWithin2.
  ///
  /// In en, this message translates to:
  /// **'Shop in three categories and finish within your income.'**
  String get shopInThreeCategoriesAndFinishWithin2;

  /// No description provided for @openAndCompare3GoodsOrServices.
  ///
  /// In en, this message translates to:
  /// **'Open and compare 3 goods or services.'**
  String get openAndCompare3GoodsOrServices;

  /// No description provided for @coverEssentialsAndFinishTheMonthSaving.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials and finish the month saving at least 5%.'**
  String get coverEssentialsAndFinishTheMonthSaving;

  /// No description provided for @coverYourMonthlyUtilityTargetAndFinish.
  ///
  /// In en, this message translates to:
  /// **'Cover your monthly utility target and finish within your income.'**
  String get coverYourMonthlyUtilityTargetAndFinish;

  /// No description provided for @coverEssentialsAndFinishTheMonthSaving2.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials and finish the month saving at least 15%.'**
  String get coverEssentialsAndFinishTheMonthSaving2;

  /// No description provided for @coverEssentialsShopInThreeCategoriesAnd.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials, shop in three categories and save at least 15% of your income.'**
  String get coverEssentialsShopInThreeCategoriesAnd;

  /// No description provided for @buyOneHealthcareGoodOrService.
  ///
  /// In en, this message translates to:
  /// **'Buy one healthcare good or service.'**
  String get buyOneHealthcareGoodOrService;

  /// No description provided for @coverEssentialsAndFinishTheMonthSaving3.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials and finish the month saving at least 25%.'**
  String get coverEssentialsAndFinishTheMonthSaving3;

  /// No description provided for @payTheRemainingBalanceOfAHome.
  ///
  /// In en, this message translates to:
  /// **'Pay the remaining balance of a home or car in full.'**
  String get payTheRemainingBalanceOfAHome;

  /// No description provided for @buyTheCommunityContributionService.
  ///
  /// In en, this message translates to:
  /// **'Buy the Community Contribution service.'**
  String get buyTheCommunityContributionService;

  /// No description provided for @monthComplete.
  ///
  /// In en, this message translates to:
  /// **'Month complete!'**
  String get monthComplete;

  /// No description provided for @aDifficultMonth.
  ///
  /// In en, this message translates to:
  /// **'A difficult month'**
  String get aDifficultMonth;

  /// No description provided for @questsFulfilled.
  ///
  /// In en, this message translates to:
  /// **'Quests fulfilled'**
  String get questsFulfilled;

  /// No description provided for @xPGained.
  ///
  /// In en, this message translates to:
  /// **'XP gained'**
  String get xPGained;

  /// No description provided for @monthlyEssentialTargetsStillToCover.
  ///
  /// In en, this message translates to:
  /// **'Monthly essential targets still to cover: {arg0}.'**
  String monthlyEssentialTargetsStillToCover(String arg0);

  /// No description provided for @message2.
  ///
  /// In en, this message translates to:
  /// **'{arg0}: {arg1} ({arg2})'**
  String message2(String arg0, String arg1, String arg2);

  /// No description provided for @promotedToAfter3StrongMonths.
  ///
  /// In en, this message translates to:
  /// **'Promoted to {arg0} after 3 strong months.'**
  String promotedToAfter3StrongMonths(String arg0);

  /// No description provided for @movedToRebuildYourSafetyBuffer.
  ///
  /// In en, this message translates to:
  /// **'Moved to {arg0}. Rebuild your safety buffer.'**
  String movedToRebuildYourSafetyBuffer(String arg0);

  /// No description provided for @careerUpdated.
  ///
  /// In en, this message translates to:
  /// **'{arg0} Career updated: {arg1}.'**
  String careerUpdated(String arg0, String arg1);

  /// No description provided for @releaseBankruptcy.
  ///
  /// In en, this message translates to:
  /// **'Bankruptcy ends the run'**
  String get releaseBankruptcy;

  /// No description provided for @releaseBankruptcyBody.
  ///
  /// In en, this message translates to:
  /// **'Switching households or reloading now brings you back to your final results.'**
  String get releaseBankruptcyBody;

  /// No description provided for @releaseRestart.
  ///
  /// In en, this message translates to:
  /// **'A fresh start for one household'**
  String get releaseRestart;

  /// No description provided for @releaseRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Review the final month, then confirm a restart. Your other household stays unchanged.'**
  String get releaseRestartBody;

  /// No description provided for @bankruptNoIncome.
  ///
  /// In en, this message translates to:
  /// **'No income came in this month. Next time, keep savings for bills while you look for work.'**
  String get bankruptNoIncome;

  /// No description provided for @bankruptTip.
  ///
  /// In en, this message translates to:
  /// **'This month’s shortfall used up your savings. Next time, set aside money for essentials and unexpected bills first.'**
  String get bankruptTip;

  /// No description provided for @bankruptConfirm.
  ///
  /// In en, this message translates to:
  /// **'This clears progress for this household only, even if you leave setup. Your spending history and other household will stay saved.'**
  String get bankruptConfirm;

  /// No description provided for @bankruptGuest.
  ///
  /// In en, this message translates to:
  /// **'This clears your guest household and its spending history.'**
  String get bankruptGuest;

  /// No description provided for @bankruptError.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t confirm the reset. Check your connection and try again.'**
  String get bankruptError;

  /// No description provided for @bankruptSlot.
  ///
  /// In en, this message translates to:
  /// **'Household {slot}'**
  String bankruptSlot(String slot);

  /// No description provided for @gameOverBankrupt.
  ///
  /// In en, this message translates to:
  /// **'Game over: bankrupt'**
  String get gameOverBankrupt;

  /// No description provided for @yourBankBalanceFellBelowRM0.
  ///
  /// In en, this message translates to:
  /// **'Your bank balance fell below RM 0. On your next run, prioritize essentials, track spending against income, and leave room for instalments and emergencies.'**
  String get yourBankBalanceFellBelowRM0;

  /// No description provided for @startAgain.
  ///
  /// In en, this message translates to:
  /// **'Start again'**
  String get startAgain;

  /// No description provided for @schoolProject.
  ///
  /// In en, this message translates to:
  /// **'School project'**
  String get schoolProject;

  /// No description provided for @materialsAreDueThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Materials are due this week.'**
  String get materialsAreDueThisWeek;

  /// No description provided for @birthdayGift.
  ///
  /// In en, this message translates to:
  /// **'Birthday gift'**
  String get birthdayGift;

  /// No description provided for @aFriendInvitedYouToAParty.
  ///
  /// In en, this message translates to:
  /// **'A friend invited you to a party.'**
  String get aFriendInvitedYouToAParty;

  /// No description provided for @crackedScreen.
  ///
  /// In en, this message translates to:
  /// **'Cracked screen'**
  String get crackedScreen;

  /// No description provided for @aBasicPhoneRepairIsNeeded.
  ///
  /// In en, this message translates to:
  /// **'A basic phone repair is needed.'**
  String get aBasicPhoneRepairIsNeeded;

  /// No description provided for @quietMonth.
  ///
  /// In en, this message translates to:
  /// **'Quiet month'**
  String get quietMonth;

  /// No description provided for @noSurpriseSpendingThisMonth.
  ///
  /// In en, this message translates to:
  /// **'No surprise spending this month.'**
  String get noSurpriseSpendingThisMonth;

  /// No description provided for @clinicVisit2.
  ///
  /// In en, this message translates to:
  /// **'Clinic visit'**
  String get clinicVisit2;

  /// No description provided for @anUnexpectedHouseholdMedicalBill.
  ///
  /// In en, this message translates to:
  /// **'An unexpected household medical bill.'**
  String get anUnexpectedHouseholdMedicalBill;

  /// No description provided for @carBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Car breakdown'**
  String get carBreakdown;

  /// No description provided for @aWornComponentNeedsReplacement.
  ///
  /// In en, this message translates to:
  /// **'A worn component needs replacement.'**
  String get aWornComponentNeedsReplacement;

  /// No description provided for @festiveSeason.
  ///
  /// In en, this message translates to:
  /// **'Festive season'**
  String get festiveSeason;

  /// No description provided for @celebrationsIncreaseHouseholdSpending.
  ///
  /// In en, this message translates to:
  /// **'Celebrations increase household spending.'**
  String get celebrationsIncreaseHouseholdSpending;

  /// No description provided for @applianceRepair.
  ///
  /// In en, this message translates to:
  /// **'Appliance repair'**
  String get applianceRepair;

  /// No description provided for @theRefrigeratorNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'The refrigerator needs attention.'**
  String get theRefrigeratorNeedsAttention;

  /// No description provided for @familySupport.
  ///
  /// In en, this message translates to:
  /// **'Family support'**
  String get familySupport;

  /// No description provided for @aRelativeNeedsTemporaryHelp.
  ///
  /// In en, this message translates to:
  /// **'A relative needs temporary help.'**
  String get aRelativeNeedsTemporaryHelp;

  /// No description provided for @noMajorSurpriseExpenseArrived.
  ///
  /// In en, this message translates to:
  /// **'No major surprise expense arrived.'**
  String get noMajorSurpriseExpenseArrived;

  /// No description provided for @personalLoans.
  ///
  /// In en, this message translates to:
  /// **'Personal loans'**
  String get personalLoans;

  /// No description provided for @startOrLoadAHouseholdToView.
  ///
  /// In en, this message translates to:
  /// **'Start or load a household to view loans.'**
  String get startOrLoadAHouseholdToView;

  /// No description provided for @monthlyLoanRepayments.
  ///
  /// In en, this message translates to:
  /// **'Monthly loan repayments'**
  String get monthlyLoanRepayments;

  /// No description provided for @dueAtTheEndOfMonth.
  ///
  /// In en, this message translates to:
  /// **'{arg0} due at the end of month {arg1}.'**
  String dueAtTheEndOfMonth(String arg0, String arg1);

  /// No description provided for @loanProceedsIncreaseYourBankBalanceRepayments.
  ///
  /// In en, this message translates to:
  /// **'Loan proceeds increase your bank balance. Repayments reduce your monthly net and are recorded in spending history.'**
  String get loanProceedsIncreaseYourBankBalanceRepayments;

  /// No description provided for @yourLoans.
  ///
  /// In en, this message translates to:
  /// **'Your loans'**
  String get yourLoans;

  /// No description provided for @remainingRepayments.
  ///
  /// In en, this message translates to:
  /// **'Remaining repayments · {arg0}'**
  String remainingRepayments(String arg0);

  /// No description provided for @fullyRepaid.
  ///
  /// In en, this message translates to:
  /// **'Fully repaid'**
  String get fullyRepaid;

  /// No description provided for @monthlyInstalment.
  ///
  /// In en, this message translates to:
  /// **'Monthly instalment · {arg0}'**
  String monthlyInstalment(String arg0);

  /// No description provided for @originalAmount.
  ///
  /// In en, this message translates to:
  /// **'Original amount · {arg0}'**
  String originalAmount(String arg0);

  /// No description provided for @flatInterestProfitRatePA.
  ///
  /// In en, this message translates to:
  /// **'Flat interest / profit rate · {arg0}% p.a.'**
  String flatInterestProfitRatePA(String arg0);

  /// No description provided for @ofPaymentsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{arg0} of {arg1} payments remaining'**
  String ofPaymentsRemaining(String arg0, String arg1);

  /// No description provided for @firstPaymentDueAtTheEndOf.
  ///
  /// In en, this message translates to:
  /// **'First payment due at the end of month {arg0}.'**
  String firstPaymentDueAtTheEndOf(String arg0);

  /// No description provided for @loanOptions.
  ///
  /// In en, this message translates to:
  /// **'Loan options'**
  String get loanOptions;

  /// No description provided for @compareCostsBeforeBorrowing.
  ///
  /// In en, this message translates to:
  /// **'Compare costs before borrowing.'**
  String get compareCostsBeforeBorrowing;

  /// No description provided for @loansUnlockAtAge18.
  ///
  /// In en, this message translates to:
  /// **'Loans unlock at age 18'**
  String get loansUnlockAtAge18;

  /// No description provided for @under18PlayersCannotTakePersonalLoans.
  ///
  /// In en, this message translates to:
  /// **'Under-18 players cannot take personal loans or finance shop purchases.'**
  String get under18PlayersCannotTakePersonalLoans;

  /// No description provided for @gameEligibilityUsesYourHouseholdSCurrent.
  ///
  /// In en, this message translates to:
  /// **'Game eligibility uses your household’s current monthly income. One active personal loan is available at a time.'**
  String get gameEligibilityUsesYourHouseholdSCurrent;

  /// No description provided for @minimumMonthlyIncome.
  ///
  /// In en, this message translates to:
  /// **'Minimum monthly income · {arg0}'**
  String minimumMonthlyIncome(String arg0);

  /// No description provided for @fromPAFlat.
  ///
  /// In en, this message translates to:
  /// **'From {arg0}% p.a. flat'**
  String fromPAFlat(String arg0);

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount · {arg0}–{arg1}'**
  String amount(String arg0, String arg1);

  /// No description provided for @term2Years.
  ///
  /// In en, this message translates to:
  /// **'Term · 2–{arg0} years'**
  String term2Years(String arg0);

  /// No description provided for @yourCurrentIncomeIsBelowThisLoan.
  ///
  /// In en, this message translates to:
  /// **'Your current income is below this loan’s minimum.'**
  String get yourCurrentIncomeIsBelowThisLoan;

  /// No description provided for @repayYourCurrentPersonalLoanToBorrow.
  ///
  /// In en, this message translates to:
  /// **'Repay your current personal loan to borrow again.'**
  String get repayYourCurrentPersonalLoanToBorrow;

  /// No description provided for @reviewLoan.
  ///
  /// In en, this message translates to:
  /// **'Review loan'**
  String get reviewLoan;

  /// No description provided for @bankNamesAreFictionalQuotesUseSimulated.
  ///
  /// In en, this message translates to:
  /// **'Bank names are fictional. Quotes use simulated flat rates and exclude fees, insurance and rebates. Rates and eligibility are game assumptions. Real lenders have their own eligibility criteria and approval checks.'**
  String get bankNamesAreFictionalQuotesUseSimulated;

  /// No description provided for @loanAmountRM.
  ///
  /// In en, this message translates to:
  /// **'Loan amount (RM)'**
  String get loanAmountRM;

  /// No description provided for @enter.
  ///
  /// In en, this message translates to:
  /// **'Enter {arg0}–{arg1}'**
  String enter(String arg0, String arg1);

  /// No description provided for @repaymentTerm.
  ///
  /// In en, this message translates to:
  /// **'Repayment term'**
  String get repaymentTerm;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'{arg0} years'**
  String years(String arg0);

  /// No description provided for @amountReceived.
  ///
  /// In en, this message translates to:
  /// **'Amount received · {arg0}'**
  String amountReceived(String arg0);

  /// No description provided for @flatRatePA.
  ///
  /// In en, this message translates to:
  /// **'Flat rate · {arg0}% p.a.'**
  String flatRatePA(String arg0);

  /// No description provided for @totalInterestProfit.
  ///
  /// In en, this message translates to:
  /// **'Total interest / profit · {arg0}'**
  String totalInterestProfit(String arg0);

  /// No description provided for @totalRepayment.
  ///
  /// In en, this message translates to:
  /// **'Total repayment · {arg0}'**
  String totalRepayment(String arg0);

  /// No description provided for @firstRepaymentEndOfMonth.
  ///
  /// In en, this message translates to:
  /// **'First repayment · end of month {arg0}'**
  String firstRepaymentEndOfMonth(String arg0);

  /// No description provided for @repaymentsAreDeductedAutomaticallyAtMonthEnd.
  ///
  /// In en, this message translates to:
  /// **'Repayments are deducted automatically at month end. The final instalment is adjusted for rounding.'**
  String get repaymentsAreDeductedAutomaticallyAtMonthEnd;

  /// No description provided for @savingLoan.
  ///
  /// In en, this message translates to:
  /// **'Saving loan…'**
  String get savingLoan;

  /// No description provided for @takeThisLoan.
  ///
  /// In en, this message translates to:
  /// **'Take this loan'**
  String get takeThisLoan;

  /// No description provided for @loanAddedToYourBankBalanceRepayments.
  ///
  /// In en, this message translates to:
  /// **'Loan added to your bank balance. Repayments start next game month.'**
  String get loanAddedToYourBankBalanceRepayments;

  /// No description provided for @loansAreAvailableFromAge18.
  ///
  /// In en, this message translates to:
  /// **'Loans are available from age 18.'**
  String get loansAreAvailableFromAge18;

  /// No description provided for @repayYourCurrentPersonalLoanBeforeTaking.
  ///
  /// In en, this message translates to:
  /// **'Repay your current personal loan before taking another.'**
  String get repayYourCurrentPersonalLoanBeforeTaking;

  /// No description provided for @chooseAnAvailableLoan.
  ///
  /// In en, this message translates to:
  /// **'Choose an available loan.'**
  String get chooseAnAvailableLoan;

  /// No description provided for @yourMonthlyIncomeDoesNotMeetThis.
  ///
  /// In en, this message translates to:
  /// **'Your monthly income does not meet this loan’s requirement.'**
  String get yourMonthlyIncomeDoesNotMeetThis;

  /// No description provided for @chooseAValidRepaymentTerm.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid repayment term.'**
  String get chooseAValidRepaymentTerm;

  /// No description provided for @enterAnAmountWithinThisLoanS.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount within this loan’s limits.'**
  String get enterAnAmountWithinThisLoanS;

  /// No description provided for @yourLoanIsBeingSaved.
  ///
  /// In en, this message translates to:
  /// **'Your loan is being saved.'**
  String get yourLoanIsBeingSaved;

  /// No description provided for @yourLoanIsActiveInThisSession.
  ///
  /// In en, this message translates to:
  /// **'Your loan is active in this session, but cloud sync failed. Retry saving your progress.'**
  String get yourLoanIsActiveInThisSession;

  /// No description provided for @meibankPersonalLoanFinancingI.
  ///
  /// In en, this message translates to:
  /// **'Meibank Personal Loan / Financing-i'**
  String get meibankPersonalLoanFinancingI;

  /// No description provided for @cemerlangBankPersonalLoan.
  ///
  /// In en, this message translates to:
  /// **'Cemerlang Bank Personal Loan'**
  String get cemerlangBankPersonalLoan;

  /// No description provided for @harmoniBankPersonalLoanFinancingI.
  ///
  /// In en, this message translates to:
  /// **'Harmoni Bank Personal Loan / Financing-i'**
  String get harmoniBankPersonalLoanFinancingI;

  /// No description provided for @howRinggitSavvyWorks.
  ///
  /// In en, this message translates to:
  /// **'How RinggitSavvy works'**
  String get howRinggitSavvyWorks;

  /// No description provided for @buildFinancialResilience.
  ///
  /// In en, this message translates to:
  /// **'Build financial resilience'**
  String get buildFinancialResilience;

  /// No description provided for @aMonthByMonthMalaysianHouseholdSimulation.
  ///
  /// In en, this message translates to:
  /// **'A month-by-month Malaysian household simulation.'**
  String get aMonthByMonthMalaysianHouseholdSimulation;

  /// No description provided for @message1PlanYourMonth.
  ///
  /// In en, this message translates to:
  /// **'1. Plan your month'**
  String get message1PlanYourMonth;

  /// No description provided for @yourSalaryOrAllowanceIsRandomizedOpen.
  ///
  /// In en, this message translates to:
  /// **'Your salary or allowance is randomized. Open Spending to see shop purchases grouped by category.'**
  String get yourSalaryOrAllowanceIsRandomizedOpen;

  /// No description provided for @message2MakeChoices.
  ///
  /// In en, this message translates to:
  /// **'2. Make choices'**
  String get message2MakeChoices;

  /// No description provided for @buyGoodsAndServicesHomesAndCars.
  ///
  /// In en, this message translates to:
  /// **'Buy goods and services. Homes and cars can be paid in full or financed; a rental home is also available inside Homes.'**
  String get buyGoodsAndServicesHomesAndCars;

  /// No description provided for @borrowAndRepay.
  ///
  /// In en, this message translates to:
  /// **'Borrow and repay'**
  String get borrowAndRepay;

  /// No description provided for @openSpendingViewLoansToCompareMeibank.
  ///
  /// In en, this message translates to:
  /// **'Open Shop → Bank Seri Makmur → Personal loans to compare Meibank, Cemerlang Bank and Harmoni Bank simulations. Game borrowing starts at 18 and depends on monthly income. One personal loan can be active at a time. The amount received increases bank balance; instalments begin next game month and appear in spending history. Under-18 players cannot borrow or finance shop purchases.'**
  String get openSpendingViewLoansToCompareMeibank;

  /// No description provided for @message3CompleteQuests.
  ///
  /// In en, this message translates to:
  /// **'3. Complete quests'**
  String get message3CompleteQuests;

  /// No description provided for @questHelpByAge.
  ///
  /// In en, this message translates to:
  /// **'Under-18 players get allowance and price-check quests. Adults get a rotating set of household quests based on their B40, M40 or T20 tier.'**
  String get questHelpByAge;

  /// No description provided for @message4EndTheMonth.
  ///
  /// In en, this message translates to:
  /// **'4. End the month'**
  String get message4EndTheMonth;

  /// No description provided for @incomeAnyRentAndInstalmentsDueAnd.
  ///
  /// In en, this message translates to:
  /// **'Income, any rent and instalments due, and one random life event are applied. Positive months play a happy sound; difficult months play a sad sound.'**
  String get incomeAnyRentAndInstalmentsDueAnd;

  /// No description provided for @message5ReadYourScore.
  ///
  /// In en, this message translates to:
  /// **'5. Read your score'**
  String get message5ReadYourScore;

  /// No description provided for @coverGroceriesHealthcareAndAnyHomeUtility.
  ///
  /// In en, this message translates to:
  /// **'Cover groceries, healthcare and any home utility fees each month. Utilities apply only when you own or rent a home, and depend on your current residence. The RM450 rental room starts at RM45 electricity, RM10 water and RM5 cooking gas per month, before inflation adjustments. Spending shows each essential target and your progress. Essential coverage drives your 0–100 Budget Score; staying within income, saving and quests add bonuses. Skipping all essentials gives a score of 0. Under-18 players have RM0 grocery and healthcare targets because parents or guardians cover these needs, and no utility target. Your result determines XP.'**
  String get coverGroceriesHealthcareAndAnyHomeUtility;

  /// No description provided for @message6GrowCarefully.
  ///
  /// In en, this message translates to:
  /// **'6. Grow carefully'**
  String get message6GrowCarefully;

  /// No description provided for @every500XPUpgradesYourHouseholdAvatar.
  ///
  /// In en, this message translates to:
  /// **'Every 500 XP raises your level. Your starting household group stays the same. Promotion reviews take 12, 18, 24 and 36 months as you move up the career ladder.'**
  String get every500XPUpgradesYourHouseholdAvatar;

  /// No description provided for @avoidBankruptcy.
  ///
  /// In en, this message translates to:
  /// **'Avoid bankruptcy'**
  String get avoidBankruptcy;

  /// No description provided for @ifBankBalanceFallsBelowRM0.
  ///
  /// In en, this message translates to:
  /// **'If bank balance falls below RM 0, the run ends. Prioritize essentials, keep an emergency buffer and check monthly instalments before buying.'**
  String get ifBankBalanceFallsBelowRM0;

  /// No description provided for @incomeUsesDOSM2022ClassRangesAs.
  ///
  /// In en, this message translates to:
  /// **'Starting adult savings use DOSM 2022 household income ranges when survey data is unavailable. T20 uses a RM30,000 game cap.'**
  String get incomeUsesDOSM2022ClassRangesAs;

  /// No description provided for @incomeIsSampledFromDOSMGrossMonthly.
  ///
  /// In en, this message translates to:
  /// **'Starting adult savings use a sample from DOSM {arg0} gross monthly household income.'**
  String incomeIsSampledFromDOSMGrossMonthly(String arg0);

  /// No description provided for @b40SamplesPercentiles140M4041.
  ///
  /// In en, this message translates to:
  /// **'{arg0} B40 samples percentiles 1–40, M40 41–80 and T20 81–100 when DOSM data is available. The simulation is educational and not financial advice.'**
  String b40SamplesPercentiles140M4041(String arg0);

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @setupTierHint.
  ///
  /// In en, this message translates to:
  /// **'Pick your starting point. Build your future.'**
  String get setupTierHint;

  /// No description provided for @chooseOccupationHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a career to begin your journey.'**
  String get chooseOccupationHint;

  /// No description provided for @chooseOccupationToContinue.
  ///
  /// In en, this message translates to:
  /// **'Choose an occupation to continue'**
  String get chooseOccupationToContinue;

  /// No description provided for @averageMonthlyIncome.
  ///
  /// In en, this message translates to:
  /// **'Average monthly household income'**
  String get averageMonthlyIncome;

  /// No description provided for @monthlyAllowance.
  ///
  /// In en, this message translates to:
  /// **'Monthly allowance'**
  String get monthlyAllowance;

  /// No description provided for @nextCareer.
  ///
  /// In en, this message translates to:
  /// **'Next career'**
  String get nextCareer;

  /// No description provided for @topTierCareer.
  ///
  /// In en, this message translates to:
  /// **'Keep building your financial resilience.'**
  String get topTierCareer;

  /// No description provided for @careerJobRanks.
  ///
  /// In en, this message translates to:
  /// **'Career · job ranks'**
  String get careerJobRanks;

  /// No description provided for @careerPopupHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a role and build your career, one month at a time.'**
  String get careerPopupHint;

  /// No description provided for @chooseThisOccupation.
  ///
  /// In en, this message translates to:
  /// **'Choose this occupation'**
  String get chooseThisOccupation;

  /// No description provided for @juniorRank.
  ///
  /// In en, this message translates to:
  /// **'Junior'**
  String get juniorRank;

  /// No description provided for @seniorRank.
  ///
  /// In en, this message translates to:
  /// **'Senior'**
  String get seniorRank;

  /// No description provided for @currentCareer.
  ///
  /// In en, this message translates to:
  /// **'Current career'**
  String get currentCareer;

  /// No description provided for @jobsDone.
  ///
  /// In en, this message translates to:
  /// **'{count} completed jobs'**
  String jobsDone(String count);

  /// No description provided for @careerEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earned {amount}'**
  String careerEarnings(String amount);

  /// No description provided for @jobsToSenior.
  ///
  /// In en, this message translates to:
  /// **'{count} more to Senior'**
  String jobsToSenior(String count);

  /// No description provided for @seniorRankReached.
  ///
  /// In en, this message translates to:
  /// **'Senior rank reached'**
  String get seniorRankReached;

  /// No description provided for @jobsProgressExplanation.
  ///
  /// In en, this message translates to:
  /// **'Each completed working month adds to career history. Earnings track income credited at month-end. Senior status unlocks after 25 working months. Promotion reviews take 12, 18, 24 and 36 months as you move up the career ladder.'**
  String get jobsProgressExplanation;

  /// No description provided for @closeCareerPopup.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeCareerPopup;

  /// No description provided for @viewCareerProgress.
  ///
  /// In en, this message translates to:
  /// **'View career progress'**
  String get viewCareerProgress;

  /// No description provided for @questYouthShoppingCap.
  ///
  /// In en, this message translates to:
  /// **'Keep shop spending at or below 70% of your monthly allowance.'**
  String get questYouthShoppingCap;

  /// No description provided for @questYouthAllowanceSaved.
  ///
  /// In en, this message translates to:
  /// **'Finish the month with at least 20% of your allowance left after shopping and surprise expenses.'**
  String get questYouthAllowanceSaved;

  /// No description provided for @questYouthCheckPrices.
  ///
  /// In en, this message translates to:
  /// **'Open 2 different items outside the +40 XP price challenge.'**
  String get questYouthCheckPrices;

  /// No description provided for @questAdultCheckPrices.
  ///
  /// In en, this message translates to:
  /// **'Open 3 different items outside the +40 XP price challenge.'**
  String get questAdultCheckPrices;

  /// No description provided for @questAdultBudget.
  ///
  /// In en, this message translates to:
  /// **'Cover your monthly essentials and finish within your income.'**
  String get questAdultBudget;

  /// No description provided for @questGroceryTarget.
  ///
  /// In en, this message translates to:
  /// **'Meet your monthly grocery spending target.'**
  String get questGroceryTarget;

  /// No description provided for @questHealthcareTarget.
  ///
  /// In en, this message translates to:
  /// **'Meet your monthly healthcare spending target.'**
  String get questHealthcareTarget;

  /// No description provided for @questProgressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Progress updates as you browse, shop, and finish a month.'**
  String get questProgressSubtitle;

  /// No description provided for @questCheckedAtMonthEnd.
  ///
  /// In en, this message translates to:
  /// **'Checked at month-end'**
  String get questCheckedAtMonthEnd;

  /// No description provided for @monthlyPurchasesTitle.
  ///
  /// In en, this message translates to:
  /// **'This month\'\'s purchases'**
  String get monthlyPurchasesTitle;

  /// No description provided for @emptyPurchaseList.
  ///
  /// In en, this message translates to:
  /// **'No itemized purchases this month.'**
  String get emptyPurchaseList;

  /// No description provided for @purchaseQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get purchaseQuantityLabel;

  /// No description provided for @increasePurchaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Increase quantity'**
  String get increasePurchaseQuantity;

  /// No description provided for @decreasePurchaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Decrease quantity'**
  String get decreasePurchaseQuantity;

  /// No description provided for @removePurchaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity to remove'**
  String get removePurchaseQuantity;

  /// No description provided for @confirmPurchaseRemoval.
  ///
  /// In en, this message translates to:
  /// **'Remove and refund'**
  String get confirmPurchaseRemoval;

  /// No description provided for @assetPurchaseDetails.
  ///
  /// In en, this message translates to:
  /// **'Manage in Assets'**
  String get assetPurchaseDetails;

  /// No description provided for @invalidPurchaseQuantity.
  ///
  /// In en, this message translates to:
  /// **'Invalid purchase quantity.'**
  String get invalidPurchaseQuantity;

  /// No description provided for @purchaseUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'This purchase could not be updated.'**
  String get purchaseUpdateFailed;

  /// No description provided for @purchaseLineDetails.
  ///
  /// In en, this message translates to:
  /// **'{arg0} × {arg1} · Total {arg2}'**
  String purchaseLineDetails(String arg0, String arg1, String arg2);

  /// No description provided for @purchaseRefundAmount.
  ///
  /// In en, this message translates to:
  /// **'Refund {arg0} to your game balance.'**
  String purchaseRefundAmount(String arg0);

  /// No description provided for @eduAnnualTuitionCoveredByFamily.
  ///
  /// In en, this message translates to:
  /// **'Annual tuition covered by family'**
  String get eduAnnualTuitionCoveredByFamily;

  /// No description provided for @eduAnnualTuitionEstimate.
  ///
  /// In en, this message translates to:
  /// **'Annual tuition estimate'**
  String get eduAnnualTuitionEstimate;

  /// No description provided for @eduApplyForAScholarship.
  ///
  /// In en, this message translates to:
  /// **'Apply for a scholarship'**
  String get eduApplyForAScholarship;

  /// No description provided for @eduApplyForSimulatedPTPTN.
  ///
  /// In en, this message translates to:
  /// **'Apply for simulated PTPTN'**
  String get eduApplyForSimulatedPTPTN;

  /// No description provided for @eduApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get eduApproved;

  /// No description provided for @eduChooseAnOccupation.
  ///
  /// In en, this message translates to:
  /// **'Choose an occupation'**
  String get eduChooseAnOccupation;

  /// No description provided for @eduChooseYourNextStepFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose your next step first.'**
  String get eduChooseYourNextStepFirst;

  /// No description provided for @eduCollegeDiploma.
  ///
  /// In en, this message translates to:
  /// **'College diploma'**
  String get eduCollegeDiploma;

  /// No description provided for @eduDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get eduDeclined;

  /// No description provided for @eduEducationProfile.
  ///
  /// In en, this message translates to:
  /// **'Education profile'**
  String get eduEducationProfile;

  /// No description provided for @eduEnrolAndSeeFundingDecisions.
  ///
  /// In en, this message translates to:
  /// **'Enrol and see funding decisions'**
  String get eduEnrolAndSeeFundingDecisions;

  /// No description provided for @eduFindAJob.
  ///
  /// In en, this message translates to:
  /// **'Find a job'**
  String get eduFindAJob;

  /// No description provided for @eduGameFundingDecisionsAreDrawnOnceAtEnrolment.
  ///
  /// In en, this message translates to:
  /// **'Game funding decisions are drawn once at enrolment. Fees and approval odds are simulation settings.'**
  String get eduGameFundingDecisionsAreDrawnOnceAtEnrolment;

  /// No description provided for @eduGraduation.
  ///
  /// In en, this message translates to:
  /// **'Graduation'**
  String get eduGraduation;

  /// No description provided for @eduKindergarten.
  ///
  /// In en, this message translates to:
  /// **'Kindergarten'**
  String get eduKindergarten;

  /// No description provided for @eduMonthlyPTPTNDraw.
  ///
  /// In en, this message translates to:
  /// **'Monthly PTPTN draw'**
  String get eduMonthlyPTPTNDraw;

  /// No description provided for @eduMonthlyFamilyPayment.
  ///
  /// In en, this message translates to:
  /// **'Monthly family payment'**
  String get eduMonthlyFamilyPayment;

  /// No description provided for @eduMonthlyScholarship.
  ///
  /// In en, this message translates to:
  /// **'Monthly scholarship'**
  String get eduMonthlyScholarship;

  /// No description provided for @eduMonthlyTuitionBeforeFunding.
  ///
  /// In en, this message translates to:
  /// **'Monthly tuition before funding'**
  String get eduMonthlyTuitionBeforeFunding;

  /// No description provided for @eduMonthlyTuitionYouPay.
  ///
  /// In en, this message translates to:
  /// **'Monthly tuition you pay'**
  String get eduMonthlyTuitionYouPay;

  /// No description provided for @eduPTPTNBalance.
  ///
  /// In en, this message translates to:
  /// **'PTPTN balance'**
  String get eduPTPTNBalance;

  /// No description provided for @eduPTPTNRepayment.
  ///
  /// In en, this message translates to:
  /// **'PTPTN repayment'**
  String get eduPTPTNRepayment;

  /// No description provided for @eduPlayerProfile.
  ///
  /// In en, this message translates to:
  /// **'Player profile'**
  String get eduPlayerProfile;

  /// No description provided for @eduPrimarySchool.
  ///
  /// In en, this message translates to:
  /// **'Primary school'**
  String get eduPrimarySchool;

  /// No description provided for @eduPrivateInstitution.
  ///
  /// In en, this message translates to:
  /// **'Private institution'**
  String get eduPrivateInstitution;

  /// No description provided for @eduPrivateSchool.
  ///
  /// In en, this message translates to:
  /// **'Private school'**
  String get eduPrivateSchool;

  /// No description provided for @eduProgrammeLengthInMonths.
  ///
  /// In en, this message translates to:
  /// **'Programme length in months'**
  String get eduProgrammeLengthInMonths;

  /// No description provided for @eduPublicInstitution.
  ///
  /// In en, this message translates to:
  /// **'Public institution'**
  String get eduPublicInstitution;

  /// No description provided for @eduRequestFamilySupport.
  ///
  /// In en, this message translates to:
  /// **'Request family support'**
  String get eduRequestFamilySupport;

  /// No description provided for @eduScholarship.
  ///
  /// In en, this message translates to:
  /// **'Scholarship'**
  String get eduScholarship;

  /// No description provided for @eduSecondarySchool.
  ///
  /// In en, this message translates to:
  /// **'Secondary school'**
  String get eduSecondarySchool;

  /// No description provided for @eduStudentLivingAllowanceIsRM900PerMonthTuition.
  ///
  /// In en, this message translates to:
  /// **'Student living allowance is RM900 per month. Tuition is settled monthly.'**
  String get eduStudentLivingAllowanceIsRM900PerMonthTuition;

  /// No description provided for @eduStudyMonthsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Study months completed'**
  String get eduStudyMonthsCompleted;

  /// No description provided for @eduTuition.
  ///
  /// In en, this message translates to:
  /// **'Tuition'**
  String get eduTuition;

  /// No description provided for @eduUniversityDegree.
  ///
  /// In en, this message translates to:
  /// **'University degree'**
  String get eduUniversityDegree;

  /// No description provided for @eduYourNextStepAt18.
  ///
  /// In en, this message translates to:
  /// **'Your next step at 18'**
  String get eduYourNextStepAt18;

  /// No description provided for @eduYourProgrammeIsCompleteChooseAnOccupationTo.
  ///
  /// In en, this message translates to:
  /// **'Your programme is complete. Choose an occupation to start earning.'**
  String get eduYourProgrammeIsCompleteChooseAnOccupationTo;

  /// No description provided for @edu60ChanceCoversTuitionLeftAfterAScholarship.
  ///
  /// In en, this message translates to:
  /// **'60% chance. Covers tuition left after a scholarship.'**
  String get edu60ChanceCoversTuitionLeftAfterAScholarship;

  /// No description provided for @edu40ChanceCoversHalfOfTuitionThroughoutThe.
  ///
  /// In en, this message translates to:
  /// **'40% chance. Covers half of tuition throughout the programme.'**
  String get edu40ChanceCoversHalfOfTuitionThroughoutThe;

  /// No description provided for @edu75ChanceBorrowsOnlyUncoveredTuitionUpTo.
  ///
  /// In en, this message translates to:
  /// **'75% chance. Borrows only uncovered tuition up to the programme limit. Repay up to RM150 monthly once working, interest-free in this game.'**
  String get edu75ChanceBorrowsOnlyUncoveredTuitionUpTo;

  /// No description provided for @eduMonthsUntilBirthday.
  ///
  /// In en, this message translates to:
  /// **'months until birthday'**
  String get eduMonthsUntilBirthday;

  /// No description provided for @adultEmployerReimbursement.
  ///
  /// In en, this message translates to:
  /// **'Employer reimbursement'**
  String get adultEmployerReimbursement;

  /// No description provided for @adultEmployerReimbursementDueThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Employer reimbursement due this month'**
  String get adultEmployerReimbursementDueThisMonth;

  /// No description provided for @adultEmployerReimbursementNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Employer reimbursement next month'**
  String get adultEmployerReimbursementNextMonth;

  /// No description provided for @adultEmployerSponsorship.
  ///
  /// In en, this message translates to:
  /// **'Employer sponsorship'**
  String get adultEmployerSponsorship;

  /// No description provided for @adultEmployerSupportHasA60ApprovalChanceAnd.
  ///
  /// In en, this message translates to:
  /// **'Employer support has a 60% approval chance and covers half the fee. Sponsorship pays immediately. Reimbursement returns your advance the following month.'**
  String get adultEmployerSupportHasA60ApprovalChanceAnd;

  /// No description provided for @adultKWSPEducationSavings.
  ///
  /// In en, this message translates to:
  /// **'KWSP education savings'**
  String get adultKWSPEducationSavings;

  /// No description provided for @adultKWSPEducationWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'KWSP education withdrawal'**
  String get adultKWSPEducationWithdrawal;

  /// No description provided for @adultMastersDegree.
  ///
  /// In en, this message translates to:
  /// **'Master’s degree'**
  String get adultMastersDegree;

  /// No description provided for @adultNoEmployerSupport.
  ///
  /// In en, this message translates to:
  /// **'No employer support'**
  String get adultNoEmployerSupport;

  /// No description provided for @adultPauseStudies.
  ///
  /// In en, this message translates to:
  /// **'Pause studies'**
  String get adultPauseStudies;

  /// No description provided for @adultResumeStudies.
  ///
  /// In en, this message translates to:
  /// **'Resume studies'**
  String get adultResumeStudies;

  /// No description provided for @pursueTertiaryStudies.
  ///
  /// In en, this message translates to:
  /// **'Pursue tertiary studies'**
  String get pursueTertiaryStudies;

  /// No description provided for @careerProfile.
  ///
  /// In en, this message translates to:
  /// **'Career profile'**
  String get careerProfile;

  /// No description provided for @highestQualification.
  ///
  /// In en, this message translates to:
  /// **'Highest qualification'**
  String get highestQualification;

  /// No description provided for @completeDegreeToUnlockMasters.
  ///
  /// In en, this message translates to:
  /// **'Complete a university degree to unlock master’s studies.'**
  String get completeDegreeToUnlockMasters;

  /// No description provided for @adultStudiesPaused.
  ///
  /// In en, this message translates to:
  /// **'Studies paused'**
  String get adultStudiesPaused;

  /// No description provided for @adultStudyAlongsideYourJobAndKeepYourSalary.
  ///
  /// In en, this message translates to:
  /// **'Study alongside your job and keep your salary. Pausing keeps your completed months and funding decisions.'**
  String get adultStudyAlongsideYourJobAndKeepYourSalary;

  /// No description provided for @adult85ApprovalBeforeAge55UsesYourAvailable.
  ///
  /// In en, this message translates to:
  /// **'85% approval before age 55. Uses your available KWSP savings after employer support.'**
  String get adult85ApprovalBeforeAge55UsesYourAvailable;

  /// No description provided for @adult75ApprovalThroughAge45CoversRemainingFees.
  ///
  /// In en, this message translates to:
  /// **'75% approval through age 45. Covers remaining fees up to the loan cap. Master’s funding requires a public university.'**
  String get adult75ApprovalThroughAge45CoversRemainingFees;

  /// No description provided for @adultStudyProgramme.
  ///
  /// In en, this message translates to:
  /// **'Programme'**
  String get adultStudyProgramme;

  /// No description provided for @adultStudySalary.
  ///
  /// In en, this message translates to:
  /// **'Keep your salary while you study.'**
  String get adultStudySalary;

  /// No description provided for @adultStudyMastersLocked.
  ///
  /// In en, this message translates to:
  /// **'Requires a university degree.'**
  String get adultStudyMastersLocked;

  /// No description provided for @adultStudyInstitution.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get adultStudyInstitution;

  /// No description provided for @adultStudyPublic.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get adultStudyPublic;

  /// No description provided for @adultStudyPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get adultStudyPrivate;

  /// No description provided for @adultStudyDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get adultStudyDuration;

  /// No description provided for @adultStudyMonths.
  ///
  /// In en, this message translates to:
  /// **'{count} months'**
  String adultStudyMonths(int count);

  /// No description provided for @adultStudyFunding.
  ///
  /// In en, this message translates to:
  /// **'Funding'**
  String get adultStudyFunding;

  /// No description provided for @adultStudyRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Study and funding rules'**
  String get adultStudyRulesTitle;

  /// No description provided for @adultStudyEmployer.
  ///
  /// In en, this message translates to:
  /// **'Employer support'**
  String get adultStudyEmployer;

  /// No description provided for @adultStudyNoAid.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get adultStudyNoAid;

  /// No description provided for @adultStudySponsorship.
  ///
  /// In en, this message translates to:
  /// **'Sponsorship'**
  String get adultStudySponsorship;

  /// No description provided for @adultStudyReimbursement.
  ///
  /// In en, this message translates to:
  /// **'Reimbursement'**
  String get adultStudyReimbursement;

  /// No description provided for @adultStudyEmployerTerms.
  ///
  /// In en, this message translates to:
  /// **'60% approval · Covers 50% of tuition'**
  String get adultStudyEmployerTerms;

  /// No description provided for @adultStudySponsorshipTiming.
  ///
  /// In en, this message translates to:
  /// **'Employer pays this month.'**
  String get adultStudySponsorshipTiming;

  /// No description provided for @adultStudyReimbursementTiming.
  ///
  /// In en, this message translates to:
  /// **'Employer reimburses you next month.'**
  String get adultStudyReimbursementTiming;

  /// No description provided for @adultStudyEpfSummary.
  ///
  /// In en, this message translates to:
  /// **'85% approval · {amount} available'**
  String adultStudyEpfSummary(String amount);

  /// No description provided for @adultStudyEpfAgeLimit.
  ///
  /// In en, this message translates to:
  /// **'Available before age 55'**
  String get adultStudyEpfAgeLimit;

  /// No description provided for @adultStudyNoEpfSavings.
  ///
  /// In en, this message translates to:
  /// **'No KWSP education savings'**
  String get adultStudyNoEpfSavings;

  /// No description provided for @adultStudyPtptn.
  ///
  /// In en, this message translates to:
  /// **'PTPTN loan'**
  String get adultStudyPtptn;

  /// No description provided for @adultStudyLoanSummary.
  ///
  /// In en, this message translates to:
  /// **'75% approval · Covers remaining tuition up to the loan cap'**
  String get adultStudyLoanSummary;

  /// No description provided for @adultStudyLoanAgeLimit.
  ///
  /// In en, this message translates to:
  /// **'Available through age 45'**
  String get adultStudyLoanAgeLimit;

  /// No description provided for @adultStudyLoanMastersLimit.
  ///
  /// In en, this message translates to:
  /// **'Master’s loan requires a public institution'**
  String get adultStudyLoanMastersLimit;

  /// No description provided for @adultStudyEnrol.
  ///
  /// In en, this message translates to:
  /// **'Enrol'**
  String get adultStudyEnrol;

  /// No description provided for @adultStudyFundingAtEnrolment.
  ///
  /// In en, this message translates to:
  /// **'Funding decisions are made at enrolment.'**
  String get adultStudyFundingAtEnrolment;

  /// No description provided for @withdrawFromProgramme.
  ///
  /// In en, this message translates to:
  /// **'Withdraw from programme'**
  String get withdrawFromProgramme;

  /// No description provided for @confirmProgrammeWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdraw from programme?'**
  String get confirmProgrammeWithdrawal;

  /// No description provided for @programmeWithdrawalDetails.
  ///
  /// In en, this message translates to:
  /// **'Your current programme ends and its progress is cleared. Future tuition and funding stop, and any PTPTN debt remains repayable.'**
  String get programmeWithdrawalDetails;

  /// No description provided for @monthUntilBirthday.
  ///
  /// In en, this message translates to:
  /// **'month until birthday'**
  String get monthUntilBirthday;

  /// No description provided for @lookingForWork.
  ///
  /// In en, this message translates to:
  /// **'Looking for work'**
  String get lookingForWork;

  /// No description provided for @jobHired.
  ///
  /// In en, this message translates to:
  /// **'You got the job. Your salary starts this month.'**
  String get jobHired;

  /// No description provided for @jobRejected.
  ///
  /// In en, this message translates to:
  /// **'This application was unsuccessful. You can apply again next month.'**
  String get jobRejected;

  /// No description provided for @jobSalaryPaused.
  ///
  /// In en, this message translates to:
  /// **'Salary paused while you look for work.'**
  String get jobSalaryPaused;

  /// No description provided for @managerWarning.
  ///
  /// In en, this message translates to:
  /// **'Manager warning'**
  String get managerWarning;

  /// No description provided for @jobApplications.
  ///
  /// In en, this message translates to:
  /// **'Job applications'**
  String get jobApplications;

  /// No description provided for @jobWarningDetails.
  ///
  /// In en, this message translates to:
  /// **'Your Budget Score was below 35 for three months in a row. Score at least 35 next month to keep your job.'**
  String get jobWarningDetails;

  /// No description provided for @hiringChance.
  ///
  /// In en, this message translates to:
  /// **'Hiring chance'**
  String get hiringChance;

  /// No description provided for @hiringReviewDetails.
  ///
  /// In en, this message translates to:
  /// **'Your last three completed months count. Cover essentials and avoid optional purchases while looking for work.'**
  String get hiringReviewDetails;

  /// No description provided for @jobResumeStudy.
  ///
  /// In en, this message translates to:
  /// **'Open Education to resume your studies while looking for work. Check your tuition first.'**
  String get jobResumeStudy;

  /// No description provided for @applyAgainNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Apply again next month'**
  String get applyAgainNextMonth;

  /// No description provided for @applyForJob.
  ///
  /// In en, this message translates to:
  /// **'Apply for a job'**
  String get applyForJob;

  /// No description provided for @jobDismissalDetails.
  ///
  /// In en, this message translates to:
  /// **'Your manager ended your employment after four months in a row with a Budget Score below 35. Apply for a new job from Home.'**
  String get jobDismissalDetails;

  /// No description provided for @startingCareerLevel.
  ///
  /// In en, this message translates to:
  /// **'Starting career level'**
  String get startingCareerLevel;

  /// No description provided for @careerEntryLevel.
  ///
  /// In en, this message translates to:
  /// **'Entry-level career'**
  String get careerEntryLevel;

  /// No description provided for @careerExperiencedLevel.
  ///
  /// In en, this message translates to:
  /// **'Experienced career'**
  String get careerExperiencedLevel;

  /// No description provided for @careerAdvancedLevel.
  ///
  /// In en, this message translates to:
  /// **'Advanced career'**
  String get careerAdvancedLevel;

  /// No description provided for @companyDirector.
  ///
  /// In en, this message translates to:
  /// **'Company director'**
  String get companyDirector;

  /// No description provided for @fixedSalaryOffer.
  ///
  /// In en, this message translates to:
  /// **'Fixed monthly salary offer'**
  String get fixedSalaryOffer;

  /// No description provided for @changeOccupation.
  ///
  /// In en, this message translates to:
  /// **'Change occupation'**
  String get changeOccupation;

  /// No description provided for @careerPromotion.
  ///
  /// In en, this message translates to:
  /// **'Career promotion'**
  String get careerPromotion;

  /// No description provided for @newMonthlySalary.
  ///
  /// In en, this message translates to:
  /// **'New monthly salary'**
  String get newMonthlySalary;

  /// No description provided for @householdIncomeBenchmark.
  ///
  /// In en, this message translates to:
  /// **'Average household income benchmark'**
  String get householdIncomeBenchmark;

  /// No description provided for @salaryBudgetHelp.
  ///
  /// In en, this message translates to:
  /// **'A salary offer stays fixed until a promotion or job change. Youth allowances can vary each month. Open Spending to see purchases by category.'**
  String get salaryBudgetHelp;

  /// No description provided for @businessStartupExpense.
  ///
  /// In en, this message translates to:
  /// **'Business startup capital'**
  String get businessStartupExpense;

  /// No description provided for @unfinishedQuests.
  ///
  /// In en, this message translates to:
  /// **'Unfinished quests'**
  String get unfinishedQuests;

  /// No description provided for @playTutorial.
  ///
  /// In en, this message translates to:
  /// **'Play tutorial'**
  String get playTutorial;

  /// No description provided for @replayTutorial.
  ///
  /// In en, this message translates to:
  /// **'Replay tutorial'**
  String get replayTutorial;

  /// No description provided for @exitTutorial.
  ///
  /// In en, this message translates to:
  /// **'Exit tutorial'**
  String get exitTutorial;

  /// No description provided for @finishTutorial.
  ///
  /// In en, this message translates to:
  /// **'Finish tutorial'**
  String get finishTutorial;

  /// No description provided for @nextTutorialStep.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get nextTutorialStep;

  /// No description provided for @practiceHousehold.
  ///
  /// In en, this message translates to:
  /// **'Practice household'**
  String get practiceHousehold;

  /// No description provided for @practiceMonth.
  ///
  /// In en, this message translates to:
  /// **'Practice month'**
  String get practiceMonth;

  /// No description provided for @startPracticeMonth.
  ///
  /// In en, this message translates to:
  /// **'Start practice month'**
  String get startPracticeMonth;

  /// No description provided for @tutorialOffer.
  ///
  /// In en, this message translates to:
  /// **'Try different spending choices and see how they affect your household. Exit anytime.'**
  String get tutorialOffer;

  /// No description provided for @tutorialSetup.
  ///
  /// In en, this message translates to:
  /// **'Choose an age and household tier. Age changes your expenses and quests. The tier sets your starting finances, and a career sets your salary.'**
  String get tutorialSetup;

  /// No description provided for @tutorialHome.
  ///
  /// In en, this message translates to:
  /// **'Find your bank balance and monthly income or allowance.'**
  String get tutorialHome;

  /// No description provided for @tutorialShop.
  ///
  /// In en, this message translates to:
  /// **'Enter Seri Pagi, add groceries to your basket, then review and pay with practice money.'**
  String get tutorialShop;

  /// No description provided for @tutorialSpending.
  ///
  /// In en, this message translates to:
  /// **'In Spending, open your purchase list, remove one grocery unit and check the refund.'**
  String get tutorialSpending;

  /// No description provided for @tutorialQuests.
  ///
  /// In en, this message translates to:
  /// **'Read a quest marked Checked at month-end. The results will name any unfinished quests.'**
  String get tutorialQuests;

  /// No description provided for @tutorialYouthAssets.
  ///
  /// In en, this message translates to:
  /// **'Open the sample household car to see what it is worth.'**
  String get tutorialYouthAssets;

  /// No description provided for @tutorialAssets.
  ///
  /// In en, this message translates to:
  /// **'Open the sample car to see its monthly instalment and resale value.'**
  String get tutorialAssets;

  /// No description provided for @tutorialCloseMonth.
  ///
  /// In en, this message translates to:
  /// **'Scroll down on Home to end the month. Review your net savings and unfinished quests.'**
  String get tutorialCloseMonth;

  /// No description provided for @tutorialStepsBeforeClose.
  ///
  /// In en, this message translates to:
  /// **'Follow the tutorial steps before ending the month.'**
  String get tutorialStepsBeforeClose;

  /// No description provided for @scenarioBuySupplies.
  ///
  /// In en, this message translates to:
  /// **'Buy new supplies'**
  String get scenarioBuySupplies;

  /// No description provided for @scenarioBoughtSupplies.
  ///
  /// In en, this message translates to:
  /// **'You bought a full set of new supplies.'**
  String get scenarioBoughtSupplies;

  /// No description provided for @scenarioReuse.
  ///
  /// In en, this message translates to:
  /// **'Reuse materials at home'**
  String get scenarioReuse;

  /// No description provided for @scenarioReused.
  ///
  /// In en, this message translates to:
  /// **'You reused materials and paid for the missing supplies.'**
  String get scenarioReused;

  /// No description provided for @scenarioOwnGift.
  ///
  /// In en, this message translates to:
  /// **'Buy a gift yourself'**
  String get scenarioOwnGift;

  /// No description provided for @scenarioOwnGiftResult.
  ///
  /// In en, this message translates to:
  /// **'You covered the full cost of your gift.'**
  String get scenarioOwnGiftResult;

  /// No description provided for @scenarioGroupGift.
  ///
  /// In en, this message translates to:
  /// **'Chip in for a group gift'**
  String get scenarioGroupGift;

  /// No description provided for @scenarioGroupGiftResult.
  ///
  /// In en, this message translates to:
  /// **'You split the cost of a shared gift with friends.'**
  String get scenarioGroupGiftResult;

  /// No description provided for @scenarioSameDay.
  ///
  /// In en, this message translates to:
  /// **'Get a same-day repair'**
  String get scenarioSameDay;

  /// No description provided for @scenarioSameDayResult.
  ///
  /// In en, this message translates to:
  /// **'You paid for a same-day repair and got your phone back immediately.'**
  String get scenarioSameDayResult;

  /// No description provided for @scenarioBorrowPhone.
  ///
  /// In en, this message translates to:
  /// **'Borrow a spare phone while you wait'**
  String get scenarioBorrowPhone;

  /// No description provided for @scenarioBorrowPhoneResult.
  ///
  /// In en, this message translates to:
  /// **'You borrowed a spare phone and booked a cheaper repair slot.'**
  String get scenarioBorrowPhoneResult;

  /// No description provided for @scenarioExpressCar.
  ///
  /// In en, this message translates to:
  /// **'Pay for an express repair'**
  String get scenarioExpressCar;

  /// No description provided for @scenarioExpressCarResult.
  ///
  /// In en, this message translates to:
  /// **'You paid for priority service to get the car back sooner.'**
  String get scenarioExpressCarResult;

  /// No description provided for @scenarioTransit.
  ///
  /// In en, this message translates to:
  /// **'Take transit while the garage repairs it'**
  String get scenarioTransit;

  /// No description provided for @scenarioTransitResult.
  ///
  /// In en, this message translates to:
  /// **'You paid for a standard repair and temporary transit fares.'**
  String get scenarioTransitResult;

  /// No description provided for @scenarioDisruption.
  ///
  /// In en, this message translates to:
  /// **'Transport disruption'**
  String get scenarioDisruption;

  /// No description provided for @scenarioDisruptionPrompt.
  ///
  /// In en, this message translates to:
  /// **'Your usual route is unavailable for several days.'**
  String get scenarioDisruptionPrompt;

  /// No description provided for @scenarioDirectRide.
  ///
  /// In en, this message translates to:
  /// **'Book rides directly'**
  String get scenarioDirectRide;

  /// No description provided for @scenarioDirectRideResult.
  ///
  /// In en, this message translates to:
  /// **'You paid for direct rides and kept your usual departure time.'**
  String get scenarioDirectRideResult;

  /// No description provided for @scenarioBus.
  ///
  /// In en, this message translates to:
  /// **'Leave earlier and take a bus detour'**
  String get scenarioBus;

  /// No description provided for @scenarioBusResult.
  ///
  /// In en, this message translates to:
  /// **'You paid lower fares and spent more time commuting.'**
  String get scenarioBusResult;

  /// No description provided for @scenarioHost.
  ///
  /// In en, this message translates to:
  /// **'Host the full celebration'**
  String get scenarioHost;

  /// No description provided for @scenarioHostResult.
  ///
  /// In en, this message translates to:
  /// **'You covered the food and supplies for the gathering.'**
  String get scenarioHostResult;

  /// No description provided for @scenarioPotluck.
  ///
  /// In en, this message translates to:
  /// **'Organise a potluck'**
  String get scenarioPotluck;

  /// No description provided for @scenarioPotluckResult.
  ///
  /// In en, this message translates to:
  /// **'Guests brought dishes and you covered the basics.'**
  String get scenarioPotluckResult;

  /// No description provided for @scenarioUrgentFridge.
  ///
  /// In en, this message translates to:
  /// **'Book an urgent callout'**
  String get scenarioUrgentFridge;

  /// No description provided for @scenarioUrgentFridgeResult.
  ///
  /// In en, this message translates to:
  /// **'You paid the urgent callout rate to get the fridge running sooner.'**
  String get scenarioUrgentFridgeResult;

  /// No description provided for @scenarioNeighbour.
  ///
  /// In en, this message translates to:
  /// **'Store groceries with a neighbour and wait'**
  String get scenarioNeighbour;

  /// No description provided for @scenarioNeighbourResult.
  ///
  /// In en, this message translates to:
  /// **'A neighbour stored your groceries until your standard repair appointment.'**
  String get scenarioNeighbourResult;

  /// No description provided for @scenarioFullSupport.
  ///
  /// In en, this message translates to:
  /// **'Cover the full amount'**
  String get scenarioFullSupport;

  /// No description provided for @scenarioFullSupportResult.
  ///
  /// In en, this message translates to:
  /// **'You covered the shortfall yourself.'**
  String get scenarioFullSupportResult;

  /// No description provided for @scenarioSplitSupport.
  ///
  /// In en, this message translates to:
  /// **'Split the contribution with family'**
  String get scenarioSplitSupport;

  /// No description provided for @scenarioSplitSupportResult.
  ///
  /// In en, this message translates to:
  /// **'Other family members helped cover the shortfall.'**
  String get scenarioSplitSupportResult;

  /// No description provided for @scenarioHelp.
  ///
  /// In en, this message translates to:
  /// **'When a scenario offers choices, compare their costs before deciding. Your choice affects your monthly result.'**
  String get scenarioHelp;

  /// No description provided for @budgetScore.
  ///
  /// In en, this message translates to:
  /// **'Budget Score'**
  String get budgetScore;

  /// No description provided for @wellbeingHousehold.
  ///
  /// In en, this message translates to:
  /// **'Household Wellbeing'**
  String get wellbeingHousehold;

  /// No description provided for @wellbeingStress.
  ///
  /// In en, this message translates to:
  /// **'Stress'**
  String get wellbeingStress;

  /// No description provided for @wellbeingJoy.
  ///
  /// In en, this message translates to:
  /// **'Joy'**
  String get wellbeingJoy;

  /// No description provided for @wellbeingStressHint.
  ///
  /// In en, this message translates to:
  /// **'Lower stress is better.'**
  String get wellbeingStressHint;

  /// No description provided for @householdSetup.
  ///
  /// In en, this message translates to:
  /// **'Household setup'**
  String get householdSetup;

  /// No description provided for @setupRandomise.
  ///
  /// In en, this message translates to:
  /// **'Randomise household'**
  String get setupRandomise;

  /// No description provided for @setupCustomise.
  ///
  /// In en, this message translates to:
  /// **'Customise your life'**
  String get setupCustomise;

  /// No description provided for @setupRecommended.
  ///
  /// In en, this message translates to:
  /// **'Randomise for the recommended gameplay'**
  String get setupRecommended;

  /// No description provided for @setupRandomProfile.
  ///
  /// In en, this message translates to:
  /// **'Draw a household aged 18–45 with a work or study background. Review your income and savings before you play.'**
  String get setupRandomProfile;

  /// No description provided for @setupRandomTutorial.
  ///
  /// In en, this message translates to:
  /// **'Your practice month uses the same household setup as your game.'**
  String get setupRandomTutorial;

  /// No description provided for @wellbeingHelp.
  ///
  /// In en, this message translates to:
  /// **'Health reflects how well you cover essentials. Stress rises when you spend more than you earn or your balance turns negative. Scenario choices can also affect Health, Stress and Joy.'**
  String get wellbeingHelp;

  /// No description provided for @wellbeingSpendingHint.
  ///
  /// In en, this message translates to:
  /// **'Cover your monthly essentials to improve your Budget Score. Purchases appear here automatically.'**
  String get wellbeingSpendingHint;

  /// No description provided for @setupTierOdds.
  ///
  /// In en, this message translates to:
  /// **'Chance per 100 households: B40 80 · M40 18 · T20 2'**
  String get setupTierOdds;

  /// No description provided for @quietRest.
  ///
  /// In en, this message translates to:
  /// **'Take time to rest at home'**
  String get quietRest;

  /// No description provided for @quietRestResult.
  ///
  /// In en, this message translates to:
  /// **'Your household took a quiet break and had time to recharge.'**
  String get quietRestResult;

  /// No description provided for @quietOuting.
  ///
  /// In en, this message translates to:
  /// **'Plan a free family outing'**
  String get quietOuting;

  /// No description provided for @quietOutingResult.
  ///
  /// In en, this message translates to:
  /// **'Your household spent time together without spending money.'**
  String get quietOutingResult;

  /// No description provided for @startJobInterview.
  ///
  /// In en, this message translates to:
  /// **'Start interview'**
  String get startJobInterview;

  /// No description provided for @jobInterview.
  ///
  /// In en, this message translates to:
  /// **'Job interview'**
  String get jobInterview;

  /// No description provided for @interviewQuestionProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {number} of 2'**
  String interviewQuestionProgress(int number);

  /// No description provided for @interviewHiringChance.
  ///
  /// In en, this message translates to:
  /// **'Hiring chance: {chance}%'**
  String interviewHiringChance(int chance);

  /// No description provided for @interviewRules.
  ///
  /// In en, this message translates to:
  /// **'Each correct answer adds 20 percentage points. A wrong answer ends the interview.'**
  String get interviewRules;

  /// No description provided for @reapplyInMonth.
  ///
  /// In en, this message translates to:
  /// **'You can reapply for this role in month {month}.'**
  String reapplyInMonth(int month);

  /// No description provided for @applicationRejected.
  ///
  /// In en, this message translates to:
  /// **'Application rejected'**
  String get applicationRejected;

  /// No description provided for @interviewPassedButRejected.
  ///
  /// In en, this message translates to:
  /// **'You answered both questions correctly. The employer declined your application despite a {chance}% hiring chance.'**
  String interviewPassedButRejected(int chance);

  /// No description provided for @incorrectAnswerRejection.
  ///
  /// In en, this message translates to:
  /// **'An incorrect answer reduced your hiring chance to 0%.'**
  String get incorrectAnswerRejection;

  /// No description provided for @interviewEncouragement.
  ///
  /// In en, this message translates to:
  /// **'“Every interview is practice for the next opportunity. Keep going.”'**
  String get interviewEncouragement;

  /// No description provided for @interviewServiceStock.
  ///
  /// In en, this message translates to:
  /// **'A customer asks for an item that is missing from the shelf. What should you do first?'**
  String get interviewServiceStock;

  /// No description provided for @interviewCheckStock.
  ///
  /// In en, this message translates to:
  /// **'Check stock and offer an alternative if needed.'**
  String get interviewCheckStock;

  /// No description provided for @interviewPromiseItem.
  ///
  /// In en, this message translates to:
  /// **'Promise it will arrive today.'**
  String get interviewPromiseItem;

  /// No description provided for @interviewEndConversation.
  ///
  /// In en, this message translates to:
  /// **'Send the customer away immediately.'**
  String get interviewEndConversation;

  /// No description provided for @interviewServiceAllergy.
  ///
  /// In en, this message translates to:
  /// **'A customer asks if a dish contains an ingredient they are allergic to. How should you respond?'**
  String get interviewServiceAllergy;

  /// No description provided for @interviewVerifyIngredients.
  ///
  /// In en, this message translates to:
  /// **'Check the ingredient list or verify with the kitchen.'**
  String get interviewVerifyIngredients;

  /// No description provided for @interviewGuessIngredients.
  ///
  /// In en, this message translates to:
  /// **'Guess based on how the dish looks.'**
  String get interviewGuessIngredients;

  /// No description provided for @interviewRecommendPopular.
  ///
  /// In en, this message translates to:
  /// **'Recommend the most popular dish straight away.'**
  String get interviewRecommendPopular;

  /// No description provided for @interviewTechnicalLabels.
  ///
  /// In en, this message translates to:
  /// **'A package label and the dispatch record show different addresses. What should you do?'**
  String get interviewTechnicalLabels;

  /// No description provided for @interviewCheckShipment.
  ///
  /// In en, this message translates to:
  /// **'Hold the package and verify the delivery address.'**
  String get interviewCheckShipment;

  /// No description provided for @interviewSendShipment.
  ///
  /// In en, this message translates to:
  /// **'Send it to the address on the label.'**
  String get interviewSendShipment;

  /// No description provided for @interviewSwapLabels.
  ///
  /// In en, this message translates to:
  /// **'Swap its label with another package.'**
  String get interviewSwapLabels;

  /// No description provided for @interviewTechnicalTracking.
  ///
  /// In en, this message translates to:
  /// **'A tracking system shows the same delivery as pending and completed. How do you investigate?'**
  String get interviewTechnicalTracking;

  /// No description provided for @interviewCompareRecords.
  ///
  /// In en, this message translates to:
  /// **'Compare the scan history and proof of delivery.'**
  String get interviewCompareRecords;

  /// No description provided for @interviewClearRecords.
  ///
  /// In en, this message translates to:
  /// **'Clear the tracking history and start over.'**
  String get interviewClearRecords;

  /// No description provided for @interviewCloseIssue.
  ///
  /// In en, this message translates to:
  /// **'Mark it completed and close the issue.'**
  String get interviewCloseIssue;

  /// No description provided for @interviewBusinessPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Someone calls to ask for details from a customer account. What should you do first?'**
  String get interviewBusinessPrivacy;

  /// No description provided for @interviewVerifyIdentity.
  ///
  /// In en, this message translates to:
  /// **'Verify their identity and permission to access the account.'**
  String get interviewVerifyIdentity;

  /// No description provided for @interviewShareDetails.
  ///
  /// In en, this message translates to:
  /// **'Share the details and ask who is calling afterward.'**
  String get interviewShareDetails;

  /// No description provided for @interviewConfirmName.
  ///
  /// In en, this message translates to:
  /// **'Share the details if they know the customer name.'**
  String get interviewConfirmName;

  /// No description provided for @interviewBusinessInvoice.
  ///
  /// In en, this message translates to:
  /// **'You spot a supplier invoice that may have been entered twice. What should you do?'**
  String get interviewBusinessInvoice;

  /// No description provided for @interviewCheckInvoice.
  ///
  /// In en, this message translates to:
  /// **'Compare the invoice and payment records before approving it.'**
  String get interviewCheckInvoice;

  /// No description provided for @interviewPayInvoice.
  ///
  /// In en, this message translates to:
  /// **'Pay it again to avoid delaying the supplier.'**
  String get interviewPayInvoice;

  /// No description provided for @interviewDeleteInvoice.
  ///
  /// In en, this message translates to:
  /// **'Delete both entries from the records.'**
  String get interviewDeleteInvoice;

  /// No description provided for @setupNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get setupNext;

  /// No description provided for @setupBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get setupBack;

  /// No description provided for @setupReview.
  ///
  /// In en, this message translates to:
  /// **'Review your household'**
  String get setupReview;

  /// No description provided for @setupSchool.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get setupSchool;

  /// No description provided for @setupOccupation.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get setupOccupation;

  /// No description provided for @setupStepProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String setupStepProgress(String current, String total);

  /// No description provided for @viewRollChances.
  ///
  /// In en, this message translates to:
  /// **'View chances'**
  String get viewRollChances;

  /// No description provided for @pickPartTime.
  ///
  /// In en, this message translates to:
  /// **'Choose part-time work'**
  String get pickPartTime;

  /// No description provided for @pickFullTime.
  ///
  /// In en, this message translates to:
  /// **'Choose full-time work'**
  String get pickFullTime;

  /// No description provided for @leavePartTime.
  ///
  /// In en, this message translates to:
  /// **'Leave job'**
  String get leavePartTime;

  /// No description provided for @partTimeMode.
  ///
  /// In en, this message translates to:
  /// **'Part-time'**
  String get partTimeMode;

  /// No description provided for @cafeCrew.
  ///
  /// In en, this message translates to:
  /// **'Café crew'**
  String get cafeCrew;

  /// No description provided for @retailAssistant.
  ///
  /// In en, this message translates to:
  /// **'Shop assistant'**
  String get retailAssistant;

  /// No description provided for @eventCrew.
  ///
  /// In en, this message translates to:
  /// **'Event crew'**
  String get eventCrew;

  /// No description provided for @leadCareer.
  ///
  /// In en, this message translates to:
  /// **'Lead career'**
  String get leadCareer;

  /// No description provided for @executiveCareer.
  ///
  /// In en, this message translates to:
  /// **'Executive career'**
  String get executiveCareer;

  /// No description provided for @regionalSales.
  ///
  /// In en, this message translates to:
  /// **'Regional sales director'**
  String get regionalSales;

  /// No description provided for @chiefCommercial.
  ///
  /// In en, this message translates to:
  /// **'Chief commercial officer'**
  String get chiefCommercial;

  /// No description provided for @techLead.
  ///
  /// In en, this message translates to:
  /// **'Technology lead'**
  String get techLead;

  /// No description provided for @techDirector.
  ///
  /// In en, this message translates to:
  /// **'Technology director'**
  String get techDirector;

  /// No description provided for @managingDirector.
  ///
  /// In en, this message translates to:
  /// **'Managing director'**
  String get managingDirector;

  /// No description provided for @groupDirector.
  ///
  /// In en, this message translates to:
  /// **'Group managing director'**
  String get groupDirector;

  /// No description provided for @shiftTerms.
  ///
  /// In en, this message translates to:
  /// **'{shifts} shifts/month · {hours}h per shift · RM{rate}/shift · RM{total}/month'**
  String shiftTerms(String shifts, String hours, String rate, String total);

  /// No description provided for @careerRollOdds.
  ///
  /// In en, this message translates to:
  /// **'Age {age} · Entry {entry}% · Experienced {experienced}% · Advanced {advanced}%'**
  String careerRollOdds(
      String age, String entry, String experienced, String advanced);

  /// No description provided for @rerollHousehold.
  ///
  /// In en, this message translates to:
  /// **'Reroll household'**
  String get rerollHousehold;

  /// No description provided for @setupRandomDescription.
  ///
  /// In en, this message translates to:
  /// **'Draw a household aged 18–45 with a work or study background. Review your income and savings before you play.'**
  String get setupRandomDescription;

  /// No description provided for @setupCustomDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose your age, household tier and career or school. Then put your budget to the test in month one.'**
  String get setupCustomDescription;

  /// No description provided for @nextPromotionMonths.
  ///
  /// In en, this message translates to:
  /// **'Next promotion · {months}/{requiredMonths} months'**
  String nextPromotionMonths(String months, String requiredMonths);

  /// No description provided for @ringgitRookie.
  ///
  /// In en, this message translates to:
  /// **'Ringgit Rookie'**
  String get ringgitRookie;

  /// No description provided for @budgetBuilder.
  ///
  /// In en, this message translates to:
  /// **'Budget Builder'**
  String get budgetBuilder;

  /// No description provided for @ringgitStrategist.
  ///
  /// In en, this message translates to:
  /// **'Ringgit Strategist'**
  String get ringgitStrategist;

  /// No description provided for @rollChance.
  ///
  /// In en, this message translates to:
  /// **'Your chance on each roll'**
  String get rollChance;

  /// No description provided for @lowerIncomeStart.
  ///
  /// In en, this message translates to:
  /// **'Lower-income start'**
  String get lowerIncomeStart;

  /// No description provided for @middleIncomeStart.
  ///
  /// In en, this message translates to:
  /// **'Middle-income start'**
  String get middleIncomeStart;

  /// No description provided for @higherIncomeStart.
  ///
  /// In en, this message translates to:
  /// **'Higher-income start'**
  String get higherIncomeStart;

  /// No description provided for @rerollSameOdds.
  ///
  /// In en, this message translates to:
  /// **'Every reroll uses the same odds.'**
  String get rerollSameOdds;

  /// No description provided for @workTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Work type'**
  String get workTypeLabel;

  /// No description provided for @fullTimeMode.
  ///
  /// In en, this message translates to:
  /// **'Full-time'**
  String get fullTimeMode;

  /// No description provided for @alongsideStudy.
  ///
  /// In en, this message translates to:
  /// **'Can fit alongside study.'**
  String get alongsideStudy;

  /// No description provided for @startGroup.
  ///
  /// In en, this message translates to:
  /// **'Starting household group'**
  String get startGroup;

  /// No description provided for @careerOfferHeading.
  ///
  /// In en, this message translates to:
  /// **'Career promotion offer'**
  String get careerOfferHeading;

  /// No description provided for @browsePartTime.
  ///
  /// In en, this message translates to:
  /// **'Explore part-time jobs'**
  String get browsePartTime;

  /// No description provided for @switchPay.
  ///
  /// In en, this message translates to:
  /// **'Monthly income with this job'**
  String get switchPay;

  /// No description provided for @confirmWork.
  ///
  /// In en, this message translates to:
  /// **'Confirm job choice'**
  String get confirmWork;

  /// No description provided for @resetRole.
  ///
  /// In en, this message translates to:
  /// **'Switching resets your time toward promotion.'**
  String get resetRole;

  /// No description provided for @loseOffer.
  ///
  /// In en, this message translates to:
  /// **'Your pending promotion offer will expire.'**
  String get loseOffer;

  /// No description provided for @loseAid.
  ///
  /// In en, this message translates to:
  /// **'Employer funding and pending employer applications will end.'**
  String get loseAid;

  /// No description provided for @studyAllowance.
  ///
  /// In en, this message translates to:
  /// **'Student allowance'**
  String get studyAllowance;

  /// No description provided for @monthlyChange.
  ///
  /// In en, this message translates to:
  /// **'Monthly change'**
  String get monthlyChange;

  /// No description provided for @startingCareerChances.
  ///
  /// In en, this message translates to:
  /// **'Starting career chances'**
  String get startingCareerChances;

  /// No description provided for @careerChancesDescription.
  ///
  /// In en, this message translates to:
  /// **'Odds of each career level if the household roll picks age {age}.'**
  String careerChancesDescription(String age);

  /// No description provided for @practicePlanTeen.
  ///
  /// In en, this message translates to:
  /// **'Check your allowance and decide how much to keep for a surprise expense.'**
  String get practicePlanTeen;

  /// No description provided for @practicePlanAdult.
  ///
  /// In en, this message translates to:
  /// **'Check what’s left after bills. Leave room for a surprise expense.'**
  String get practicePlanAdult;

  /// No description provided for @practiceShopTeen.
  ///
  /// In en, this message translates to:
  /// **'Your family covers household essentials. Compare prices for your own purchases and keep some allowance.'**
  String get practiceShopTeen;

  /// No description provided for @practiceShopAdult.
  ///
  /// In en, this message translates to:
  /// **'Cover groceries and healthcare. Compare prices and check what is still missing before you buy more.'**
  String get practiceShopAdult;

  /// No description provided for @practiceReviewSpending.
  ///
  /// In en, this message translates to:
  /// **'Review what you paid. Try removing a purchase and see how it changes your monthly balance.'**
  String get practiceReviewSpending;

  /// No description provided for @practiceChooseQuest.
  ///
  /// In en, this message translates to:
  /// **'Pick an achievable quest. Can you finish with {amount} saved?'**
  String practiceChooseQuest(String amount);

  /// No description provided for @practiceAssetsTeen.
  ///
  /// In en, this message translates to:
  /// **'Open the sample car to see what a household asset is worth.'**
  String get practiceAssetsTeen;

  /// No description provided for @practiceAssetsAdult.
  ///
  /// In en, this message translates to:
  /// **'Open the sample car to see the instalment your monthly budget already includes.'**
  String get practiceAssetsAdult;

  /// No description provided for @practiceReady.
  ///
  /// In en, this message translates to:
  /// **'Select End month on Home when ready, then compare the cost and well-being effects of each event option.'**
  String get practiceReady;

  /// No description provided for @practiceNeeds.
  ///
  /// In en, this message translates to:
  /// **'Still needed · {items}'**
  String practiceNeeds(String items);

  /// No description provided for @practiceNeedsMet.
  ///
  /// In en, this message translates to:
  /// **'Essentials covered. Extra spending adds no more coverage.'**
  String get practiceNeedsMet;

  /// No description provided for @practiceNetBeforeEvent.
  ///
  /// In en, this message translates to:
  /// **'Projected monthly net before the event · {amount}'**
  String practiceNetBeforeEvent(String amount);

  /// No description provided for @practiceNetAfterChoice.
  ///
  /// In en, this message translates to:
  /// **'Projected monthly net · {amount}'**
  String practiceNetAfterChoice(String amount);

  /// No description provided for @practiceBackToPlan.
  ///
  /// In en, this message translates to:
  /// **'Back to plan'**
  String get practiceBackToPlan;

  /// No description provided for @practiceStartMyGame.
  ///
  /// In en, this message translates to:
  /// **'Start my game'**
  String get practiceStartMyGame;

  /// No description provided for @practiceReturnToGame.
  ///
  /// In en, this message translates to:
  /// **'Return to my game'**
  String get practiceReturnToGame;

  /// No description provided for @practiceWhyResult.
  ///
  /// In en, this message translates to:
  /// **'What shaped your month'**
  String get practiceWhyResult;

  /// No description provided for @practiceRecapGaps.
  ///
  /// In en, this message translates to:
  /// **'You were short on {items}. Missing essentials lowers Budget Score and limits Health gains.'**
  String practiceRecapGaps(String items);

  /// No description provided for @practiceRecapNeedsMet.
  ///
  /// In en, this message translates to:
  /// **'You covered your essentials, which helped Budget Score and Health.'**
  String get practiceRecapNeedsMet;

  /// No description provided for @practiceRecapWithinIncome.
  ///
  /// In en, this message translates to:
  /// **'Your regular spending and event fit within your income. Staying within income helps Budget Score and eases Stress.'**
  String get practiceRecapWithinIncome;

  /// No description provided for @practiceRecapShortfall.
  ///
  /// In en, this message translates to:
  /// **'Your regular spending and event exceeded your income. This pulled Budget Score down and raised Stress.'**
  String get practiceRecapShortfall;

  /// No description provided for @practiceRecapQuests.
  ///
  /// In en, this message translates to:
  /// **'Completed quests can add points to your Budget Score.'**
  String get practiceRecapQuests;

  /// No description provided for @practiceRetryEssentials.
  ///
  /// In en, this message translates to:
  /// **'On a retry, cover one more essential and compare the results.'**
  String get practiceRetryEssentials;

  /// No description provided for @practiceRetryShortfall.
  ///
  /// In en, this message translates to:
  /// **'On a retry, swap one purchase or try a lower-cost event choice.'**
  String get practiceRetryShortfall;

  /// No description provided for @practiceRetryChoice.
  ///
  /// In en, this message translates to:
  /// **'On a retry, change one decision to see what happens to savings and well-being.'**
  String get practiceRetryChoice;

  /// No description provided for @practiceSinceLastAttempt.
  ///
  /// In en, this message translates to:
  /// **'Change from your last attempt'**
  String get practiceSinceLastAttempt;

  /// No description provided for @practiceStepProgress.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String practiceStepProgress(String step, String total);

  /// No description provided for @practicePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan your month'**
  String get practicePlanTitle;

  /// No description provided for @practiceShopTitle.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials'**
  String get practiceShopTitle;

  /// No description provided for @practiceYouthShopTitle.
  ///
  /// In en, this message translates to:
  /// **'Shop with your allowance'**
  String get practiceYouthShopTitle;

  /// No description provided for @practiceSpendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Review spending'**
  String get practiceSpendingTitle;

  /// No description provided for @practiceQuestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a quest'**
  String get practiceQuestsTitle;

  /// No description provided for @practiceAssetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review your assets'**
  String get practiceAssetsTitle;

  /// No description provided for @practiceEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish your practice month'**
  String get practiceEndTitle;

  /// No description provided for @practiceProjectedBalance.
  ///
  /// In en, this message translates to:
  /// **'Projected balance before the event'**
  String get practiceProjectedBalance;

  /// No description provided for @practiceNeedsTitle.
  ///
  /// In en, this message translates to:
  /// **'Still needed'**
  String get practiceNeedsTitle;

  /// No description provided for @practiceGoToTab.
  ///
  /// In en, this message translates to:
  /// **'Go to {tab}'**
  String practiceGoToTab(String tab);

  /// No description provided for @glossaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Glossary'**
  String get glossaryTitle;

  /// No description provided for @glossaryIntro.
  ///
  /// In en, this message translates to:
  /// **'Understand the terms before your next choice.'**
  String get glossaryIntro;

  /// No description provided for @glossarySearch.
  ///
  /// In en, this message translates to:
  /// **'Search terms or abbreviations'**
  String get glossarySearch;

  /// No description provided for @glossaryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matching terms. Try PTPTN, EPF or savings.'**
  String get glossaryEmpty;

  /// No description provided for @glossaryMeaning.
  ///
  /// In en, this message translates to:
  /// **'What it means'**
  String get glossaryMeaning;

  /// No description provided for @glossaryGame.
  ///
  /// In en, this message translates to:
  /// **'In Ringgit Savvy'**
  String get glossaryGame;

  /// No description provided for @glossaryClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get glossaryClose;

  /// No description provided for @glossaryClear.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get glossaryClear;

  /// No description provided for @glossaryExplain.
  ///
  /// In en, this message translates to:
  /// **'Explain this term'**
  String get glossaryExplain;

  /// No description provided for @glossaryPtptnTitle.
  ///
  /// In en, this message translates to:
  /// **'PTPTN'**
  String get glossaryPtptnTitle;

  /// No description provided for @glossaryPtptnMeaning.
  ///
  /// In en, this message translates to:
  /// **'Perbadanan Tabung Pendidikan Tinggi Nasional provides education loans for eligible tertiary students.'**
  String get glossaryPtptnMeaning;

  /// No description provided for @glossaryPtptnGame.
  ///
  /// In en, this message translates to:
  /// **'Approved funding covers uncovered tuition up to the programme limit and adds to education debt. Repayments are simplified and interest-free in this game.'**
  String get glossaryPtptnGame;

  /// No description provided for @glossaryEpfTitle.
  ///
  /// In en, this message translates to:
  /// **'KWSP / EPF'**
  String get glossaryEpfTitle;

  /// No description provided for @glossaryEpfMeaning.
  ///
  /// In en, this message translates to:
  /// **'Kumpulan Wang Simpanan Pekerja (Employees Provident Fund) manages retirement savings. Eligible members can use some savings for education.'**
  String get glossaryEpfMeaning;

  /// No description provided for @glossaryEpfGame.
  ///
  /// In en, this message translates to:
  /// **'An approved education withdrawal helps pay tuition using your available KWSP education savings, reducing that balance.'**
  String get glossaryEpfGame;

  /// No description provided for @glossaryTierTitle.
  ///
  /// In en, this message translates to:
  /// **'B40 / M40 / T20'**
  String get glossaryTierTitle;

  /// No description provided for @glossaryTierMeaning.
  ///
  /// In en, this message translates to:
  /// **'Household income groups: the bottom 40%, middle 40% and top 20%. These describe household income, not job titles.'**
  String get glossaryTierMeaning;

  /// No description provided for @glossaryTierGame.
  ///
  /// In en, this message translates to:
  /// **'Your starting group helps determine household needs and starting resources. Check Spending for your essential targets.'**
  String get glossaryTierGame;

  /// No description provided for @glossaryScholarshipTitle.
  ///
  /// In en, this message translates to:
  /// **'Scholarship'**
  String get glossaryScholarshipTitle;

  /// No description provided for @glossaryScholarshipMeaning.
  ///
  /// In en, this message translates to:
  /// **'Education funding awarded under a provider’s conditions. It differs from borrowing money.'**
  String get glossaryScholarshipMeaning;

  /// No description provided for @glossaryScholarshipGame.
  ///
  /// In en, this message translates to:
  /// **'An approved scholarship covers half of programme tuition in this simulation.'**
  String get glossaryScholarshipGame;

  /// No description provided for @glossaryEmployerTitle.
  ///
  /// In en, this message translates to:
  /// **'Employer sponsorship / reimbursement'**
  String get glossaryEmployerTitle;

  /// No description provided for @glossaryEmployerMeaning.
  ///
  /// In en, this message translates to:
  /// **'An employer helps pay education costs. With reimbursement, you pay first and receive money back later.'**
  String get glossaryEmployerMeaning;

  /// No description provided for @glossaryEmployerGame.
  ///
  /// In en, this message translates to:
  /// **'Approved employer aid covers part of work-study tuition. Reimbursement arrives next game month, so keep cash for the upfront payment.'**
  String get glossaryEmployerGame;

  /// No description provided for @glossaryInstalmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Instalment'**
  String get glossaryInstalmentTitle;

  /// No description provided for @glossaryInstalmentMeaning.
  ///
  /// In en, this message translates to:
  /// **'A scheduled payment that spreads repayment over time.'**
  String get glossaryInstalmentMeaning;

  /// No description provided for @glossaryInstalmentGame.
  ///
  /// In en, this message translates to:
  /// **'Loan and financed-asset payments are ongoing commitments. Check monthly payments before accepting a purchase or loan.'**
  String get glossaryInstalmentGame;

  /// No description provided for @glossaryInterestTitle.
  ///
  /// In en, this message translates to:
  /// **'Interest / profit rate'**
  String get glossaryInterestTitle;

  /// No description provided for @glossaryInterestMeaning.
  ///
  /// In en, this message translates to:
  /// **'A borrowing charge expressed as a rate. The rate and duration affect total repayment.'**
  String get glossaryInterestMeaning;

  /// No description provided for @glossaryInterestGame.
  ///
  /// In en, this message translates to:
  /// **'Personal loan offers show an annual flat interest/profit rate. Compare total repayment as well as monthly instalments.'**
  String get glossaryInterestGame;

  /// No description provided for @glossaryBufferTitle.
  ///
  /// In en, this message translates to:
  /// **'Emergency fund'**
  String get glossaryBufferTitle;

  /// No description provided for @glossaryBufferMeaning.
  ///
  /// In en, this message translates to:
  /// **'Money kept available for unexpected expenses.'**
  String get glossaryBufferMeaning;

  /// No description provided for @glossaryBufferGame.
  ///
  /// In en, this message translates to:
  /// **'Keep a buffer after essentials and repayments to help cover surprise events. Example: keeping RM200 gives you room for an unexpected RM100 expense.'**
  String get glossaryBufferGame;

  /// No description provided for @glossaryBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget Score'**
  String get glossaryBudgetTitle;

  /// No description provided for @glossaryBudgetMeaning.
  ///
  /// In en, this message translates to:
  /// **'The game’s measure of monthly budget management, from 0 to 100.'**
  String get glossaryBudgetMeaning;

  /// No description provided for @glossaryBudgetGame.
  ///
  /// In en, this message translates to:
  /// **'Cover essential targets first. Staying within income, saving and completing quests can add bonuses. This score is separate from wellbeing. Under 18, check Quests for the allowance scoring rules.'**
  String get glossaryBudgetGame;

  /// No description provided for @glossaryWellbeingTitle.
  ///
  /// In en, this message translates to:
  /// **'Household wellbeing'**
  String get glossaryWellbeingTitle;

  /// No description provided for @glossaryWellbeingMeaning.
  ///
  /// In en, this message translates to:
  /// **'Health, Stress and Joy describe how your household is doing. Higher Health and Joy and lower Stress are better.'**
  String get glossaryWellbeingMeaning;

  /// No description provided for @glossaryWellbeingGame.
  ///
  /// In en, this message translates to:
  /// **'Essentials, financial pressure and scenario choices affect these meters. Check the month-end recap to understand changes.'**
  String get glossaryWellbeingGame;

  /// No description provided for @dashCareer.
  ///
  /// In en, this message translates to:
  /// **'Career'**
  String get dashCareer;

  /// No description provided for @dashBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get dashBills;

  /// No description provided for @dashHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get dashHistory;

  /// No description provided for @dashNet.
  ///
  /// In en, this message translates to:
  /// **'Monthly net before event'**
  String get dashNet;

  /// No description provided for @dashNext.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get dashNext;

  /// No description provided for @dashLeft.
  ///
  /// In en, this message translates to:
  /// **'Still to cover'**
  String get dashLeft;

  /// No description provided for @dashClear.
  ///
  /// In en, this message translates to:
  /// **'Essentials covered'**
  String get dashClear;

  /// No description provided for @dashQuest.
  ///
  /// In en, this message translates to:
  /// **'Explore your quests'**
  String get dashQuest;

  /// No description provided for @dashDue.
  ///
  /// In en, this message translates to:
  /// **'Utilities due'**
  String get dashDue;

  /// No description provided for @dashLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get dashLevel;

  /// No description provided for @dashFinance.
  ///
  /// In en, this message translates to:
  /// **'Monthly plan'**
  String get dashFinance;

  /// No description provided for @dashNetHelp.
  ///
  /// In en, this message translates to:
  /// **'Your bank balance is cash you have now. Monthly net estimates how much you will gain or lose after income, purchases, bills and repayments, before the surprise event.'**
  String get dashNetHelp;

  /// No description provided for @dashScoreHelp.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials, stay within income and finish quests to improve your score at month-end.'**
  String get dashScoreHelp;

  /// No description provided for @levelTier.
  ///
  /// In en, this message translates to:
  /// **'Household tier'**
  String get levelTier;

  /// No description provided for @levelNext.
  ///
  /// In en, this message translates to:
  /// **'{xp} XP to level {level}'**
  String levelNext(String xp, String level);

  /// No description provided for @levelStrong.
  ///
  /// In en, this message translates to:
  /// **'Consecutive months scoring 80 or more'**
  String get levelStrong;

  /// No description provided for @levelLow.
  ///
  /// In en, this message translates to:
  /// **'Consecutive months scoring below 35'**
  String get levelLow;

  /// No description provided for @shortfallTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly shortfall'**
  String get shortfallTitle;

  /// No description provided for @shortfallMeaning.
  ///
  /// In en, this message translates to:
  /// **'The amount by which your expenses exceed your income in one month.'**
  String get shortfallMeaning;

  /// No description provided for @shortfallGame.
  ///
  /// In en, this message translates to:
  /// **'With RM 2,000 in income and RM 2,150 in expenses, your shortfall is RM 150. That is how much you need from your balance or savings.'**
  String get shortfallGame;

  /// No description provided for @deficitTitle.
  ///
  /// In en, this message translates to:
  /// **'Deficit'**
  String get deficitTitle;

  /// No description provided for @deficitMeaning.
  ///
  /// In en, this message translates to:
  /// **'A month is in deficit when you spend more than you earn. The shortfall tells you how much more you spent.'**
  String get deficitMeaning;

  /// No description provided for @deficitGame.
  ///
  /// In en, this message translates to:
  /// **'A monthly net of −RM 150 means a deficit. If you started with RM 500, you still have RM 350. A deficit does not automatically mean bankruptcy.'**
  String get deficitGame;

  /// No description provided for @dashWorkHelp.
  ///
  /// In en, this message translates to:
  /// **'Compare pay and workload before accepting shifts. Combining work with study or a second job adds Stress at month-end.'**
  String get dashWorkHelp;

  /// No description provided for @dashStudyHelp.
  ///
  /// In en, this message translates to:
  /// **'Check tuition and funding before enrolling. PTPTN funding creates a debt that remains if you withdraw.'**
  String get dashStudyHelp;

  /// No description provided for @coachSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip step'**
  String get coachSkip;

  /// No description provided for @coachShow.
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get coachShow;

  /// No description provided for @coachPlan.
  ///
  /// In en, this message translates to:
  /// **'Tap your bank balance, compare it with the projected monthly net, then close the plan. Leave room for surprises.'**
  String get coachPlan;

  /// No description provided for @coachBillTitle.
  ///
  /// In en, this message translates to:
  /// **'Settle your bills'**
  String get coachBillTitle;

  /// No description provided for @coachBill.
  ///
  /// In en, this message translates to:
  /// **'Open Bills, pay the outstanding amount, then tap Continue. The forecast already includes this bill.'**
  String get coachBill;

  /// No description provided for @coachStore.
  ///
  /// In en, this message translates to:
  /// **'Open Seri Pagi for groceries. Cover food and healthcare first to protect your Budget Score and Health.'**
  String get coachStore;

  /// No description provided for @coachTeen.
  ///
  /// In en, this message translates to:
  /// **'Open Seri Pagi. Your family covers the bills, so decide how much allowance to keep for later.'**
  String get coachTeen;

  /// No description provided for @coachCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare the prices of two items. Tap one you can afford and add it to your basket.'**
  String get coachCompare;

  /// No description provided for @coachBasket.
  ///
  /// In en, this message translates to:
  /// **'Review your basket. Check the projected net and any missing essentials, then adjust quantities or check out.'**
  String get coachBasket;

  /// No description provided for @coachPurchases.
  ///
  /// In en, this message translates to:
  /// **'Open this month’s purchases. Check what you spent and try a refund if you want. Return here when done.'**
  String get coachPurchases;

  /// No description provided for @coachWellbeing.
  ///
  /// In en, this message translates to:
  /// **'Tap the meters. Open “What affects these scores?” to see how Health, Stress and Joy affect each other. Close the panel to continue.'**
  String get coachWellbeing;

  /// No description provided for @coachQuest.
  ///
  /// In en, this message translates to:
  /// **'Tap the highlighted shopping quest and solve it for XP. You can try another answer if you miss it.'**
  String get coachQuest;

  /// No description provided for @coachAsset.
  ///
  /// In en, this message translates to:
  /// **'Open the highlighted asset. Check its monthly cost before you decide what else you can afford. Close the details to continue.'**
  String get coachAsset;

  /// No description provided for @coachEnd.
  ///
  /// In en, this message translates to:
  /// **'You can still shop or adjust spending. End the month, compare the event choices and try again to see how your scores change.'**
  String get coachEnd;

  /// No description provided for @coachPaid.
  ///
  /// In en, this message translates to:
  /// **'Bill settled'**
  String get coachPaid;

  /// No description provided for @coachSpent.
  ///
  /// In en, this message translates to:
  /// **'Purchases so far'**
  String get coachSpent;

  /// No description provided for @coachEarned.
  ///
  /// In en, this message translates to:
  /// **'Quest complete'**
  String get coachEarned;

  /// No description provided for @coachNeeds.
  ///
  /// In en, this message translates to:
  /// **'Still needed'**
  String get coachNeeds;

  /// No description provided for @coachHint.
  ///
  /// In en, this message translates to:
  /// **'Practice only. Your saved household stays unchanged.'**
  String get coachHint;

  /// No description provided for @dashBillZero.
  ///
  /// In en, this message translates to:
  /// **'No utility bill'**
  String get dashBillZero;

  /// No description provided for @guideJob.
  ///
  /// In en, this message translates to:
  /// **'Open your career profile to check promotion progress. To switch roles, choose a job and answer the interview questions.'**
  String get guideJob;

  /// No description provided for @guideShifts.
  ///
  /// In en, this message translates to:
  /// **'Review part-time offers and their monthly pay. Leave the shifts if the extra Stress outweighs the income.'**
  String get guideShifts;

  /// No description provided for @guideStudy.
  ///
  /// In en, this message translates to:
  /// **'Choose a qualification and institution. A master’s degree requires a completed degree.'**
  String get guideStudy;

  /// No description provided for @guideStudyCost.
  ///
  /// In en, this message translates to:
  /// **'Compare monthly fees with your forecast. Check how much each approved funding source covers before confirming.'**
  String get guideStudyCost;

  /// No description provided for @guideQuote.
  ///
  /// In en, this message translates to:
  /// **'Open an eligible offer and enter an amount. Change the term to compare monthly repayments and total interest.'**
  String get guideQuote;

  /// No description provided for @guideLoan.
  ///
  /// In en, this message translates to:
  /// **'Check the first payment month and your remaining budget. You can close the quote without borrowing.'**
  String get guideLoan;

  /// No description provided for @guideAsset.
  ///
  /// In en, this message translates to:
  /// **'Check whether you rent, own outright or still owe instalments. Monthly payments reduce the money left for other needs.'**
  String get guideAsset;

  /// No description provided for @guideSale.
  ///
  /// In en, this message translates to:
  /// **'Before selling or ending a tenancy, check your housing and transport options. A different home can change your utility bill.'**
  String get guideSale;

  /// No description provided for @monthlyGoals.
  ///
  /// In en, this message translates to:
  /// **'Monthly Quests'**
  String get monthlyGoals;

  /// No description provided for @badgeCollection.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get badgeCollection;

  /// No description provided for @badgeHelp.
  ///
  /// In en, this message translates to:
  /// **'Earn each badge once per household. Savings count monthly surpluses after essentials and subtract deficits. Starting cash and loan proceeds are excluded.'**
  String get badgeHelp;

  /// No description provided for @badgeEarned.
  ///
  /// In en, this message translates to:
  /// **'Unlocked in month'**
  String get badgeEarned;

  /// No description provided for @badgeProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get badgeProgress;

  /// No description provided for @badgeLater.
  ///
  /// In en, this message translates to:
  /// **'Available from age 18'**
  String get badgeLater;

  /// No description provided for @badgeNew.
  ///
  /// In en, this message translates to:
  /// **'New achievements'**
  String get badgeNew;

  /// No description provided for @questTiming.
  ///
  /// In en, this message translates to:
  /// **'The rice or lunch price comparison pays immediately. Other quest XP is awarded at month-end.'**
  String get questTiming;

  /// No description provided for @questLoanA.
  ///
  /// In en, this message translates to:
  /// **'RM50 × 24'**
  String get questLoanA;

  /// No description provided for @questLoanB.
  ///
  /// In en, this message translates to:
  /// **'RM75 × 15'**
  String get questLoanB;

  /// No description provided for @questPractice.
  ///
  /// In en, this message translates to:
  /// **'Try this challenge'**
  String get questPractice;

  /// No description provided for @questPracticeInfo.
  ///
  /// In en, this message translates to:
  /// **'Practice only. No money will be spent.'**
  String get questPracticeInfo;

  /// No description provided for @questSwapQ.
  ///
  /// In en, this message translates to:
  /// **'Your basket has 5 kg of rice for RM28. Which swap keeps at least 5 kg and costs less?'**
  String get questSwapQ;

  /// No description provided for @questSwapWhy.
  ///
  /// In en, this message translates to:
  /// **'The 5 kg pack saves RM5 and keeps the same quantity.'**
  String get questSwapWhy;

  /// No description provided for @questStudyQ.
  ///
  /// In en, this message translates to:
  /// **'Tuition costs RM500. Which plan leaves less for you to cover this month?'**
  String get questStudyQ;

  /// No description provided for @questStudyA.
  ///
  /// In en, this message translates to:
  /// **'RM200 grant + RM150 family support'**
  String get questStudyA;

  /// No description provided for @questStudyB.
  ///
  /// In en, this message translates to:
  /// **'RM300 scholarship'**
  String get questStudyB;

  /// No description provided for @questStudyWhy.
  ///
  /// In en, this message translates to:
  /// **'The combined support leaves RM150 to pay. The scholarship alone leaves RM200.'**
  String get questStudyWhy;

  /// No description provided for @questLoanQ.
  ///
  /// In en, this message translates to:
  /// **'Two offers provide the same amount. Which costs less in total?'**
  String get questLoanQ;

  /// No description provided for @questLoanWhy.
  ///
  /// In en, this message translates to:
  /// **'RM50 × 24 is RM1,200. RM75 × 15 is RM1,125, saving RM75.'**
  String get questLoanWhy;

  /// No description provided for @questCostNote.
  ///
  /// In en, this message translates to:
  /// **'Monthly savings before the event'**
  String get questCostNote;

  /// No description provided for @questDue.
  ///
  /// In en, this message translates to:
  /// **'Reward at month-end'**
  String get questDue;

  /// No description provided for @questAgeHint.
  ///
  /// In en, this message translates to:
  /// **'Keep shopping within this limit'**
  String get questAgeHint;

  /// No description provided for @questPaid.
  ///
  /// In en, this message translates to:
  /// **'XP awarded'**
  String get questPaid;

  /// No description provided for @questBenefit.
  ///
  /// In en, this message translates to:
  /// **'Review your choice and try again.'**
  String get questBenefit;

  /// No description provided for @missionSave10.
  ///
  /// In en, this message translates to:
  /// **'Steady saver'**
  String get missionSave10;

  /// No description provided for @missionSave10Help.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials and save at least 10% of income after the event.'**
  String get missionSave10Help;

  /// No description provided for @missionPayBills.
  ///
  /// In en, this message translates to:
  /// **'Bills in order'**
  String get missionPayBills;

  /// No description provided for @missionPayBillsHelp.
  ///
  /// In en, this message translates to:
  /// **'Settle the full utility bill for your current home.'**
  String get missionPayBillsHelp;

  /// No description provided for @missionInterview.
  ///
  /// In en, this message translates to:
  /// **'Back in the running'**
  String get missionInterview;

  /// No description provided for @missionInterviewHelp.
  ///
  /// In en, this message translates to:
  /// **'Finish a job interview from Home. Both outcomes count.'**
  String get missionInterviewHelp;

  /// No description provided for @missionCalmMonth.
  ///
  /// In en, this message translates to:
  /// **'Room to breathe'**
  String get missionCalmMonth;

  /// No description provided for @missionCalmMonthHelp.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials, stay within income and finish with less Stress.'**
  String get missionCalmMonthHelp;

  /// No description provided for @missionEmergency.
  ///
  /// In en, this message translates to:
  /// **'Ready for surprises'**
  String get missionEmergency;

  /// No description provided for @missionEmergencyHelp.
  ///
  /// In en, this message translates to:
  /// **'Cover essentials and keep the monthly net at zero or above after the life event.'**
  String get missionEmergencyHelp;

  /// No description provided for @missionBasketSwap.
  ///
  /// In en, this message translates to:
  /// **'The cheaper basket'**
  String get missionBasketSwap;

  /// No description provided for @missionBasketSwapHelp.
  ///
  /// In en, this message translates to:
  /// **'Swap an item in a practice basket to cut the total without losing quantity.'**
  String get missionBasketSwapHelp;

  /// No description provided for @missionFunding.
  ///
  /// In en, this message translates to:
  /// **'Fund your studies'**
  String get missionFunding;

  /// No description provided for @missionFundingHelp.
  ///
  /// In en, this message translates to:
  /// **'Compare two study funding plans and find the smaller shortfall.'**
  String get missionFundingHelp;

  /// No description provided for @missionRepayments.
  ///
  /// In en, this message translates to:
  /// **'Look beyond instalments'**
  String get missionRepayments;

  /// No description provided for @missionRepaymentsHelp.
  ///
  /// In en, this message translates to:
  /// **'Compare total repayments for two offers without taking out a loan.'**
  String get missionRepaymentsHelp;

  /// No description provided for @missionSchoolLunchHelp.
  ///
  /// In en, this message translates to:
  /// **'Get Packed Lunch Ingredients or a School Snack Pack and keep it through month-end.'**
  String get missionSchoolLunchHelp;

  /// No description provided for @missionSchoolReadyHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose one school item to keep this month. Stationery, shoes or a backpack count.'**
  String get missionSchoolReadyHelp;

  /// No description provided for @missionDayOutHelp.
  ///
  /// In en, this message translates to:
  /// **'Open two different entertainment items to compare outing costs.'**
  String get missionDayOutHelp;

  /// No description provided for @missionFaresHelp.
  ///
  /// In en, this message translates to:
  /// **'Check two different fares from the bus, train and ride-hailing options.'**
  String get missionFaresHelp;

  /// No description provided for @missionCarePrices.
  ///
  /// In en, this message translates to:
  /// **'Price a care kit'**
  String get missionCarePrices;

  /// No description provided for @missionCarePricesHelp.
  ///
  /// In en, this message translates to:
  /// **'Open two healthcare items to compare costs.'**
  String get missionCarePricesHelp;

  /// No description provided for @missionSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Check recurring costs'**
  String get missionSubscriptions;

  /// No description provided for @missionSubscriptionsHelp.
  ///
  /// In en, this message translates to:
  /// **'Inspect two different subscription prices in the Shop.'**
  String get missionSubscriptionsHelp;

  /// No description provided for @missionTechPrices.
  ///
  /// In en, this message translates to:
  /// **'Tech on a budget'**
  String get missionTechPrices;

  /// No description provided for @missionTechPricesHelp.
  ///
  /// In en, this message translates to:
  /// **'Check the prices of three different tech items.'**
  String get missionTechPricesHelp;

  /// No description provided for @missionMealCost.
  ///
  /// In en, this message translates to:
  /// **'Eat in or order out'**
  String get missionMealCost;

  /// No description provided for @missionMealCostHelp.
  ///
  /// In en, this message translates to:
  /// **'Open one food item and one delivery item to compare costs.'**
  String get missionMealCostHelp;

  /// No description provided for @missionReviewPlan.
  ///
  /// In en, this message translates to:
  /// **'Know your numbers'**
  String get missionReviewPlan;

  /// No description provided for @missionReviewPlanHelp.
  ///
  /// In en, this message translates to:
  /// **'Tap your bank balance on Home and review the monthly plan.'**
  String get missionReviewPlanHelp;

  /// No description provided for @missionStudyCheck.
  ///
  /// In en, this message translates to:
  /// **'Check your education costs'**
  String get missionStudyCheck;

  /// No description provided for @missionStudyCheckHelp.
  ///
  /// In en, this message translates to:
  /// **'Open Education on Home to review your tuition and funding.'**
  String get missionStudyCheckHelp;

  /// No description provided for @medalFirstThousand.
  ///
  /// In en, this message translates to:
  /// **'First Thousand'**
  String get medalFirstThousand;

  /// No description provided for @medalFirstThousandHelp.
  ///
  /// In en, this message translates to:
  /// **'Build RM1,000 in savings from completed months.'**
  String get medalFirstThousandHelp;

  /// No description provided for @medalTenThousand.
  ///
  /// In en, this message translates to:
  /// **'Five figures'**
  String get medalTenThousand;

  /// No description provided for @medalTenThousandHelp.
  ///
  /// In en, this message translates to:
  /// **'Build RM10,000 in savings from completed months.'**
  String get medalTenThousandHelp;

  /// No description provided for @medalDebtFree.
  ///
  /// In en, this message translates to:
  /// **'Debt Free'**
  String get medalDebtFree;

  /// No description provided for @medalDebtFreeHelp.
  ///
  /// In en, this message translates to:
  /// **'Pay off your last outstanding loan, instalment or PTPTN balance.'**
  String get medalDebtFreeHelp;

  /// No description provided for @medalGraduate.
  ///
  /// In en, this message translates to:
  /// **'Graduate'**
  String get medalGraduate;

  /// No description provided for @medalGraduateHelp.
  ///
  /// In en, this message translates to:
  /// **'Complete a tertiary programme during play.'**
  String get medalGraduateHelp;

  /// No description provided for @medalPromotion.
  ///
  /// In en, this message translates to:
  /// **'Climbing the Ladder'**
  String get medalPromotion;

  /// No description provided for @medalPromotionHelp.
  ///
  /// In en, this message translates to:
  /// **'Accept a career promotion.'**
  String get medalPromotionHelp;

  /// No description provided for @medalBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced Life'**
  String get medalBalanced;

  /// No description provided for @medalBalancedHelp.
  ///
  /// In en, this message translates to:
  /// **'Finish three months in a row with Health and Joy at 60 or more and Stress at 40 or less.'**
  String get medalBalancedHelp;

  /// No description provided for @medalRecovery.
  ///
  /// In en, this message translates to:
  /// **'Financial Survivor'**
  String get medalRecovery;

  /// No description provided for @medalRecoveryHelp.
  ///
  /// In en, this message translates to:
  /// **'Get hired while searching for work after job loss.'**
  String get medalRecoveryHelp;

  /// No description provided for @medalReserve.
  ///
  /// In en, this message translates to:
  /// **'Emergency Ready'**
  String get medalReserve;

  /// No description provided for @medalReserveHelp.
  ///
  /// In en, this message translates to:
  /// **'Build savings worth three months of your current household essentials.'**
  String get medalReserveHelp;

  /// No description provided for @missionDebt.
  ///
  /// In en, this message translates to:
  /// **'Check your repayments'**
  String get missionDebt;

  /// No description provided for @missionDebtHelp.
  ///
  /// In en, this message translates to:
  /// **'Open Personal loans at Bank Seri Makmur in the Shop to review your debt payments.'**
  String get missionDebtHelp;

  /// No description provided for @townWorkshop.
  ///
  /// In en, this message translates to:
  /// **'Repair workshop'**
  String get townWorkshop;

  /// No description provided for @townThrift.
  ///
  /// In en, this message translates to:
  /// **'Thrift store'**
  String get townThrift;

  /// No description provided for @townFun.
  ///
  /// In en, this message translates to:
  /// **'Entertainment centre'**
  String get townFun;

  /// No description provided for @townDirectory.
  ///
  /// In en, this message translates to:
  /// **'All shops'**
  String get townDirectory;

  /// No description provided for @townBenefits.
  ///
  /// In en, this message translates to:
  /// **'Shopping effects at month-end'**
  String get townBenefits;

  /// No description provided for @townLimit.
  ///
  /// In en, this message translates to:
  /// **'Each different item counts once per month. Shopping can change each meter by up to 4 points.'**
  String get townLimit;

  /// No description provided for @townPrior.
  ///
  /// In en, this message translates to:
  /// **'Previous event'**
  String get townPrior;

  /// No description provided for @townNext.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get townNext;

  /// No description provided for @townLater.
  ///
  /// In en, this message translates to:
  /// **'Due this month'**
  String get townLater;

  /// No description provided for @townSolved.
  ///
  /// In en, this message translates to:
  /// **'You sorted out the laptop in the Shop. No callout fee.'**
  String get townSolved;

  /// No description provided for @townFixed.
  ///
  /// In en, this message translates to:
  /// **'Back to work with your repaired laptop.'**
  String get townFixed;

  /// No description provided for @townBattery.
  ///
  /// In en, this message translates to:
  /// **'Your used laptop needs a battery service.'**
  String get townBattery;

  /// No description provided for @townWarranty.
  ///
  /// In en, this message translates to:
  /// **'Your new laptop comes with setup support.'**
  String get townWarranty;

  /// No description provided for @townDelay.
  ///
  /// In en, this message translates to:
  /// **'Laptop callout due. Repair or buy used in the Shop to avoid the fee and disruption.'**
  String get townDelay;

  /// No description provided for @townFridge.
  ///
  /// In en, this message translates to:
  /// **'A working fridge makes meal planning easier.'**
  String get townFridge;

  /// No description provided for @townTrip.
  ///
  /// In en, this message translates to:
  /// **'Collecting the stored groceries takes an extra trip.'**
  String get townTrip;

  /// No description provided for @townLaptop.
  ///
  /// In en, this message translates to:
  /// **'Laptop breakdown'**
  String get townLaptop;

  /// No description provided for @townStudy.
  ///
  /// In en, this message translates to:
  /// **'Your laptop has stopped charging before an assignment. How will you keep studying?'**
  String get townStudy;

  /// No description provided for @townWork.
  ///
  /// In en, this message translates to:
  /// **'Your laptop stops charging during a busy week. What will you do?'**
  String get townWork;

  /// No description provided for @townPort.
  ///
  /// In en, this message translates to:
  /// **'Repair the charging port'**
  String get townPort;

  /// No description provided for @townService.
  ///
  /// In en, this message translates to:
  /// **'The workshop fixed your laptop in two days.'**
  String get townService;

  /// No description provided for @townBuyUsed.
  ///
  /// In en, this message translates to:
  /// **'Buy a used laptop'**
  String get townBuyUsed;

  /// No description provided for @townUsed.
  ///
  /// In en, this message translates to:
  /// **'You got back to work today with a second-hand laptop.'**
  String get townUsed;

  /// No description provided for @townBuyNew.
  ///
  /// In en, this message translates to:
  /// **'Buy new with a warranty'**
  String get townBuyNew;

  /// No description provided for @townBought.
  ///
  /// In en, this message translates to:
  /// **'You chose a new laptop with support included.'**
  String get townBought;

  /// No description provided for @townBorrow.
  ///
  /// In en, this message translates to:
  /// **'Borrow a laptop and postpone the repair'**
  String get townBorrow;

  /// No description provided for @townBorrowed.
  ///
  /// In en, this message translates to:
  /// **'You borrowed a laptop for this month. Visit the workshop or thrift store next month to avoid a callout.'**
  String get townBorrowed;

  /// No description provided for @townCredit.
  ///
  /// In en, this message translates to:
  /// **'Grocery coverage'**
  String get townCredit;

  /// No description provided for @townAlternative.
  ///
  /// In en, this message translates to:
  /// **'Compare laptop options'**
  String get townAlternative;

  /// No description provided for @townKept.
  ///
  /// In en, this message translates to:
  /// **'Already included this month'**
  String get townKept;

  /// No description provided for @townSingle.
  ///
  /// In en, this message translates to:
  /// **'1 unit'**
  String get townSingle;

  /// No description provided for @townAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to basket'**
  String get townAdd;

  /// No description provided for @townVisit.
  ///
  /// In en, this message translates to:
  /// **'1 session'**
  String get townVisit;

  /// No description provided for @townTime.
  ///
  /// In en, this message translates to:
  /// **'1 hour'**
  String get townTime;

  /// No description provided for @townInstantNoodles.
  ///
  /// In en, this message translates to:
  /// **'Instant noodles'**
  String get townInstantNoodles;

  /// No description provided for @townInstantNoodlesInfo.
  ///
  /// In en, this message translates to:
  /// **'Five quick portions for a tight week.'**
  String get townInstantNoodlesInfo;

  /// No description provided for @townPremiumRice.
  ///
  /// In en, this message translates to:
  /// **'Premium fragrant rice'**
  String get townPremiumRice;

  /// No description provided for @townPremiumRiceInfo.
  ///
  /// In en, this message translates to:
  /// **'Aromatic grains. Covers the same grocery needs as the other 5 kg bags.'**
  String get townPremiumRiceInfo;

  /// No description provided for @townFrozenMeal.
  ///
  /// In en, this message translates to:
  /// **'Frozen chicken rice'**
  String get townFrozenMeal;

  /// No description provided for @townFrozenMealInfo.
  ///
  /// In en, this message translates to:
  /// **'A ready meal for a busy evening.'**
  String get townFrozenMealInfo;

  /// No description provided for @townFreshFruit.
  ///
  /// In en, this message translates to:
  /// **'Local fruit basket'**
  String get townFreshFruit;

  /// No description provided for @townFreshFruitInfo.
  ///
  /// In en, this message translates to:
  /// **'Bananas, mangoes and apples to share.'**
  String get townFreshFruitInfo;

  /// No description provided for @townTofu.
  ///
  /// In en, this message translates to:
  /// **'Fresh tofu'**
  String get townTofu;

  /// No description provided for @townTofuInfo.
  ///
  /// In en, this message translates to:
  /// **'An affordable centrepiece for a home-cooked meal.'**
  String get townTofuInfo;

  /// No description provided for @townRolledOats.
  ///
  /// In en, this message translates to:
  /// **'Rolled oats'**
  String get townRolledOats;

  /// No description provided for @townRolledOatsInfo.
  ///
  /// In en, this message translates to:
  /// **'Prepare several breakfasts at home.'**
  String get townRolledOatsInfo;

  /// No description provided for @townLaptopRepair.
  ///
  /// In en, this message translates to:
  /// **'Laptop repair'**
  String get townLaptopRepair;

  /// No description provided for @townLaptopRepairInfo.
  ///
  /// In en, this message translates to:
  /// **'Fix the faulty charging port and keep your laptop.'**
  String get townLaptopRepairInfo;

  /// No description provided for @townShoeRepair.
  ///
  /// In en, this message translates to:
  /// **'Shoe repair'**
  String get townShoeRepair;

  /// No description provided for @townShoeRepairInfo.
  ///
  /// In en, this message translates to:
  /// **'Mend a worn pair instead of buying new shoes.'**
  String get townShoeRepairInfo;

  /// No description provided for @townUsedLaptop.
  ///
  /// In en, this message translates to:
  /// **'Used laptop'**
  String get townUsedLaptop;

  /// No description provided for @townUsedLaptopInfo.
  ///
  /// In en, this message translates to:
  /// **'A tested second-hand laptop for study or work.'**
  String get townUsedLaptopInfo;

  /// No description provided for @townUsedBackpack.
  ///
  /// In en, this message translates to:
  /// **'Used backpack'**
  String get townUsedBackpack;

  /// No description provided for @townUsedBackpackInfo.
  ///
  /// In en, this message translates to:
  /// **'A sturdy patched bag. Counts towards school supplies.'**
  String get townUsedBackpackInfo;

  /// No description provided for @townKaraoke.
  ///
  /// In en, this message translates to:
  /// **'Karaoke session'**
  String get townKaraoke;

  /// No description provided for @townKaraokeInfo.
  ///
  /// In en, this message translates to:
  /// **'A one-hour singalong with friends.'**
  String get townKaraokeInfo;

  /// No description provided for @townRollerSkating.
  ///
  /// In en, this message translates to:
  /// **'Roller skating'**
  String get townRollerSkating;

  /// No description provided for @townRollerSkatingInfo.
  ///
  /// In en, this message translates to:
  /// **'An active hour at the rink, including skate hire.'**
  String get townRollerSkatingInfo;

  /// No description provided for @townStudyDelay.
  ///
  /// In en, this message translates to:
  /// **'Limited computer access disrupts study. Repair or buy used in the Shop to avoid the callout and catch-up work.'**
  String get townStudyDelay;

  /// No description provided for @townAvoid.
  ///
  /// In en, this message translates to:
  /// **'Keep this purchase through month-end to avoid the laptop callout and disruption.'**
  String get townAvoid;

  /// No description provided for @townCalled.
  ///
  /// In en, this message translates to:
  /// **'The callout fee was charged because the laptop still needed a repair.'**
  String get townCalled;

  /// No description provided for @shelfCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get shelfCompare;

  /// No description provided for @shelfVersus.
  ///
  /// In en, this message translates to:
  /// **'Compare options'**
  String get shelfVersus;

  /// No description provided for @shelfOther.
  ///
  /// In en, this message translates to:
  /// **'Compare with'**
  String get shelfOther;

  /// No description provided for @shelfLowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest price'**
  String get shelfLowest;

  /// No description provided for @shelfLess.
  ///
  /// In en, this message translates to:
  /// **'{item} costs {amount} less.'**
  String shelfLess(String item, String amount);

  /// No description provided for @shelfSame.
  ///
  /// In en, this message translates to:
  /// **'Both options cost the same.'**
  String get shelfSame;

  /// No description provided for @shelfNet.
  ///
  /// In en, this message translates to:
  /// **'Monthly net with one more'**
  String get shelfNet;

  /// No description provided for @shelfSwap.
  ///
  /// In en, this message translates to:
  /// **'Switch to {item} and save {amount}'**
  String shelfSwap(String item, String amount);

  /// No description provided for @shelfRice.
  ///
  /// In en, this message translates to:
  /// **'All three 5 kg packs cover the same grocery needs.'**
  String get shelfRice;

  /// No description provided for @shelfAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {item} to your basket'**
  String shelfAdded(String item);

  /// No description provided for @shelfDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get shelfDetails;

  /// No description provided for @shelfHousing.
  ///
  /// In en, this message translates to:
  /// **'Monthly rent'**
  String get shelfHousing;

  /// No description provided for @shelfUpfront.
  ///
  /// In en, this message translates to:
  /// **'Full price'**
  String get shelfUpfront;

  /// No description provided for @shelfWellbeing.
  ///
  /// In en, this message translates to:
  /// **'Extra points at month-end'**
  String get shelfWellbeing;

  /// No description provided for @shelfNoChange.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get shelfNoChange;

  /// No description provided for @homeLight.
  ///
  /// In en, this message translates to:
  /// **'Scene lighting'**
  String get homeLight;

  /// No description provided for @homeClock.
  ///
  /// In en, this message translates to:
  /// **'Follow device time'**
  String get homeClock;

  /// No description provided for @homeDay.
  ///
  /// In en, this message translates to:
  /// **'Daytime'**
  String get homeDay;

  /// No description provided for @homeDusk.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get homeDusk;

  /// No description provided for @homeNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get homeNight;

  /// No description provided for @homeUnsettled.
  ///
  /// In en, this message translates to:
  /// **'No stable housing'**
  String get homeUnsettled;

  /// No description provided for @homeFamily.
  ///
  /// In en, this message translates to:
  /// **'Family home'**
  String get homeFamily;

  /// No description provided for @moodSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get moodSteady;

  /// No description provided for @moodCheerful.
  ///
  /// In en, this message translates to:
  /// **'Cheerful'**
  String get moodCheerful;

  /// No description provided for @moodWorried.
  ///
  /// In en, this message translates to:
  /// **'Worried'**
  String get moodWorried;

  /// No description provided for @moodTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get moodTired;

  /// No description provided for @moodLow.
  ///
  /// In en, this message translates to:
  /// **'Feeling down'**
  String get moodLow;

  /// No description provided for @moodDisappointed.
  ///
  /// In en, this message translates to:
  /// **'Disappointed'**
  String get moodDisappointed;

  /// No description provided for @moodExcited.
  ///
  /// In en, this message translates to:
  /// **'Excited'**
  String get moodExcited;

  /// No description provided for @moodProud.
  ///
  /// In en, this message translates to:
  /// **'Proud'**
  String get moodProud;

  /// No description provided for @moodCelebrating.
  ///
  /// In en, this message translates to:
  /// **'Celebrating'**
  String get moodCelebrating;

  /// No description provided for @moodSteadyTip.
  ///
  /// In en, this message translates to:
  /// **'Keep an eye on how your choices affect all three scores.'**
  String get moodSteadyTip;

  /// No description provided for @moodCheerfulTip.
  ///
  /// In en, this message translates to:
  /// **'High Joy or a good balance across all three scores is lifting your spirits.'**
  String get moodCheerfulTip;

  /// No description provided for @moodWorriedTip.
  ///
  /// In en, this message translates to:
  /// **'Stress is high. Check your workload and essential expenses.'**
  String get moodWorriedTip;

  /// No description provided for @moodTiredTip.
  ///
  /// In en, this message translates to:
  /// **'Health is low. Check whether you can cover groceries and healthcare.'**
  String get moodTiredTip;

  /// No description provided for @moodLowTip.
  ///
  /// In en, this message translates to:
  /// **'Joy is low. Look for an affordable activity that brings you Joy.'**
  String get moodLowTip;

  /// No description provided for @moodGraduation.
  ///
  /// In en, this message translates to:
  /// **'You graduated!'**
  String get moodGraduation;

  /// No description provided for @moodPromotion.
  ///
  /// In en, this message translates to:
  /// **'You accepted a promotion!'**
  String get moodPromotion;

  /// No description provided for @reviewWork.
  ///
  /// In en, this message translates to:
  /// **'Work & education'**
  String get reviewWork;

  /// No description provided for @reviewMoney.
  ///
  /// In en, this message translates to:
  /// **'First month budget'**
  String get reviewMoney;

  /// No description provided for @reviewStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting savings'**
  String get reviewStarting;

  /// No description provided for @reviewIncome.
  ///
  /// In en, this message translates to:
  /// **'Monthly income'**
  String get reviewIncome;

  /// No description provided for @reviewAvailable.
  ///
  /// In en, this message translates to:
  /// **'Left after essentials'**
  String get reviewAvailable;

  /// No description provided for @reviewShort.
  ///
  /// In en, this message translates to:
  /// **'Monthly shortfall'**
  String get reviewShort;

  /// No description provided for @reviewBefore.
  ///
  /// In en, this message translates to:
  /// **'Estimate before extra spending and life events.'**
  String get reviewBefore;

  /// No description provided for @reviewBase.
  ///
  /// In en, this message translates to:
  /// **'Estimated at base prices. Actual costs may change.'**
  String get reviewBase;

  /// No description provided for @reviewAllowance.
  ///
  /// In en, this message translates to:
  /// **'Student allowance'**
  String get reviewAllowance;

  /// No description provided for @reviewSalary.
  ///
  /// In en, this message translates to:
  /// **'Base salary'**
  String get reviewSalary;

  /// No description provided for @reviewFees.
  ///
  /// In en, this message translates to:
  /// **'Tuition due'**
  String get reviewFees;

  /// No description provided for @reviewWorkload.
  ///
  /// In en, this message translates to:
  /// **'Workload per month'**
  String get reviewWorkload;

  /// No description provided for @reviewIncluded.
  ///
  /// In en, this message translates to:
  /// **'Shift pay is included in monthly income.'**
  String get reviewIncluded;

  /// No description provided for @reviewStudy.
  ///
  /// In en, this message translates to:
  /// **'Currently studying'**
  String get reviewStudy;

  /// No description provided for @reviewStudyProgress.
  ///
  /// In en, this message translates to:
  /// **'Months completed'**
  String get reviewStudyProgress;

  /// No description provided for @reviewSupport.
  ///
  /// In en, this message translates to:
  /// **'Scholarship'**
  String get reviewSupport;

  /// No description provided for @reviewPTPTN.
  ///
  /// In en, this message translates to:
  /// **'PTPTN balance'**
  String get reviewPTPTN;

  /// No description provided for @reviewNext.
  ///
  /// In en, this message translates to:
  /// **'Choose work or further study when you start. Your income depends on that choice.'**
  String get reviewNext;

  /// No description provided for @reviewSchool.
  ///
  /// In en, this message translates to:
  /// **'Your family covers school fees, groceries and healthcare. Plan how to spend and save your allowance.'**
  String get reviewSchool;

  /// No description provided for @reviewRange.
  ///
  /// In en, this message translates to:
  /// **'Possible monthly salary'**
  String get reviewRange;

  /// No description provided for @reviewOffer.
  ///
  /// In en, this message translates to:
  /// **'Your exact salary and savings will be set when you start.'**
  String get reviewOffer;

  /// No description provided for @reviewAgeStart.
  ///
  /// In en, this message translates to:
  /// **'Your starting point'**
  String get reviewAgeStart;

  /// No description provided for @reviewHousing.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get reviewHousing;

  /// No description provided for @reviewVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get reviewVehicle;

  /// No description provided for @reviewYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get reviewYear;

  /// No description provided for @reviewEdit.
  ///
  /// In en, this message translates to:
  /// **'Change avatar'**
  String get reviewEdit;

  /// No description provided for @reviewNew.
  ///
  /// In en, this message translates to:
  /// **'Choose how to start'**
  String get reviewNew;

  /// No description provided for @reviewBegin.
  ///
  /// In en, this message translates to:
  /// **'Starting household…'**
  String get reviewBegin;

  /// No description provided for @balanceMissing.
  ///
  /// In en, this message translates to:
  /// **'Cover every essential to reach 80. Missing a target adds at least 1 Stress before recovery.'**
  String get balanceMissing;

  /// No description provided for @balanceShort.
  ///
  /// In en, this message translates to:
  /// **'A regular shortfall raises Stress. Check next month’s fixed costs before buying extras.'**
  String get balanceShort;

  /// No description provided for @balanceWarning.
  ///
  /// In en, this message translates to:
  /// **'New promotion offers are paused during a job warning.'**
  String get balanceWarning;

  /// No description provided for @reviewNoCredential.
  ///
  /// In en, this message translates to:
  /// **'None recorded'**
  String get reviewNoCredential;

  /// No description provided for @reviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t start this household. Your choices are still here. Try again.'**
  String get reviewFailed;

  /// No description provided for @avatarPick.
  ///
  /// In en, this message translates to:
  /// **'Choose your avatar'**
  String get avatarPick;

  /// No description provided for @avatarRandom.
  ///
  /// In en, this message translates to:
  /// **'Randomise avatar'**
  String get avatarRandom;

  /// No description provided for @avatarEdit.
  ///
  /// In en, this message translates to:
  /// **'Change avatar'**
  String get avatarEdit;

  /// No description provided for @avatarSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get avatarSave;

  /// No description provided for @avatarMalayM.
  ///
  /// In en, this message translates to:
  /// **'Malay male'**
  String get avatarMalayM;

  /// No description provided for @avatarMalayF.
  ///
  /// In en, this message translates to:
  /// **'Malay female'**
  String get avatarMalayF;

  /// No description provided for @avatarChineseM.
  ///
  /// In en, this message translates to:
  /// **'Chinese male'**
  String get avatarChineseM;

  /// No description provided for @avatarChineseF.
  ///
  /// In en, this message translates to:
  /// **'Chinese female'**
  String get avatarChineseF;

  /// No description provided for @avatarIndianM.
  ///
  /// In en, this message translates to:
  /// **'Indian male'**
  String get avatarIndianM;

  /// No description provided for @avatarIndianF.
  ///
  /// In en, this message translates to:
  /// **'Indian female'**
  String get avatarIndianF;

  /// No description provided for @avatarIndigenousM.
  ///
  /// In en, this message translates to:
  /// **'Indigenous East Malaysian male'**
  String get avatarIndigenousM;

  /// No description provided for @avatarIndigenousF.
  ///
  /// In en, this message translates to:
  /// **'Indigenous East Malaysian female'**
  String get avatarIndigenousF;

  /// No description provided for @dineInclusive.
  ///
  /// In en, this message translates to:
  /// **'Charges included'**
  String get dineInclusive;

  /// No description provided for @dineFast.
  ///
  /// In en, this message translates to:
  /// **'Fast food'**
  String get dineFast;

  /// No description provided for @dineCasual.
  ///
  /// In en, this message translates to:
  /// **'Casual dining'**
  String get dineCasual;

  /// No description provided for @dineMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu subtotal'**
  String get dineMenu;

  /// No description provided for @dineService.
  ///
  /// In en, this message translates to:
  /// **'Service charge (10%)'**
  String get dineService;

  /// No description provided for @dineTax.
  ///
  /// In en, this message translates to:
  /// **'Service tax (6%)'**
  String get dineTax;

  /// No description provided for @dineNone.
  ///
  /// In en, this message translates to:
  /// **'No service charge or SST'**
  String get dineNone;

  /// No description provided for @dineFinal.
  ///
  /// In en, this message translates to:
  /// **'Total payable'**
  String get dineFinal;

  /// No description provided for @dineCheck.
  ///
  /// In en, this message translates to:
  /// **'View receipt'**
  String get dineCheck;

  /// No description provided for @dineRates.
  ///
  /// In en, this message translates to:
  /// **'Both charges use the menu price. Service tax excludes the service charge.'**
  String get dineRates;

  /// No description provided for @dineOnce.
  ///
  /// In en, this message translates to:
  /// **'Each restaurant affects wellbeing once per month, even with repeat orders.'**
  String get dineOnce;

  /// No description provided for @netPay.
  ///
  /// In en, this message translates to:
  /// **'Take-home pay'**
  String get netPay;

  /// No description provided for @paySlip.
  ///
  /// In en, this message translates to:
  /// **'Monthly payslip'**
  String get paySlip;

  /// No description provided for @payIncome.
  ///
  /// In en, this message translates to:
  /// **'Available income'**
  String get payIncome;

  /// No description provided for @payGross.
  ///
  /// In en, this message translates to:
  /// **'Gross wages'**
  String get payGross;

  /// No description provided for @payShift.
  ///
  /// In en, this message translates to:
  /// **'Part-time wages'**
  String get payShift;

  /// No description provided for @payEpf.
  ///
  /// In en, this message translates to:
  /// **'Employee EPF'**
  String get payEpf;

  /// No description provided for @paySocso.
  ///
  /// In en, this message translates to:
  /// **'SOCSO'**
  String get paySocso;

  /// No description provided for @payEis.
  ///
  /// In en, this message translates to:
  /// **'EIS'**
  String get payEis;

  /// No description provided for @payPcb.
  ///
  /// In en, this message translates to:
  /// **'Estimated tax (PCB)'**
  String get payPcb;

  /// No description provided for @payTotal.
  ///
  /// In en, this message translates to:
  /// **'Total deductions'**
  String get payTotal;

  /// No description provided for @payEmployer.
  ///
  /// In en, this message translates to:
  /// **'Employer EPF'**
  String get payEmployer;

  /// No description provided for @paySaved.
  ///
  /// In en, this message translates to:
  /// **'EPF savings'**
  String get paySaved;

  /// No description provided for @payRetirement.
  ///
  /// In en, this message translates to:
  /// **'Retirement savings'**
  String get payRetirement;

  /// No description provided for @payEducation.
  ///
  /// In en, this message translates to:
  /// **'Education balance'**
  String get payEducation;

  /// No description provided for @payCredit.
  ///
  /// In en, this message translates to:
  /// **'Added this month'**
  String get payCredit;

  /// No description provided for @payRelief.
  ///
  /// In en, this message translates to:
  /// **'Estimated annual taxable income'**
  String get payRelief;

  /// No description provided for @payMore.
  ///
  /// In en, this message translates to:
  /// **'How is this calculated?'**
  String get payMore;

  /// No description provided for @payNote.
  ///
  /// In en, this message translates to:
  /// **'Game estimate for a Malaysian resident using 2025 tax bands. We project 12 months of current wages from all jobs, deduct personal, EPF and social security reliefs, apply progressive rates and the individual rebate, then divide by 12. Allowances are excluded. Actual payroll deductions may differ.'**
  String get payNote;

  /// No description provided for @payFundNote.
  ///
  /// In en, this message translates to:
  /// **'Balances are from previous months. At month-end both EPF shares are credited once. In this game, 3% of wages goes to education savings and the rest to retirement. Employer contributions do not reduce your pay.'**
  String get payFundNote;

  /// No description provided for @payOffer.
  ///
  /// In en, this message translates to:
  /// **'Estimated take-home range'**
  String get payOffer;

  /// No description provided for @payAfter.
  ///
  /// In en, this message translates to:
  /// **'After deductions'**
  String get payAfter;

  /// No description provided for @payAllowance.
  ///
  /// In en, this message translates to:
  /// **'No payroll deductions on your allowance.'**
  String get payAllowance;

  /// No description provided for @payChange.
  ///
  /// In en, this message translates to:
  /// **'Change in take-home pay'**
  String get payChange;

  /// No description provided for @payForecast.
  ///
  /// In en, this message translates to:
  /// **'Estimated take-home'**
  String get payForecast;

  /// No description provided for @payDeduct.
  ///
  /// In en, this message translates to:
  /// **'Payroll deductions'**
  String get payDeduct;

  /// No description provided for @payStudy.
  ///
  /// In en, this message translates to:
  /// **'Allowance and net pay'**
  String get payStudy;

  /// No description provided for @dishRotiCanai.
  ///
  /// In en, this message translates to:
  /// **'Roti Canai'**
  String get dishRotiCanai;

  /// No description provided for @dishRotiCanaiDetails.
  ///
  /// In en, this message translates to:
  /// **'Flaky flatbread with a bowl of dhal.'**
  String get dishRotiCanaiDetails;

  /// No description provided for @dishMeeGoreng.
  ///
  /// In en, this message translates to:
  /// **'Mee Goreng'**
  String get dishMeeGoreng;

  /// No description provided for @dishMeeGorengDetails.
  ///
  /// In en, this message translates to:
  /// **'Wok-fried noodles with a sunny-side-up egg.'**
  String get dishMeeGorengDetails;

  /// No description provided for @dishTehTarik.
  ///
  /// In en, this message translates to:
  /// **'Teh Tarik'**
  String get dishTehTarik;

  /// No description provided for @dishTehTarikDetails.
  ///
  /// In en, this message translates to:
  /// **'Freshly pulled milk tea with a frothy top.'**
  String get dishTehTarikDetails;

  /// No description provided for @dishChickenCombo.
  ///
  /// In en, this message translates to:
  /// **'Fried Chicken Combo'**
  String get dishChickenCombo;

  /// No description provided for @dishChickenComboDetails.
  ///
  /// In en, this message translates to:
  /// **'Crispy fried chicken, fries and a drink.'**
  String get dishChickenComboDetails;

  /// No description provided for @dishChickenBurger.
  ///
  /// In en, this message translates to:
  /// **'Chicken Burger'**
  String get dishChickenBurger;

  /// No description provided for @dishChickenBurgerDetails.
  ///
  /// In en, this message translates to:
  /// **'Crispy chicken, tomato and lettuce in a toasted bun.'**
  String get dishChickenBurgerDetails;

  /// No description provided for @dishChickenWrap.
  ///
  /// In en, this message translates to:
  /// **'Grilled Chicken Wrap'**
  String get dishChickenWrap;

  /// No description provided for @dishChickenWrapDetails.
  ///
  /// In en, this message translates to:
  /// **'Grilled chicken and crunchy vegetables in a tortilla.'**
  String get dishChickenWrapDetails;

  /// No description provided for @dishFries.
  ///
  /// In en, this message translates to:
  /// **'French Fries'**
  String get dishFries;

  /// No description provided for @dishFriesDetails.
  ///
  /// In en, this message translates to:
  /// **'A small carton of golden fries.'**
  String get dishFriesDetails;

  /// No description provided for @dishSoda.
  ///
  /// In en, this message translates to:
  /// **'Soft Drink'**
  String get dishSoda;

  /// No description provided for @dishSodaDetails.
  ///
  /// In en, this message translates to:
  /// **'A chilled fizzy drink with ice.'**
  String get dishSodaDetails;

  /// No description provided for @dishFamilyBucket.
  ///
  /// In en, this message translates to:
  /// **'Family Chicken Bucket'**
  String get dishFamilyBucket;

  /// No description provided for @dishFamilyBucketDetails.
  ///
  /// In en, this message translates to:
  /// **'A bucket of fried chicken to share.'**
  String get dishFamilyBucketDetails;

  /// No description provided for @dishChickenChop.
  ///
  /// In en, this message translates to:
  /// **'Chicken Chop'**
  String get dishChickenChop;

  /// No description provided for @dishChickenChopDetails.
  ///
  /// In en, this message translates to:
  /// **'Grilled chicken with black pepper sauce and salad.'**
  String get dishChickenChopDetails;

  /// No description provided for @dishFishChips.
  ///
  /// In en, this message translates to:
  /// **'Fish and Chips'**
  String get dishFishChips;

  /// No description provided for @dishFishChipsDetails.
  ///
  /// In en, this message translates to:
  /// **'Battered fish, fries and a lemon wedge.'**
  String get dishFishChipsDetails;

  /// No description provided for @dishNasiKerabu.
  ///
  /// In en, this message translates to:
  /// **'Nasi Kerabu'**
  String get dishNasiKerabu;

  /// No description provided for @dishNasiKerabuDetails.
  ///
  /// In en, this message translates to:
  /// **'Butterfly pea rice with chicken, herbs and crackers.'**
  String get dishNasiKerabuDetails;

  /// No description provided for @dishGrilledSalmon.
  ///
  /// In en, this message translates to:
  /// **'Grilled Salmon'**
  String get dishGrilledSalmon;

  /// No description provided for @dishGrilledSalmonDetails.
  ///
  /// In en, this message translates to:
  /// **'Grilled salmon with broccoli and roasted vegetables.'**
  String get dishGrilledSalmonDetails;

  /// No description provided for @dishMushroomPasta.
  ///
  /// In en, this message translates to:
  /// **'Mushroom Carbonara'**
  String get dishMushroomPasta;

  /// No description provided for @dishMushroomPastaDetails.
  ///
  /// In en, this message translates to:
  /// **'Spaghetti tossed in creamy mushroom sauce.'**
  String get dishMushroomPastaDetails;

  /// No description provided for @dishLavaCake.
  ///
  /// In en, this message translates to:
  /// **'Chocolate Lava Cake'**
  String get dishLavaCake;

  /// No description provided for @dishLavaCakeDetails.
  ///
  /// In en, this message translates to:
  /// **'Warm chocolate cake with a melting centre.'**
  String get dishLavaCakeDetails;

  /// No description provided for @dishLemonTea.
  ///
  /// In en, this message translates to:
  /// **'Iced Lemon Tea'**
  String get dishLemonTea;

  /// No description provided for @dishLemonTeaDetails.
  ///
  /// In en, this message translates to:
  /// **'Black tea over ice with fresh lemon slices.'**
  String get dishLemonTeaDetails;

  /// No description provided for @expressRates.
  ///
  /// In en, this message translates to:
  /// **'Prices include 6% service tax (SST).'**
  String get expressRates;

  /// No description provided for @seriRates.
  ///
  /// In en, this message translates to:
  /// **'Prices include a 10% service charge and 6% service tax (SST).'**
  String get seriRates;

  /// No description provided for @coverTitle.
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get coverTitle;

  /// No description provided for @coverBills.
  ///
  /// In en, this message translates to:
  /// **'Insurance premiums'**
  String get coverBills;

  /// No description provided for @coverOff.
  ///
  /// In en, this message translates to:
  /// **'No cover selected'**
  String get coverOff;

  /// No description provided for @coverMedical.
  ///
  /// In en, this message translates to:
  /// **'Medical cover'**
  String get coverMedical;

  /// No description provided for @coverVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle cover'**
  String get coverVehicle;

  /// No description provided for @coverRenewal.
  ///
  /// In en, this message translates to:
  /// **'Renews monthly, even without a claim.'**
  String get coverRenewal;

  /// No description provided for @coverDetails.
  ///
  /// In en, this message translates to:
  /// **'Details & examples'**
  String get coverDetails;

  /// No description provided for @coverClinicEvent.
  ///
  /// In en, this message translates to:
  /// **'Unexpected clinic visit'**
  String get coverClinicEvent;

  /// No description provided for @coverCarEvent.
  ///
  /// In en, this message translates to:
  /// **'Car breakdown'**
  String get coverCarEvent;

  /// No description provided for @coverMonthlyCost.
  ///
  /// In en, this message translates to:
  /// **'Monthly cost'**
  String get coverMonthlyCost;

  /// No description provided for @coverStart.
  ///
  /// In en, this message translates to:
  /// **'Choose before you end the month. Your selection renews each month until you change it. You pay the premium even in a quiet month.'**
  String get coverStart;

  /// No description provided for @coverHealthOnly.
  ///
  /// In en, this message translates to:
  /// **'Only the unexpected clinic visit counts. Shop purchases and routine healthcare are excluded.'**
  String get coverHealthOnly;

  /// No description provided for @coverVehicleOnly.
  ///
  /// In en, this message translates to:
  /// **'Covers the car breakdown event, whichever repair you choose. Excludes instalments and other transport costs. Ends when you sell your last car.'**
  String get coverVehicleOnly;

  /// No description provided for @coverNeedCar.
  ///
  /// In en, this message translates to:
  /// **'Available when your household owns a car.'**
  String get coverNeedCar;

  /// No description provided for @coverRate.
  ///
  /// In en, this message translates to:
  /// **'Pays {rate}% up to {limit} per event'**
  String coverRate(String rate, String limit);

  /// No description provided for @coverExample.
  ///
  /// In en, this message translates to:
  /// **'If the bill is {bill}, you pay {share} plus the premium.'**
  String coverExample(String bill, String share);

  /// No description provided for @coverForecast.
  ///
  /// In en, this message translates to:
  /// **'Monthly net before an event'**
  String get coverForecast;

  /// No description provided for @coverConfirm.
  ///
  /// In en, this message translates to:
  /// **'Save selection'**
  String get coverConfirm;

  /// No description provided for @coverGame.
  ///
  /// In en, this message translates to:
  /// **'Ringgit Savvy sets the premiums, coverage percentages and payout limits for this simulation. No insurer supplied these figures.'**
  String get coverGame;

  /// No description provided for @coverBill.
  ///
  /// In en, this message translates to:
  /// **'Original bill'**
  String get coverBill;

  /// No description provided for @coverPaid.
  ///
  /// In en, this message translates to:
  /// **'Insurance paid'**
  String get coverPaid;

  /// No description provided for @coverShare.
  ///
  /// In en, this message translates to:
  /// **'Your share'**
  String get coverShare;

  /// No description provided for @coverNone.
  ///
  /// In en, this message translates to:
  /// **'No covered bill this month. Your premium still applies.'**
  String get coverNone;

  /// No description provided for @coverUninsured.
  ///
  /// In en, this message translates to:
  /// **'You paid the full bill. Compare optional cover in Assets for future months.'**
  String get coverUninsured;

  /// No description provided for @coverBefore.
  ///
  /// In en, this message translates to:
  /// **'Bill {bill} · Insurance pays {paid}'**
  String coverBefore(String bill, String paid);

  /// No description provided for @coverChoice.
  ///
  /// In en, this message translates to:
  /// **'You pay {amount}'**
  String coverChoice(String amount);

  /// No description provided for @coachWages.
  ///
  /// In en, this message translates to:
  /// **'Find your take-home pay'**
  String get coachWages;

  /// No description provided for @coachSlip.
  ///
  /// In en, this message translates to:
  /// **'Tap the payslip under your bank balance. Compare gross wages with available income, then close it. Use available income for your budget.'**
  String get coachSlip;

  /// No description provided for @coachCoverTitle.
  ///
  /// In en, this message translates to:
  /// **'Is cover worth the cost?'**
  String get coachCoverTitle;

  /// No description provided for @coachCover.
  ///
  /// In en, this message translates to:
  /// **'Open Insurance and try medical cover. Watch the monthly net change. Save your choice or close to continue.'**
  String get coachCover;

  /// No description provided for @questMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Compare restaurant bills'**
  String get questMenuTitle;

  /// No description provided for @questMenuHint.
  ///
  /// In en, this message translates to:
  /// **'Open a dish at each of two different restaurants. Compare the final prices, including charges.'**
  String get questMenuHint;

  /// No description provided for @questWagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Read your payslip'**
  String get questWagesTitle;

  /// No description provided for @questWagesHint.
  ///
  /// In en, this message translates to:
  /// **'Open your payslip on Home to check how much of your wages you can spend.'**
  String get questWagesHint;

  /// No description provided for @questCoverTitle.
  ///
  /// In en, this message translates to:
  /// **'What will the clinic cost?'**
  String get questCoverTitle;

  /// No description provided for @questCoverHint.
  ///
  /// In en, this message translates to:
  /// **'Practise adding the premium to your share of a medical bill.'**
  String get questCoverHint;

  /// No description provided for @questCoverQ.
  ///
  /// In en, this message translates to:
  /// **'A clinic visit costs RM200. Your plan pays 80% and costs RM30 a month. How much do you spend this month including the premium?'**
  String get questCoverQ;

  /// No description provided for @questCoverWhy.
  ///
  /// In en, this message translates to:
  /// **'The plan pays RM160. You pay RM40 for the visit and RM30 for the premium. In a quiet month you still pay RM30.'**
  String get questCoverWhy;

  /// No description provided for @recapDining.
  ///
  /// In en, this message translates to:
  /// **'Restaurant charges included in spending'**
  String get recapDining;

  /// No description provided for @coverCompare.
  ///
  /// In en, this message translates to:
  /// **'With this selection'**
  String get coverCompare;

  /// No description provided for @coverNoPlan.
  ///
  /// In en, this message translates to:
  /// **'Without cover'**
  String get coverNoPlan;

  /// No description provided for @coverSpend.
  ///
  /// In en, this message translates to:
  /// **'After purchases, loans and premiums'**
  String get coverSpend;

  /// No description provided for @glossSstTitle.
  ///
  /// In en, this message translates to:
  /// **'SST / Service tax'**
  String get glossSstTitle;

  /// No description provided for @glossSstMeaning.
  ///
  /// In en, this message translates to:
  /// **'Service tax is a tax on certain services. A restaurant’s service charge is a separate fee.'**
  String get glossSstMeaning;

  /// No description provided for @glossSstGame.
  ///
  /// In en, this message translates to:
  /// **'Ayam Express adds 6% tax. Dapur Seri also adds a 10% fee. Both use the menu price. Compare the final price on each card.'**
  String get glossSstGame;

  /// No description provided for @glossPcbTitle.
  ///
  /// In en, this message translates to:
  /// **'PCB / Monthly tax deduction'**
  String get glossPcbTitle;

  /// No description provided for @glossPcbMeaning.
  ///
  /// In en, this message translates to:
  /// **'An employer deducts estimated income tax from wages each month.'**
  String get glossPcbMeaning;

  /// No description provided for @glossPcbGame.
  ///
  /// In en, this message translates to:
  /// **'The game combines job earnings for the estimate and excludes allowances. Open your payslip on Home to see the calculation.'**
  String get glossPcbGame;

  /// No description provided for @glossSocsoTitle.
  ///
  /// In en, this message translates to:
  /// **'SOCSO / PERKESO'**
  String get glossSocsoTitle;

  /// No description provided for @glossSocsoMeaning.
  ///
  /// In en, this message translates to:
  /// **'Social security contributions help protect workers against employment injuries and invalidity.'**
  String get glossSocsoMeaning;

  /// No description provided for @glossSocsoGame.
  ///
  /// In en, this message translates to:
  /// **'Your payslip shows the employee contribution. Optional clinic cover in Assets is separate.'**
  String get glossSocsoGame;

  /// No description provided for @glossEisTitle.
  ///
  /// In en, this message translates to:
  /// **'EIS / Employment Insurance System'**
  String get glossEisTitle;

  /// No description provided for @glossEisMeaning.
  ///
  /// In en, this message translates to:
  /// **'Employment insurance supports eligible workers who lose their jobs.'**
  String get glossEisMeaning;

  /// No description provided for @glossEisGame.
  ///
  /// In en, this message translates to:
  /// **'The payslip includes the contribution. Losing a job in the game does not trigger an EIS payout.'**
  String get glossEisGame;

  /// No description provided for @glossInsuranceTitle.
  ///
  /// In en, this message translates to:
  /// **'Insurance and premiums'**
  String get glossInsuranceTitle;

  /// No description provided for @glossInsuranceMeaning.
  ///
  /// In en, this message translates to:
  /// **'A premium is the price of cover. The policy pays part of an eligible bill up to a limit. You pay the rest.'**
  String get glossInsuranceMeaning;

  /// No description provided for @glossInsuranceGame.
  ///
  /// In en, this message translates to:
  /// **'Compare the monthly premium with your share of a surprise bill in Assets. Cover renews until you change it. No bill means no payout. Ringgit Savvy uses fictional insurance rates for budgeting practice.'**
  String get glossInsuranceGame;

  /// No description provided for @workMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get workMonth;

  /// No description provided for @workLoadLabel.
  ///
  /// In en, this message translates to:
  /// **'Workload'**
  String get workLoadLabel;

  /// No description provided for @workLimit.
  ///
  /// In en, this message translates to:
  /// **'You already have two active commitments.'**
  String get workLimit;

  /// No description provided for @workStudyLimit.
  ///
  /// In en, this message translates to:
  /// **'Leave your side job before starting or resuming studies.'**
  String get workStudyLimit;

  /// No description provided for @cloudSaveConflict.
  ///
  /// In en, this message translates to:
  /// **'A newer save exists. Reload to use the cloud version. Unsynced changes will be lost.'**
  String get cloudSaveConflict;

  /// No description provided for @accountChangedLoading.
  ///
  /// In en, this message translates to:
  /// **'Account changed while loading.'**
  String get accountChangedLoading;

  /// No description provided for @historyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'History is unavailable.'**
  String get historyUnavailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ms'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ms':
      return AppLocalizationsMs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

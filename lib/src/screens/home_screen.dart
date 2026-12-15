import '../widgets/feature_guide.dart';
import '../widgets/career_reaction.dart';
import 'career_picker.dart';
import '../education.dart';
import 'education_screen.dart';
import '../localization.dart';

import 'package:flutter/material.dart';

import '../app.dart';
import '../game_engine.dart';
import '../widgets/part_time_picker.dart';
import '../widgets/home_dashboard.dart';
import '../models.dart' show CareerLevel, CareerPath, Employment, Milestone, PlayerState;
import '../widgets/common.dart';
import '../widgets/household_wellbeing.dart';
import 'history_screen.dart';
import 'job_interview.dart';
import '../widgets/utility_receipt.dart';
import '../widgets/tutorial_pointer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen(
      {super.key, required this.controller, required this.onEndMonth});
  final GameController controller;
  final Future<void> Function() onEndMonth;

  Future<void> _applyForJob(BuildContext context, PlayerState player) async {
    final strings = appStrings(context);
    final employment = player.employment;
    final unavailable = <CareerPath, String>{};
    for (final path in CareerPath.values) {
      final reapplyMonth = employment
          .reapplyMonths[Employment.roleKey(path, player.careerLevel)];
      if (player.partTimeJob == null &&
          !employment.seekingWork &&
          path == player.careerPath) {
        unavailable[path] = strings.currentCareer;
      } else if (reapplyMonth != null && reapplyMonth > player.month) {
        unavailable[path] = strings.reapplyInMonth(reapplyMonth);
      }
    }
    final career = await showCareerPicker(
      context,
      level: player.careerLevel,
      selected: player.careerPath,
      progress: player.careerProgress,
      unavailable: unavailable,
      confirmLabel: strings.startJobInterview,
    );
    if (career == null || !context.mounted) return;
    final correct = await showJobInterview(context, player, career);
    if (correct == null ||
        !context.mounted ||
        !identical(controller.player, player)) {
      return;
    }
    final hired = controller.applyForJob(career, correctAnswers: correct);
    if (hired == null) return;
    if (hired) {
      final next = controller.player!;
      showCareerReaction(context, next, promoted:false,
          unlocked:!player.milestones.has(Milestone.recovery) && next.milestones.has(Milestone.recovery));
      return;
    }

    final passed = correct == Employment.interviewQuestionCount;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings.applicationRejected),
        scrollable: true,
        content: Text([
          if (passed)
            strings.interviewPassedButRejected(
                employment.chanceWithCorrectAnswers(correct))
          else
            strings.incorrectAnswerRejection,
          strings.reapplyInMonth(player.month + Employment.rejectionMonths + 1),
          if (passed) '\n${strings.interviewEncouragement}',
        ].join('\n')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(strings.continueButton),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmWithdrawal(
      BuildContext context, PlayerState player) async {
    final plan = player.education;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const AppText('Withdraw from programme?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppText(
                  'Your current programme ends and its progress is cleared. Future tuition and funding stop, and any PTPTN debt remains repayable.'),
              if (plan.debt > 0)
                Text(
                    '${translate(context, 'PTPTN balance')} · ${ringgit(plan.debt)}'),
              if (plan.refundDue > 0)
                Text(
                    '${translate(context, 'Employer reimbursement due this month')} · ${ringgit(plan.refundDue)}'),
            ],
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const AppText('Cancel')),
          FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const AppText('Withdraw from programme')),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    CareerPath? career;
    if (plan.fullTimeStudent && player.partTimeJob == null) {
      career = await showCareerPicker(context,
          level: player.careerLevel, selected: player.careerPath);
      if (career == null || !context.mounted) return;
    }
    controller.withdrawStudies(plan, career: career);
  }

  Widget _study(BuildContext context, PlayerState player) {
    final employment = player.employment;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      EducationProfile(
          player: player,
          onSchoolChanged: controller.setPrivateSchool,
          actions: [
            if (!player.isMinor &&
                (player.education.studying || player.education.paused))
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.exit_to_app_rounded),
                  label: const AppText('Withdraw from programme'),
                  onPressed: () => _confirmWithdrawal(context, player),
                ),
              ),
            if (!player.isMinor &&
                !employment.seekingWork &&
                (player.education.path == LifePath.working ||
                    player.education.workStudy))
              Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.school_outlined),
                    label: AppText(player.education.workStudy
                        ? (player.education.paused
                            ? 'Resume studies'
                            : 'Pause studies')
                        : 'Pursue tertiary studies'),
                    onPressed: () {
                      if (player.sideJob != null) {
                        showMessage(
                            context,
                            appStrings(context).localeName == 'ms'
                                ? 'Lepaskan kerja sambilan sebelum belajar.'
                                : 'Leave your side job before starting or resuming studies.');
                        return;
                      }
                      if (player.education.workStudy) {
                        controller.setStudyPaused(!player.education.paused);
                      } else {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    AdultStudyScreen(controller: controller)));
                      }
                    },
                  )),
          ]),
    ]);
  }

  Widget _career(BuildContext context, PlayerState player) {
    final employment = player.employment;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!player.isMinor)
            ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(appStrings(context).browsePartTime),
                subtitle: Text(
                    '${translate(context, 'Monthly income')} · ${ringgit(player.monthlyIncome)}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final job = await pickPartTime(context, player: player);
                  if (job != null && identical(controller.player, player)) {
                    controller.setPartTime(job);
                  }
                }),
          if (player.activeShifts != null)
            TextButton(
                onPressed: () async {
                  final leave = await showDialog<bool>(
                      context: context,
                      builder: (dialog) => AlertDialog(
                              title: const AppText('Leave job'),
                              content: Text(
                                  partTimeTerms(dialog, player.activeShifts!)),
                              actions: [
                                TextButton(
                                    onPressed: () =>
                                        Navigator.pop(dialog, false),
                                    child: const AppText('Cancel')),
                                FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(dialog, true),
                                    child: const AppText('Leave job'))
                              ]));
                  if (leave == true && identical(controller.player, player)) {
                    controller.setPartTime(null);
                  }
                },
                child: const AppText('Leave job')),
          ListTile(
            onTap: player.education.fullTimeStudent ||
                    player.isMinor ||
                    player.partTimeJob != null ||
                    employment.seekingWork
                ? null
                : () => showCareerPicker(context,
                    level: player.careerLevel,
                    selected: player.careerPath,
                    progress: player.careerProgress,
                    readOnly: true),
            trailing: player.education.fullTimeStudent ||
                    player.isMinor ||
                    player.partTimeJob != null ||
                    employment.seekingWork
                ? null
                : IconButton(
                    tooltip: appStrings(context).viewCareerProgress,
                    onPressed: () => showCareerPicker(context,
                        level: player.careerLevel,
                        selected: player.careerPath,
                        progress: player.careerProgress,
                        readOnly: true),
                    icon: const Icon(Icons.open_in_new_rounded)),
            title: AppText(player.occupation),
            subtitle: AppText(
                player.education.fullTimeStudent && player.partTimeJob == null
                    ? 'Allowance mode'
                    : employment.seekingWork
                        ? 'Salary paused while you look for work.'
                        : player.isMinor
                            ? 'Allowance mode'
                            : player.partTimeJob != null
                                ? 'Part-time'
                                : player.careerLevel.label),
          ),
          if (!player.education.fullTimeStudent &&
              !player.isMinor &&
              player.partTimeJob == null &&
              !employment.seekingWork &&
              player.careerLevel != CareerLevel.values.last)
            ListTile(
              leading: const Icon(Icons.trending_up),
              title: AppText(player.careerPath.occupationForLevel(
                  CareerLevel.values[player.careerLevel.index + 1])),
              subtitle: Text(appStrings(context).nextPromotionMonths(
                  '${player.monthsInRole}',
                  '${GameEngine.monthsForCareerPromotion}')),
            ),
          if (!player.isMinor &&
              !player.education.fullTimeStudent &&
              !employment.seekingWork)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton.icon(
                onPressed: employment.lastApplicationMonth == player.month
                    ? null
                    : () => _applyForJob(context, player),
                icon: const Icon(Icons.swap_horiz_rounded),
                label: const AppText('Change occupation'),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    final employment = player.employment;
    final strings = appStrings(context);
    Future<void> details(String title,
            Widget Function(BuildContext, PlayerState) buildContent,
            {FeatureGuide? topic}) =>
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          useSafeArea: true,
          showDragHandle: true,
          constraints: const BoxConstraints(maxWidth: 620),
          builder: (sheet) => SafeArea(
              child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Expanded(
                    child: Text(title,
                        style: Theme.of(sheet).textTheme.titleLarge)),
                if (topic != null) FeatureGuideButton(topic),
                CloseButton(onPressed: () => Navigator.pop(sheet))
              ]),
              const SizedBox(height: 8),
              ListenableBuilder(
                  listenable: controller,
                  builder: (context, _) => controller.player == null
                      ? const SizedBox.shrink()
                      : buildContent(context, controller.player!)),
            ]),
          )),
        );
    Future<void> bills() async {
      await showUtilityBill(context, controller);
      if (context.mounted && controller.utilityBillOutstanding <= 0) {
        TutorialTargets.report(context, TutorialTarget.bill);
      }
    }

    return Column(children: [
      Expanded(
          child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Center(
          child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeDashboard(
                      controller: controller,
                      onCareer: () => details(strings.dashCareer, _career,
                          topic: FeatureGuide.work),
                      onStudy: () {
                        controller.recordQuestAction('study_check');
                        details(strings.education, _study,
                            topic: player.isMinor ? null : FeatureGuide.study);
                      },
                      onBills: bills,
                      onHistory: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) =>
                                  HistoryScreen(controller: controller))),
                      onBalance: () async {
                        controller.recordQuestAction('review_plan');
                        await details(strings.dashFinance,
                            (_, p) => MonthlyPlan(controller: controller));
                        if (context.mounted) {
                          TutorialTargets.report(
                              context, TutorialTarget.balance);
                        }
                      },
                      onWellbeing: () async {
                        await details(
                            strings.wellbeingHousehold,
                            (_, p) => HouseholdWellbeingPanel(
                                avatarId: p.avatarId, wellbeing: p.wellbeing));
                        if (context.mounted) {
                          TutorialTargets.report(
                              context, TutorialTarget.wellbeing);
                        }
                      },
                      alerts: [
                        if (player.availablePromotion case final offer?)
                          Card(
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceContainerHigh,
                            margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(appStrings(context).careerOfferHeading,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium),
                                  const SizedBox(height: 6),
                                  AppText(offer.occupation),
                                  Text(appStrings(context).tierPromotionPay(
                                    ringgit(player.monthlyIncome),
                                    ringgit(offer.salary),
                                  )),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    children: [
                                      FilledButton(
                                        onPressed: () =>
                                            acceptPromotion(context, controller, offer),
                                        child: Text(appStrings(context)
                                            .acceptTierPromotion),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            controller.respondToPromotion(offer,
                                                accept: false),
                                        child: Text(appStrings(context)
                                            .declineTierPromotion),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (employment.warned || employment.seekingWork)
                          Card(
                            margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            color: employment.warned
                                ? Theme.of(context).colorScheme.errorContainer
                                : null,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    employment.warned
                                        ? 'Manager warning'
                                        : 'Job applications',
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 6),
                                  if (employment.warned)
                                    Text(appStrings(context).jobWarningDetails)
                                  else ...[
                                    Text(
                                        '${translate(context, 'Hiring chance')} · ${employment.hiringChance}%'),
                                    const AppText(
                                        'Your last three completed months count. Cover essentials and avoid optional purchases while looking for work.'),
                                    if (player.education.paused)
                                      const AppText(
                                          'You can resume work-study after you find a job.'),
                                    const SizedBox(height: 8),
                                    FilledButton.icon(
                                      onPressed: employment
                                                  .lastApplicationMonth ==
                                              player.month
                                          ? null
                                          : () => _applyForJob(context, player),
                                      icon: const Icon(
                                          Icons.work_outline_rounded),
                                      label: AppText(
                                          employment.lastApplicationMonth ==
                                                  player.month
                                              ? 'Apply again next month'
                                              : 'Apply for a job'),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    AppText(controller.cloudSaveStatus,
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant)),
                    if (controller.saveError != null)
                      TextButton(
                          onPressed: controller.saving
                              ? null
                              : controller.retryCloudSave,
                          child: const AppText('Retry cloud save')),
                    if (controller.historyError != null)
                      AppText(controller.historyError!,
                          textAlign: TextAlign.center),
                  ])),
        ),
      )),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: TutorialPointer(
            active: TutorialTargets.pointsTo(context, TutorialTarget.endMonth),
            child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: controller.utilityBillOutstanding > 0
                      ? bills
                      : onEndMonth,
                  icon: const Icon(Icons.skip_next_rounded),
                  label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: AppText('End month & calculate results',
                          textAlign: TextAlign.center)),
                )),
          ),
        ),
      ),
    ]);
  }
}

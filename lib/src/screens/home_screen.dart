import 'career_picker.dart';
import '../education.dart';
import 'education_screen.dart';
import '../localization.dart';
import '../glossary.dart';
import 'glossary_screen.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../game_engine.dart';
import '../widgets/part_time_picker.dart';
import '../widgets/avatar_picker.dart';
import '../models.dart' show CareerLevel, CareerPath, Employment, HouseholdTierX, PlayerState;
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
      if (player.partTimeJob == null && !employment.seekingWork && path == player.careerPath) {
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
      showMessage(context, 'You got the job. Your salary starts this month.');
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

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    final employment = player.employment;
    final monthsUntilBirthday = 12 - player.education.birthdayMonths;
    final completed = controller.engine
        .currentQuests(player)
        .where((quest) => quest.complete)
        .length;
    final spent = player.purchaseTotal;
    final scoreColor = player.healthScore >= 70
        ? const Color(0xFF178657)
        : player.healthScore >= 45
            ? const Color(0xFFE09B2D)
            : const Color(0xFFCB4B45);
    return ListView(
      padding: const EdgeInsets.only(bottom: 28),
      children: [
        Card(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), child: ListTile(
          titleAlignment: ListTileTitleAlignment.center,
          leading: AvatarPortrait(id: player.avatarId, size: 56),
          title: Text(appStrings(context).welcome(player.name)),
          subtitle: Text('Age ${player.age} · ${player.tier.name}\n${player.occupation}\nLevel ${player.level} · Month ${player.month}'),
          isThreeLine: true,
          trailing: IconButton(tooltip: 'Edit profile appearance', icon: const Icon(Icons.edit_outlined), onPressed: controller.switchingHousehold ? null : () => editAvatar(context, controller)),
        )),
        Card(
          margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: ListTile(
            leading: const Icon(Icons.cake_outlined),
            title: Text('${translate(context, 'Age')} ${player.age}'),
            subtitle: Text(
              '$monthsUntilBirthday '
              '${translate(context, monthsUntilBirthday == 1 ? 'month until birthday' : 'months until birthday')}',
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Row(children: [
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      TutorialPointer(
                        active: TutorialTargets.pointsTo(context, TutorialTarget.balance),
                        child: AppText('BANK BALANCE',
                          style: TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer
                                  .withValues(alpha: .75),
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.2)),
                      ),
                      const SizedBox(height: 6),
                      AppText(ringgit(player.bankBalance),
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimaryContainer,
                                  fontWeight: FontWeight.w900)),
                      const SizedBox(height: 12),
                      AppText(
                          appStrings(context).month3(
                              translate(
                                  context,
                                  (player.isMinor ||
                                              (player.education.fullTimeStudent && player.partTimeJob == null)
                                          ? 'Allowance'
                                          : 'Income')
                                      .toString()),
                              translate(context,
                                  (ringgit(player.monthlyIncome)).toString())),
                          style: TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer)),
                    ])),
              ]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: HouseholdWellbeingPanel(wellbeing: player.wellbeing),
        ),
        if (player.availablePromotion case final offer?)
          Card(
            color: Theme.of(context).colorScheme.surfaceContainerHigh,
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(appStrings(context).careerOfferHeading,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  AppText(offer.occupation),
                  Text(appStrings(context).tierPromotionPay(
                    ringgit(player.monthlyIncome), ringgit(offer.salary),
                  )),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      FilledButton(
                        onPressed: () => controller.respondToPromotion(offer, accept: true),
                        child: Text(appStrings(context).acceptTierPromotion),
                      ),
                      TextButton(
                        onPressed: () => controller.respondToPromotion(offer, accept: false),
                        child: Text(appStrings(context).declineTierPromotion),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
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
                        if (player.sideJob != null) { showMessage(context, appStrings(context).localeName == 'ms' ? 'Lepaskan kerja sambilan sebelum belajar.' : 'Leave your side job before starting or resuming studies.'); return; }
                        if (player.education.workStudy) {
                          controller.setStudyPaused(!player.education.paused);
                        } else {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => AdultStudyScreen(
                                      controller: controller)));
                        }
                      },
                    )),
            ]),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  leading: const Icon(Icons.work_outline_rounded),
                  title: AppText('Career profile',
                      style: Theme.of(context).textTheme.titleLarge),
                ),
                if (!player.isMinor)
                  ListTile(leading: const Icon(Icons.schedule), title: Text(appStrings(context).browsePartTime),
                    subtitle: Text((player.sideJob == null ? '' : ' · ') + translate(context, 'Monthly income') + ' · ' + ringgit(player.monthlyIncome)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () async {
                      final job = await pickPartTime(context, player: player);
                      if (job != null && identical(controller.player, player)) controller.setPartTime(job);
                    }),
                if (player.activeShifts != null)
                  TextButton(onPressed: () async {
                    final leave = await showDialog<bool>(context: context, builder: (dialog)=>AlertDialog(
                      title: const AppText('Leave job'),content: Text(partTimeTerms(dialog,player.activeShifts!)),
                      actions:[TextButton(onPressed:()=>Navigator.pop(dialog,false),child:const AppText('Cancel')),
                        FilledButton(onPressed:()=>Navigator.pop(dialog,true),child:const AppText('Leave job'))]));
                    if(leave == true && identical(controller.player,player)) controller.setPartTime(null);
                  },child:const AppText('Leave job')),
                ListTile(
                  onTap: player.education.fullTimeStudent || player.isMinor || player.partTimeJob != null || employment.seekingWork
                      ? null
                      : () => showCareerPicker(context,
                          level: player.careerLevel,
                          selected: player.careerPath,
                          progress: player.careerProgress,
                          readOnly: true),
                  trailing: player.education.fullTimeStudent || player.isMinor || player.partTimeJob != null || employment.seekingWork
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
                  subtitle: AppText(player.education.fullTimeStudent && player.partTimeJob == null ? 'Allowance mode' : employment.seekingWork
                      ? 'Salary paused while you look for work.'
                      : player.isMinor
                          ? 'Allowance mode'
                          : player.partTimeJob != null ? 'Part-time' : player.careerLevel.label),
                ),
                if (!player.education.fullTimeStudent && !player.isMinor && player.partTimeJob == null && !employment.seekingWork &&
                    player.careerLevel != CareerLevel.values.last)
                  ListTile(leading: const Icon(Icons.trending_up),
                    title: AppText(player.careerPath.occupationForLevel(CareerLevel.values[player.careerLevel.index + 1])),
                    subtitle: Text(appStrings(context).nextPromotionMonths('${player.monthsInRole}', '${GameEngine.monthsForCareerPromotion}')),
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
                            style: Theme.of(context).textTheme.titleMedium,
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
                              onPressed: employment.lastApplicationMonth ==
                                      player.month
                                  ? null
                                  : () => _applyForJob(context, player),
                              icon: const Icon(Icons.work_outline_rounded),
                              label: AppText(employment.lastApplicationMonth ==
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
          ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: MediaQuery.sizeOf(context).width > 650 ? 4 : 2,
            mainAxisExtent: MediaQuery.textScalerOf(context).scale(184),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children: [
              MetricTile(
                  label: 'Budget Score',
                  help: const GlossaryInfoButton(GlossaryTerm.budget),
                  value: '${player.healthScore}/100',
                  icon: Icons.assessment_rounded,
                  accent: scoreColor),
              MetricTile(
                  label: 'Household class',
                  help: const GlossaryInfoButton(GlossaryTerm.tier),
                  value: player.tier.name,
                  icon: Icons.social_distance_rounded),
              MetricTile(
                  label: 'Spent this month',
                  value: ringgit(spent),
                  icon: Icons.account_balance_wallet_rounded),
              MetricTile(
                  label: 'Quests',
                  value: '$completed/${player.quests.length}',
                  icon: Icons.flag_rounded),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Expanded(
                          child: AppText(
                              appStrings(context).level(
                                  translate(context, (player.level).toString()),
                                  switch (player.playerRank) {
                                    3 => appStrings(context).ringgitStrategist,
                                    2 => appStrings(context).budgetBuilder,
                                    _ => appStrings(context).ringgitRookie,
                                  }),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w900))),
                      AppText('${player.xp % 500}/500 XP',
                          style: const TextStyle(fontWeight: FontWeight.w800)),
                    ]),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                        value: (player.xp % 500) / 500,
                        minHeight: 11,
                        borderRadius: BorderRadius.circular(99)),
                    const SizedBox(height: 10),
                    AppText(
                        'Three consecutive scores ≥80 can promote your class; three below 35 can demote it.'),
                  ]),
            ),
          ),
        ),
        if (!player.isMinor) UtilityReceipt(controller: controller),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
          child: OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => HistoryScreen(controller: controller),
            )),
            icon: const Icon(Icons.history_rounded),
            label: const AppText('View spending history'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: TutorialPointer(
            active: TutorialTargets.pointsTo(context, TutorialTarget.endMonth),
            child: FilledButton.icon(
              onPressed: onEndMonth,
              icon: const Icon(Icons.skip_next_rounded),
              label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  child: AppText('End month & calculate results')),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 10, 22, 0),
          child: AppText(controller.cloudSaveStatus,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ),
        if (controller.saveError != null)
          TextButton(
              onPressed: controller.saving ? null : controller.retryCloudSave,
              child: const AppText('Retry cloud save')),
        if (controller.historyError != null)
          Padding(
              padding: const EdgeInsets.all(12),
              child: AppText(controller.historyError!,
                  textAlign: TextAlign.center)),
      ],
    );
  }
}

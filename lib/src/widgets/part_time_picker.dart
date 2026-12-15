import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import 'common.dart';

String partTimeTerms(BuildContext context, PartTimeJob job) =>
    appStrings(context).shiftTerms(job.shifts.toString(), job.hours.toString(),
        job.payPerShift.toString(), job.monthlyPay.toInt().toString());

Future<PartTimeJob?> pickPartTime(BuildContext context,
    {PlayerState? player, bool studying = false}) {
  PartTimeJob? selected = player?.activeShifts;
  return showDialog<PartTimeJob>(
      context: context,
      builder: (dialog) => StatefulBuilder(builder: (context, update) {
            final strings = appStrings(context);
            final job = selected;
            final student = player?.education.fullTimeStudent ?? false;
            final allowance = student
                ? player!.monthlyIncome - (player.partTimeJob?.monthlyPay ?? 0)
                : 0.0;
            final total =
                (player?.salaried == true ? player!.mainIncome : allowance) +
                    (job?.monthlyPay ?? 0);
            final proposed = Payslip.estimate(
                age: player?.age ?? 18,
                gross: total,
                shiftPay: job?.monthlyPay ?? 0,
                student: student);
            final switching = player != null &&
                !student &&
                !player.education.needsChoice &&
                !player.employment.seekingWork &&
                player.partTimeJob == null;
            return AlertDialog(
                scrollable: true,
                title: const AppText('Choose part-time work'),
                content: SizedBox(
                    width: 440,
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final option in PartTimeJob.values)
                            Builder(builder: (context) {
                              final (accent, icon) = switch (option) {
                                PartTimeJob.cafe => (
                                    Colors.teal,
                                    Icons.local_cafe_outlined
                                  ),
                                PartTimeJob.retail => (
                                    Colors.blue,
                                    Icons.shopping_bag_outlined
                                  ),
                                PartTimeJob.event => (
                                    Colors.deepPurple,
                                    Icons.confirmation_number_outlined
                                  ),
                              };
                              final active = option == selected;
                              return Card(
                                  color: Color.alphaBlend(
                                      accent.withValues(
                                          alpha: active ? 0.20 : 0.08),
                                      Theme.of(context).colorScheme.surface),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      side: BorderSide(
                                          color: active
                                              ? Theme.of(context)
                                                  .colorScheme
                                                  .primary
                                              : Theme.of(context)
                                                  .colorScheme
                                                  .outlineVariant)),
                                  child: ListTile(
                                      selected: active,
                                      leading: CircleAvatar(
                                          backgroundColor: accent.shade700,
                                          child:
                                              Icon(icon, color: Colors.white)),
                                      title: AppText(option.label),
                                      subtitle:
                                          Text(partTimeTerms(context, option)),
                                      trailing: Icon(active
                                          ? Icons.check_circle
                                          : Icons.radio_button_off),
                                      onTap: () =>
                                          update(() => selected = option)));
                            }),
                          if (job != null && studying)
                            Text("+2 ${translate(context, 'Stress')}"),
                          if (job != null && player != null) ...[
                            const Divider(),
                            AppText(player.occupation),
                            Text(strings.tierPromotionPay(
                                ringgit(player.monthlyIncome), ringgit(total))),
                            Text(
                                '${strings.monthlyChange}: ${ringgit(total - player.monthlyIncome)}'),
                            Text(
                                '${student ? strings.payStudy : strings.payIncome} · ${ringgit(proposed.takeHome)}'),
                            Text(
                                '${strings.payChange} · ${ringgit(proposed.takeHome - player.takeHome)}'),
                            if (student)
                              Text(
                                  '${strings.studyAllowance}: ${ringgit(allowance)}'),
                            if (student ||
                                switching ||
                                player.education.studying)
                              Text(player.salaried && player.education.studying
                                  ? strings.workLimit
                                  : '+${player.salaried ? 4 : 2} ${translate(context, 'Stress')}'),
                          ],
                        ])),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(dialog),
                      child: const AppText('Cancel')),
                  FilledButton(
                      onPressed: job == null ||
                              job == player?.activeShifts ||
                              (player?.salaried == true &&
                                  player!.education.studying)
                          ? null
                          : () => Navigator.pop(dialog, job),
                      child: Text(strings.confirmWork))
                ]);
          }));
}

import 'package:flutter/material.dart';
import '../localization.dart';
import '../models.dart';

String partTimeTerms(BuildContext context, PartTimeJob job) =>
    appStrings(context).shiftTerms(job.shifts.toString(), job.hours.toString(),
        job.payPerShift.toString(), job.monthlyPay.toInt().toString());

Future<PartTimeJob?> pickPartTime(BuildContext context) =>
    showDialog<PartTimeJob>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: const AppText('Choose part-time work'),
        children: [
          for (final job in PartTimeJob.values)
            ListTile(
              title: AppText(job.label),
              subtitle: Text(partTimeTerms(dialog, job)),
              onTap: () => Navigator.pop(dialog, job),
            ),
        ],
      ),
    );

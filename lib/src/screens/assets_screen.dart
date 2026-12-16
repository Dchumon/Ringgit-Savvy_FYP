import '../widgets/feature_guide.dart';
import '../widgets/insurance_sheet.dart';
import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/common.dart';
import '../widgets/debt_settlement.dart';
import '../widgets/tutorial_pointer.dart';

class AssetsScreen extends StatelessWidget {
  const AssetsScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final assets = controller.player!.assets;
    return ListView(
      padding: const EdgeInsets.only(bottom: 30),
      children: [
        SectionTitle('Your assets', subtitle: 'Tap a home or car to manage its financing or sell it.'),
        if (!controller.player!.isMinor) InsuranceTile(controller: controller),
        if (!controller.player!.isMinor)
          Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: ExpansionTile(
                  leading: const Icon(Icons.groups_rounded),
                  title: const AppText('Household arrangements'),
                  children: [
                    ListTile(
                        title: const AppText('People in this household'),
                        trailing: DropdownButton<int>(
                            value: controller.player!.householdSize,
                            items: [
                              for (var size = 1; size <= 8; size++)
                                DropdownMenuItem(value: size, child: Text('$size'))
                            ],
                            onChanged: (size) => controller.updateHousehold(size: size))),
                    if (controller.player!.currentHome == null)
                      SwitchListTile(
                          title: const AppText('Staying with family'),
                          subtitle: Text(controller.player!.staysWithFamily
                              ? appStrings(context).familyShelterHint
                              : appStrings(context).familyShelterOff),
                          value: controller.player!.staysWithFamily,
                          onChanged: (v) => controller.updateHousehold(withFamily: v)),
                    if (!controller.player!.assets.any((a) => a.type == ProductType.car))
                      SwitchListTile(
                          title: const AppText('Can walk or share a regular ride'),
                          subtitle: const AppText(
                              'Bus and train tickets also cover transport this month.'),
                          value: controller.player!.walkableCommute,
                          onChanged: (v) => controller.updateHousehold(walkable: v)),
                  ])),
        if (assets.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(child: Padding(padding: const EdgeInsets.all(28), child: Column(children: [Icon(Icons.key_off_rounded, size: 46, color: Theme.of(context).colorScheme.outline), const SizedBox(height: 12), const AppText('No homes or cars yet', style: TextStyle(fontWeight: FontWeight.w900)), const SizedBox(height: 5), const AppText('Visit the shop to rent or buy your first asset.', textAlign: TextAlign.center)]))),
          )
        else
          ...assets.map((asset) => Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: TutorialPointer(
                  active: asset == assets.first &&
                      TutorialTargets.pointsTo(context, TutorialTarget.asset),
                  child: Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () async {
                      await _manage(context, asset);
                      if(context.mounted) TutorialTargets.report(context, TutorialTarget.asset);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(children: [
                        Container(width: 58, height: 58, decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(18)), child: Icon(assetIcon(asset.icon), size: 30)),
                        const SizedBox(width: 14),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          AppText(asset.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                          const SizedBox(height: 4),
                          AppText(asset.paymentPlan == PaymentPlan.rent ? appStrings(context).monthTenancy(translate(context, (ringgit(asset.monthlyPayment)).toString())) : asset.remainingBalance > 0 ? appStrings(context).remaining(translate(context, (ringgit(asset.remainingBalance)).toString())) : 'Fully paid'),
                        ])),
                        const Icon(Icons.chevron_right_rounded),
                      ]),
                    ),
                  ),
                )),
              )),
      ],
    );
  }

  Future<void> _manage(BuildContext context, OwnedAsset asset) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: AppText(asset.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900))), const FeatureGuideButton(FeatureGuide.assets)]),
            const SizedBox(height: 6),
            AppText(asset.paymentPlan == PaymentPlan.rent ? appStrings(context).currentMonthlyRent(translate(context, (ringgit(asset.monthlyPayment)).toString())) : appStrings(context).estimatedResaleValue(translate(context, (ringgit(asset.resaleValue)).toString()))),
            if (asset.remainingBalance > 0)
              Text(appStrings(context).monthlyInstalment(ringgit(asset.monthlyPayment))),
            const SizedBox(height: 18),
            if (asset.remainingBalance > 0)
              SizedBox(
                width: double.infinity,
                child: DebtSettlementButton(
                  controller: controller,
                  name: asset.name,
                  amount: asset.remainingBalance,
                  instalment: asset.monthlyPayment,
                  settle: () => controller.payAssetInFull(asset.id),
                  onSettled: () => Navigator.pop(sheetContext),
                ),
              ),
            const SizedBox(height: 8),
            SizedBox(width: double.infinity, child: OutlinedButton.icon(onPressed: () {
              controller.sellAsset(asset.id);
              Navigator.pop(sheetContext);
              showMessage(context, asset.paymentPlan == PaymentPlan.rent ? 'Tenancy ended.' : appStrings(context).soldOutstandingFinanceWasSettled(translate(context, (asset.name).toString())));
            }, icon: Icon(asset.paymentPlan == PaymentPlan.rent ? Icons.exit_to_app_rounded : Icons.sell_rounded), label: Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: AppText(asset.paymentPlan == PaymentPlan.rent ? 'End tenancy' : 'Sell asset')))),
          ]),
        ),
      ),
    );
  }
}

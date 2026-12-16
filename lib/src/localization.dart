import 'package:flutter/material.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/generated/legacy_messages.dart';
import 'models.dart';

export '../l10n/generated/app_localizations.dart';

AppLocalizations appStrings(BuildContext context) =>
    AppLocalizations.of(context) ??
    lookupAppLocalizations(Localizations.localeOf(context));

/// Exact compatibility lookup for saved English catalogue, quest and event
/// text. New UI messages should use generated appStrings(context) accessors.
String translate(BuildContext context, String source) =>
    translateSavedText(appStrings(context), source);

String cabinName(AppLocalizations s, Cabin cabin) => switch (cabin) {
  Cabin.economy => s.airEconomy,
  Cabin.business => s.airBusiness,
  Cabin.first => s.airFirst,
};

String purchaseTitle(BuildContext context, PurchaseLine line) {
  final trip = ReturnFlight.lookup(line.itemId);
  if (trip == null) return translate(context, line.name);
  final s = appStrings(context);
  return '${s.airReturn} · KUL ↔ ${trip.route.destination} · ${cabinName(s, trip.cabin)}';
}

String incomeSourceText(BuildContext context, int? surveyYear) {
  final strings = appStrings(context);
  return surveyYear == null
      ? strings.incomeUsesDOSM2022ClassRangesAs
      : strings.incomeIsSampledFromDOSMGrossMonthly(surveyYear.toString());
}

String pricingText(BuildContext context, String? month) => appStrings(context)
    .dOSMCPIBasePricesSep2026((month ?? '2026-09-01').substring(0, 7));

String tierChangeText(
    BuildContext context, HouseholdTier previousTier, PlayerState player) {
  final strings = appStrings(context);
  return player.tier.rank > previousTier.rank
      ? strings.promotedToAfter3StrongMonths(player.tier.label)
      : strings.movedToRebuildYourSafetyBuffer(player.tier.label);
}

/// A const-friendly text widget that also handles saved quest/event/catalogue
/// text. Each instance follows the locale, including in dialogs and routes.
class AppText extends StatelessWidget {
  const AppText(this.data,
      {super.key,
      this.style,
      this.textAlign,
      this.maxLines,
      this.overflow,
      this.softWrap,
      this.semanticsLabel});
  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) => Text(
        translate(context, data),
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        softWrap: softWrap,
        semanticsLabel:
            semanticsLabel == null ? null : translate(context, semanticsLabel!),
      );
}

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key, required this.onSelected});
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => PopupMenuButton<String>(
        tooltip: appStrings(context).language,
        icon: const Icon(Icons.translate_rounded),
        onSelected: onSelected,
        itemBuilder: (context) => [
          CheckedPopupMenuItem(
              value: 'en',
              checked: Localizations.localeOf(context).languageCode == 'en',
              child: const Text('English')),
          CheckedPopupMenuItem(
              value: 'ms',
              checked: Localizations.localeOf(context).languageCode == 'ms',
              child: const Text('Bahasa Melayu')),
        ],
      );
}

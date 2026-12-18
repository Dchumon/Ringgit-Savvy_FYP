import 'dart:ui' show Locale;
import 'localization.dart';

enum GlossaryTerm {
  ptptn,
  epf,
  tier,
  scholarship,
  employer,
  instalment,
  interest,
  buffer,
  shortfall,
  deficit,
  budget,
  wellbeing,
  sst,
  pcb,
  socso,
  eis,
  insurance,
}

class GlossaryEntry {
  const GlossaryEntry(
      this.term, this.title, this.meaning, this.game, this.aliases,
      [this.keywords = '']);
  final GlossaryTerm term;
  final String title, meaning, game, aliases, keywords;
  bool matches(String query) => '$title $meaning $game $aliases $keywords'
      .toLowerCase()
      .contains(query.trim().toLowerCase());
}

List<GlossaryEntry> glossaryEntries(AppLocalizations s) {
  // Search the title in both languages, plus common acronyms and synonyms.
  final other =
      lookupAppLocalizations(Locale(s.localeName == 'ms' ? 'en' : 'ms'));
  return [
    GlossaryEntry(GlossaryTerm.ptptn, s.glossaryPtptnTitle,
        s.glossaryPtptnMeaning, s.glossaryPtptnGame, other.glossaryPtptnTitle),
    GlossaryEntry(GlossaryTerm.epf, s.glossaryEpfTitle, s.glossaryEpfMeaning,
        s.glossaryEpfGame, other.glossaryEpfTitle),
    GlossaryEntry(GlossaryTerm.tier, s.glossaryTierTitle, s.glossaryTierMeaning,
        s.glossaryTierGame, other.glossaryTierTitle),
    GlossaryEntry(
        GlossaryTerm.scholarship,
        s.glossaryScholarshipTitle,
        s.glossaryScholarshipMeaning,
        s.glossaryScholarshipGame,
        other.glossaryScholarshipTitle),
    GlossaryEntry(
        GlossaryTerm.employer,
        s.glossaryEmployerTitle,
        s.glossaryEmployerMeaning,
        s.glossaryEmployerGame,
        other.glossaryEmployerTitle),
    GlossaryEntry(
        GlossaryTerm.instalment,
        s.glossaryInstalmentTitle,
        s.glossaryInstalmentMeaning,
        s.glossaryInstalmentGame,
        other.glossaryInstalmentTitle),
    GlossaryEntry(
        GlossaryTerm.interest,
        s.glossaryInterestTitle,
        s.glossaryInterestMeaning,
        s.glossaryInterestGame,
        other.glossaryInterestTitle),
    GlossaryEntry(
        GlossaryTerm.buffer,
        s.glossaryBufferTitle,
        s.glossaryBufferMeaning,
        s.glossaryBufferGame,
        other.glossaryBufferTitle),
    GlossaryEntry(GlossaryTerm.shortfall, s.shortfallTitle, s.shortfallMeaning,
        s.shortfallGame, other.shortfallTitle, 'shortfall kekurangan bulanan'),
    GlossaryEntry(GlossaryTerm.deficit, s.deficitTitle, s.deficitMeaning,
        s.deficitGame, other.deficitTitle, 'negative net baki negatif'),
    GlossaryEntry(
        GlossaryTerm.budget,
        s.glossaryBudgetTitle,
        s.glossaryBudgetMeaning,
        s.glossaryBudgetGame,
        other.glossaryBudgetTitle),
    GlossaryEntry(
        GlossaryTerm.wellbeing,
        s.glossaryWellbeingTitle,
        s.glossaryWellbeingMeaning,
        s.glossaryWellbeingGame,
        other.glossaryWellbeingTitle),
    GlossaryEntry(
        GlossaryTerm.sst,
        s.glossSstTitle,
        s.glossSstMeaning,
        s.glossSstGame,
        other.glossSstTitle,
        'sst sales and service tax cukai jualan caj perkhidmatan'),
    GlossaryEntry(
        GlossaryTerm.pcb,
        s.glossPcbTitle,
        s.glossPcbMeaning,
        s.glossPcbGame,
        other.glossPcbTitle,
        'mtd income tax pcb potongan cukai bulanan'),
    GlossaryEntry(
        GlossaryTerm.socso,
        s.glossSocsoTitle,
        s.glossSocsoMeaning,
        s.glossSocsoGame,
        other.glossSocsoTitle,
        'socso perkeso social security organisation pertubuhan keselamatan sosial'),
    GlossaryEntry(GlossaryTerm.eis, s.glossEisTitle, s.glossEisMeaning,
        s.glossEisGame, other.glossEisTitle, 'eis sip unemployment job loss'),
    GlossaryEntry(
        GlossaryTerm.insurance,
        s.glossInsuranceTitle,
        s.glossInsuranceMeaning,
        s.glossInsuranceGame,
        other.glossInsuranceTitle,
        'medical vehicle insurance cover claim policy premium perubatan kenderaan tuntutan polisi'),
  ];
}

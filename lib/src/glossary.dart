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
  budget,
  wellbeing
}

class GlossaryEntry {
  const GlossaryEntry(
      this.term, this.title, this.meaning, this.game, this.aliases);
  final GlossaryTerm term;
  final String title, meaning, game, aliases;
  bool matches(String query) => '$title $meaning $game $aliases'
      .toLowerCase()
      .contains(query.trim().toLowerCase());
}

List<GlossaryEntry> glossaryEntries(AppLocalizations s) => [
      GlossaryEntry(GlossaryTerm.ptptn, s.glossaryPtptnTitle,
          s.glossaryPtptnMeaning, s.glossaryPtptnGame, 'PTPTN PTPTN'),
      GlossaryEntry(GlossaryTerm.epf, s.glossaryEpfTitle, s.glossaryEpfMeaning,
          s.glossaryEpfGame, 'KWSP / EPF KWSP / EPF'),
      GlossaryEntry(
          GlossaryTerm.tier,
          s.glossaryTierTitle,
          s.glossaryTierMeaning,
          s.glossaryTierGame,
          'B40 / M40 / T20 B40 / M40 / T20'),
      GlossaryEntry(
          GlossaryTerm.scholarship,
          s.glossaryScholarshipTitle,
          s.glossaryScholarshipMeaning,
          s.glossaryScholarshipGame,
          'Scholarship Biasiswa'),
      GlossaryEntry(
          GlossaryTerm.employer,
          s.glossaryEmployerTitle,
          s.glossaryEmployerMeaning,
          s.glossaryEmployerGame,
          'Employer sponsorship / reimbursement Tajaan / pembayaran balik majikan'),
      GlossaryEntry(
          GlossaryTerm.instalment,
          s.glossaryInstalmentTitle,
          s.glossaryInstalmentMeaning,
          s.glossaryInstalmentGame,
          'Instalment Ansuran'),
      GlossaryEntry(
          GlossaryTerm.interest,
          s.glossaryInterestTitle,
          s.glossaryInterestMeaning,
          s.glossaryInterestGame,
          'Interest / profit rate Kadar faedah / keuntungan'),
      GlossaryEntry(
          GlossaryTerm.buffer,
          s.glossaryBufferTitle,
          s.glossaryBufferMeaning,
          s.glossaryBufferGame,
          'Emergency fund Dana kecemasan'),
      GlossaryEntry(
          GlossaryTerm.budget,
          s.glossaryBudgetTitle,
          s.glossaryBudgetMeaning,
          s.glossaryBudgetGame,
          'Budget Score Skor Bajet'),
      GlossaryEntry(
          GlossaryTerm.wellbeing,
          s.glossaryWellbeingTitle,
          s.glossaryWellbeingMeaning,
          s.glossaryWellbeingGame,
          'Household wellbeing Kesejahteraan isi rumah'),
    ];

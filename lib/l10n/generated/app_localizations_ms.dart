// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get setupCharacter => 'Cipta watak anda';

  @override
  String get setupBadge => 'Disyorkan';

  @override
  String get setupLower => 'Pendapatan rendah';

  @override
  String get setupMiddle => 'Pendapatan sederhana';

  @override
  String get setupHigher => 'Pendapatan tinggi';

  @override
  String get setupPayNote => 'Gaji anda bergantung pada pekerjaan anda.';

  @override
  String get setupPolish => 'Persediaan isi rumah';

  @override
  String get setupRelease =>
      'Pilih cara bermula, tetapkan avatar dan umur bersama dalam mod tersuai dan ubah pilihan semasa semakan.';

  @override
  String get youthRules =>
      'Ikut had elaun (30). Simpan 20% untuk sehingga 25 mata. Jawab latihan Kedai (25). Selesaikan dua misi pembelajaran lain (10 setiap satu).';

  @override
  String get youthDecision => 'Keputusan Kedai';

  @override
  String get youthLearn => 'Misi pembelajaran';

  @override
  String get youthSave => 'Simpanan';

  @override
  String get insightsTitle => 'Panduan kewangan';

  @override
  String get insightsRecovered =>
      'Anda kembali mencatat lebihan selepas kekurangan bulan lalu.';

  @override
  String get insightsRun =>
      'Tiga bulan berturut-turut mengalami defisit. Semak kos berulang sebelum menambah bil.';

  @override
  String get insightsNeeds =>
      'Sebahagian keperluan asas belum dipenuhi. Asingkan wang untuknya sebelum pembelian pilihan.';

  @override
  String get insightsLesson =>
      'Cuba latihan Kedai bulan depan. Anda boleh memperoleh mata keputusan tanpa membeli apa-apa.';

  @override
  String get insightsFlat =>
      'Pendapatan dan perbelanjaan seimbang. Cuba sediakan sedikit wang untuk kecemasan.';

  @override
  String insightsDebt(String value) {
    return 'Bayaran pinjaman menggunakan $value% pendapatan tersedia. Semak pelan bulanan sebelum meminjam lagi.';
  }

  @override
  String insightsDining(String value) {
    return 'Makan di luar menggunakan $value% pendapatan tersedia. Bandingkan harga makanan termasuk caj.';
  }

  @override
  String insightsSaved(String value) {
    return 'Anda menyimpan $value% pendapatan tersedia bulan ini.';
  }

  @override
  String insightsGap(String value) {
    return 'Kekurangan bulan ini ialah $value. Semak perbelanjaan terbesar sebelum bulan depan.';
  }

  @override
  String get insightsRelease => 'Bajet pelajar dan maklum balas bulanan';

  @override
  String get insightsReleaseBody =>
      'Sebelum umur 18 tahun, kumpul mata Skor Bajet melalui latihan Kedai dan misi pembelajaran. Semak petua peribadi setiap akhir bulan.';

  @override
  String get headphonesLessonTitle => 'Simpan untuk fon kepala';

  @override
  String get headphonesQuestion =>
      'Anda perlukan RM150 untuk fon kepala dalam tiga bulan. Berapa perlu disimpan setiap bulan?';

  @override
  String get headphonesAnswer => 'Tiga simpanan RM50 menjadi RM150.';

  @override
  String get repairLessonTitle => 'Baiki atau ganti?';

  @override
  String get repairQuestion =>
      'Baik pulih RM90 dan telefon ganti RM360 boleh digunakan selama setahun. Mana lebih murah?';

  @override
  String get repairAnswer =>
      'Pembaikan menjimatkan RM270 bagi tempoh penggunaan yang sama.';

  @override
  String get tripLessonTitle => 'Lawatan sekolah mengejut';

  @override
  String get tripQuestion =>
      'Baki anda RM80. Lawatan sekolah berharga RM35 dan makan tengah hari RM25. Berapa lagi boleh dibelanjakan?';

  @override
  String get tripAnswer =>
      'Asingkan kedua-dua kos dahulu. RM80 tolak RM60 berbaki RM20.';

  @override
  String get weeklyLessonTitle => 'Rancang empat minggu';

  @override
  String get weeklyQuestion =>
      'Daripada RM100, simpan RM20 dahulu. Apakah had mingguan untuk empat minggu?';

  @override
  String get weeklyAnswer =>
      'Bahagikan baki RM80 dengan empat untuk mendapat RM20 seminggu.';

  @override
  String get bankService => 'Perkhidmatan bank';

  @override
  String get bankSave => 'Akaun simpanan';

  @override
  String get bankDeposit => 'Simpan';

  @override
  String get bankWithdraw => 'Keluarkan';

  @override
  String get bankInterest => 'Faedah simpanan';

  @override
  String bankCovered(String amount) {
    return 'Simpanan menampung kekurangan sebanyak $amount.';
  }

  @override
  String get bankRules =>
      'Simulasi 2% setahun. Setiap bulan, simpanan mendapat 2% ÷ 12 sebelum kekurangan ditampung secara automatik. Pindahan percuma.';

  @override
  String get bankAmount => 'Amaun (RM)';

  @override
  String get bankMinimum => 'Simpanan minimum RM 10';

  @override
  String get bankLimit => 'Masukkan amaun yang sah dalam had baki tersedia.';

  @override
  String bankDone(String amount) {
    return 'Berjaya memindahkan $amount';
  }

  @override
  String get bankAfter => 'Simpanan selepas pindahan';

  @override
  String get bankCash => 'Baki belanja';

  @override
  String get bankExpected => 'Faedah akhir bulan';

  @override
  String get bankLoans => 'Bandingkan tawaran, semak ansuran atau bayar awal.';

  @override
  String get bankRelease => 'Bank Seri Makmur';

  @override
  String get bankNew =>
      'Kunjungi bank di Jalan Beli-belah untuk mengurus simpanan dan pinjaman.';

  @override
  String get bankAtm => 'ATM simpanan';

  @override
  String get bankRetry => 'Baki berubah. Semak amaun dan cuba lagi.';

  @override
  String get centreTitle => 'Pusat Bantuan';

  @override
  String get centreWelcome => 'Bulan pertama anda';

  @override
  String get centreIntro =>
      'Cuba satu bulan latihan atau cari istilah kewangan.';

  @override
  String get centreStart => 'Panduan ringkas';

  @override
  String get centreExplore => 'Terokai ciri permainan';

  @override
  String get centreFaq => 'Soalan lazim';

  @override
  String get centrePlan => 'Rancang bulan anda';

  @override
  String get centrePlanTip =>
      'Tekan baki di laman utama untuk melihat baki selepas bil.';

  @override
  String get centreBuy => 'Buat pembelian';

  @override
  String get centreBuyTip =>
      'Semak sasaran keperluan asas di Perbelanjaan sebelum membeli barangan tambahan.';

  @override
  String get centreQuest => 'Selesaikan misi';

  @override
  String get centreQuestTip =>
      'Buka Misi untuk melihat sasaran. Cuba bandingkan harga untuk mendapat XP.';

  @override
  String get centreEnd => 'Tamatkan bulan';

  @override
  String get centreEndTip =>
      'Bayar bil utiliti jika ada, kemudian tamatkan bulan di laman utama. Bandingkan kos pilihan peristiwa.';

  @override
  String get centreScore => 'Semak skor anda';

  @override
  String get centreScoreTip =>
      'Semak ringkasan untuk sasaran yang terlepas dan petua bulan depan.';

  @override
  String get centreGrow => 'Naik tahap';

  @override
  String get centreGrowTip =>
      'Setiap 500 XP menaikkan satu tahap. Tekan tahap di laman utama untuk melihat kemajuan.';

  @override
  String get centreBank => 'Perbankan dan pinjaman';

  @override
  String get centreBankTip =>
      'Buka Bank Seri Makmur di Kedai untuk menyimpan atau mengeluarkan wang. Mulai umur 18 tahun, bandingkan pinjaman peribadi di situ. Hanya satu pinjaman boleh aktif. Bayaran bermula bulan depan.';

  @override
  String get centreStudy => 'Pendidikan dan PTPTN';

  @override
  String get centreStudyTip =>
      'Buka Pendidikan di laman utama untuk membandingkan kursus, yuran dan pembiayaan. Ijazah memerlukan Asasi, A-Levels atau diploma. PTPTN mesti dibayar balik walaupun anda berhenti belajar.';

  @override
  String get centreWork => 'Kerjaya dan kenaikan pangkat';

  @override
  String get centreWorkTip =>
      'Buka Kerjaya di laman utama untuk membandingkan pekerjaan. Gaji kekal sehingga anda bertukar kerja atau menerima kenaikan pangkat. Semak gaji baharu dahulu.';

  @override
  String get centreHealth => 'Kesejahteraan isi rumah';

  @override
  String get centreHealthTip =>
      'Tekan meter kesejahteraan di laman utama. Tekanan yang lebih rendah lebih baik. Kekurangan wang boleh meningkatkan Tekanan. Tekanan tinggi yang berterusan boleh mengurangkan Kesihatan dan Kegembiraan.';

  @override
  String get centreHomes => 'Perumahan dan kenderaan';

  @override
  String get centreHomesTip =>
      'Mulai umur 18 tahun, bandingkan sewa, bayaran penuh dan ansuran di Kedai. Semak bayaran bulanan di Aset. Rumah sewa atau milik sendiri melibatkan bil utiliti.';

  @override
  String get centreCover => 'Insurans';

  @override
  String get centreCoverTip =>
      'Pilih perlindungan di Aset sebelum menamatkan bulan. Perlindungan perubatan membantu menampung lawatan klinik tidak dijangka dan perlindungan kenderaan membantu apabila kereta rosak. Premium dikenakan walaupun tiada tuntutan.';

  @override
  String get centreTravel => 'Perjalanan dan lapangan terbang';

  @override
  String get centreTravelTip =>
      'Mulai umur 18 tahun, kunjungi Lapangan Terbang Seri Bayu di Kedai. Bandingkan destinasi dan tambang kabin. Untuk menukar satu-satunya perjalanan pergi balik bulan ini, batalkan tempahan di Perbelanjaan dahulu.';

  @override
  String get centreReset => 'Muflis dan mula semula';

  @override
  String get centreResetTip =>
      'Semak keputusan akhir dan sejarah perbelanjaan. Mula semula meminta pengesahan sebelum memadam kemajuan isi rumah ini. Isi rumah lain kekal disimpan.';

  @override
  String get centreWhy => 'Mengapa Skor Bajet saya menurun?';

  @override
  String get centreWhyTip =>
      'Semak kekurangan barangan dapur, penjagaan kesihatan dan utiliti di Perbelanjaan. Jika satu sasaran wajib tidak tercapai, skor kekal di bawah 80. Defisit juga boleh menurunkan skor.';

  @override
  String get centreFired => 'Mengapa saya kehilangan kerja?';

  @override
  String get centreFiredTip =>
      'Tiga Skor Bajet berturut-turut di bawah 35 mencetuskan amaran. Kali keempat menyebabkan kehilangan kerja. Mohon semula di laman utama.';

  @override
  String get centreCombine => 'Bolehkah saya belajar sambil bekerja?';

  @override
  String get centreCombineTip =>
      'Ya. Belajar sambil bekerja menambah 2 mata Tekanan sebulan. Kerja sepenuh masa bersama kerja kedua menambah 4 mata. Anda boleh menggabungkan sehingga dua komitmen.';

  @override
  String get centreEmpty => 'Apa berlaku jika wang saya habis?';

  @override
  String get centreEmptyTip =>
      'Pada akhir bulan, simpanan digunakan secara automatik untuk menampung baki belanja negatif. Baki RM 0 masih selamat. Jika baki masih negatif selepas simpanan digunakan, permainan tamat.';

  @override
  String get centreInterest => 'Bagaimanakah faedah simpanan dikira?';

  @override
  String get centreInterestTip =>
      'Permainan mengkreditkan faedah 2% setahun dibahagi 12 setiap bulan. RM 600 menghasilkan RM 1 pada bulan pertama. Jika dibiarkan dalam simpanan, pengiraan seterusnya menggunakan RM 601.';

  @override
  String get centreData => 'Kumpulan isi rumah dan sumber data';

  @override
  String get centreRelease =>
      'Ulang tutorial, ikuti enam langkah dan cari jawapan mengikut topik.';

  @override
  String get releaseTitle => 'Apa yang baharu';

  @override
  String get releaseLatest => 'Terkini';

  @override
  String get releaseVersion => 'Versi';

  @override
  String get releaseDate => '17 Disember 2026';

  @override
  String get releaseAll => 'Lihat semua kemas kini';

  @override
  String get releaseDismiss => 'Faham';

  @override
  String get releaseOlder => 'Kemas kini terdahulu';

  @override
  String get archiveMoney => 'Makanan, slip gaji dan insurans';

  @override
  String get archiveHousehold => 'Tetapan isi rumah dan bajet';

  @override
  String get archiveHome => 'Paparan utama dan avatar';

  @override
  String get archiveTown => 'Kedai dan peristiwa hidup';

  @override
  String get releaseArchive => 'Arkib kemas kini';

  @override
  String get releaseRecent => 'Kemas kini terkini';

  @override
  String get releaseStability => 'Simpanan awan dan susun atur skrin';

  @override
  String get releaseStabilityBody =>
      'Permainan memberi amaran jika sesi lain mempunyai simpanan lebih baharu. Skor di Laman Utama muat pada skrin kecil. Perbelanjaan dan sejarah lebih mudah dibaca pada komputer.';

  @override
  String get releaseLessons => 'Keputusan kewangan harian';

  @override
  String get releaseLessonsBody =>
      'Cuba insurans dalam tutorial. Misi baharu membolehkan anda membandingkan bil restoran, membaca slip gaji dan mengira bahagian bil klinik yang perlu dibayar.';

  @override
  String get releaseCover => 'Insurans pilihan';

  @override
  String get releaseCoverBody =>
      'Bandingkan bajet dengan dan tanpa perlindungan perubatan atau kenderaan di Aset. Premium dikenakan setiap bulan walaupun tiada tuntutan.';

  @override
  String get releasePayslipBody =>
      'Ketik pendapatan di Laman Utama untuk melihat potongan gaji. Bajet dan misi simpanan menggunakan gaji bersih.';

  @override
  String get releaseDining => 'Restoran dan resit';

  @override
  String get releaseDiningBody =>
      'Bandingkan harga akhir di Warung Sudut Kita, Ayam Express dan Dapur Seri. Resit menunjukkan caj perkhidmatan dan cukai perkhidmatan secara berasingan jika dikenakan.';

  @override
  String get releasePerformance => 'Paparan lebih lancar';

  @override
  String get releasePerformanceBody =>
      'Laman Utama memaparkan jalan dan langit bergerak secara berasingan. Bakul memuatkan gambar produk yang lebih kecil.';

  @override
  String get releaseSetup => 'Semakan isi rumah';

  @override
  String get releaseSetupBody =>
      'Semak pendapatan, kos keperluan, yuran dan baki bulan pertama sebelum bermula. Tukar avatar tanpa menjana semula isi rumah.';

  @override
  String get releaseBudget => 'Skor Bajet dan Tekanan';

  @override
  String get releaseBudgetBody =>
      'Penuhi semua keperluan asas untuk mendapat skor 80 atau lebih. Keperluan yang tidak dipenuhi atau defisit bulanan meningkatkan Tekanan.';

  @override
  String get releaseMood => 'Ekspresi avatar';

  @override
  String get releaseMoodBody =>
      'Avatar anda bertindak balas terhadap kesejahteraan isi rumah. Ketik meter di Laman Utama untuk melihat emosi semasa dan petua.';

  @override
  String get releaseScene => 'Rumah dan kereta anda';

  @override
  String get releaseSceneBody =>
      'Lihat rumah semasa dan kereta terbaharu di Laman Utama. Pilih suasana siang, senja atau malam.';

  @override
  String get releaseShops => 'Deretan kedai dan pembayaran';

  @override
  String get releaseShopsBody =>
      'Terokai kedai bercirikan Malaysia, bandingkan dua produk dan cuba pilihan beras atau beg sekolah yang lebih murah sebelum membayar.';

  @override
  String get releaseChoices => 'Membeli-belah dan peristiwa hidup';

  @override
  String get releaseChoicesBody =>
      'Kunjungi Bengkel Maju, Kedai Kitar dan Ria Arena. Semak kesan pilihan seperti menangguhkan pembaikan terhadap bajet bulan hadapan.';

  @override
  String get releaseQuests => 'Misi dan pencapaian';

  @override
  String get releaseQuestsBody =>
      'Selesaikan lima misi berbeza setiap bulan dan dapatkan XP bonus untuk lapan pencapaian. Ulang bulan latihan untuk membandingkan keputusan anda.';

  @override
  String get releaseNew => 'Ciri baharu';

  @override
  String get releaseDesign => 'Antara muka';

  @override
  String get releaseBalance => 'Keseimbangan permainan';

  @override
  String get releaseFix => 'Pembaikan';

  @override
  String get releaseHistory => 'Sejarah kemas kini';

  @override
  String get releaseHistoryBody =>
      'Baca semula nota kemas kini di Tetapan pada bila-bila masa.';

  @override
  String get releaseStudy => 'Belajar selepas kehilangan kerja';

  @override
  String get releaseStudyBody =>
      'Mulakan atau sambung pengajian sambil mencari kerja.';

  @override
  String get releaseAirport => 'Lapangan Terbang Seri Bayu';

  @override
  String get releaseAirportBody =>
      'Bandingkan tambang pergi balik untuk tiga kelas kabin.';

  @override
  String get releaseLoans => 'Paparan pinjaman';

  @override
  String get releaseLoansBody =>
      'Semak bayaran bulan ini dan pantau kemajuan bayaran balik.';

  @override
  String get releaseStress =>
      'Belajar sahaja tidak menambah tekanan. Bekerja sambil belajar menambah 2 mata tekanan sebulan.';

  @override
  String get releasePaths => 'Pendidikan dan kerjaya';

  @override
  String get releasePathsBody =>
      'Bandingkan yuran mengikut bidang dan lihat jawatan yang sesuai dengan kelayakan anda.';

  @override
  String get releasePrices => 'Cabaran harga';

  @override
  String get releasePricesBody =>
      'Bandingkan kos harian dalam misi yang berubah setiap bulan.';

  @override
  String get airTitle => 'Lapangan Terbang Seri Bayu';

  @override
  String get airService => 'Perkhidmatan · Penerbangan';

  @override
  String get airHero => 'Ke mana pula?';

  @override
  String get airFrom => 'Penerbangan pergi balik dari Kuala Lumpur';

  @override
  String get airWhere => 'Pilih destinasi';

  @override
  String get airSeat => 'Pilih kelas kabin';

  @override
  String get airUnit => 'Tambang pergi balik seorang';

  @override
  String get airPeople => 'Penumpang';

  @override
  String get airEconomy => 'Ekonomi';

  @override
  String get airBusiness => 'Perniagaan';

  @override
  String get airFirst => 'Kelas Pertama';

  @override
  String get airBag => 'Bagasi kabin 7 kg';

  @override
  String get airLeg => 'Ruang kaki tambahan';

  @override
  String get airSuite => 'Suite peribadi';

  @override
  String get airTrip => 'Perjalanan anda';

  @override
  String get airReturn => 'Pergi balik';

  @override
  String get airAvailable => 'Selepas bil dan keperluan asas';

  @override
  String get airCost => 'Kos penerbangan';

  @override
  String get airRemaining => 'Baki bulan ini';

  @override
  String get airShort => 'Kekurangan bulan ini';

  @override
  String get airReview => 'Semak penerbangan';

  @override
  String get airBook => 'Sahkan tempahan';

  @override
  String get airBack => 'Tukar penerbangan';

  @override
  String get airDebit => 'Baki bank selepas tempahan';

  @override
  String get airBudget =>
      'Anggaran sebelum kejadian luar jangka. Barangan dalam bakul yang belum dibayar tidak termasuk.';

  @override
  String get airTiming => 'Pada akhir bulan';

  @override
  String get airWarning =>
      'Baki selepas keperluan asas tidak mencukupi untuk perjalanan ini. Defisit boleh meningkatkan Stres.';

  @override
  String get airNoCash => 'Baki bank tidak mencukupi untuk bayaran ini.';

  @override
  String get airSuccess => 'Perjalanan ditempah';

  @override
  String get airRefund =>
      'Anda boleh membuang tiket dalam Perbelanjaan sebelum akhir bulan.';

  @override
  String get airLimit =>
      'Satu perjalanan pergi balik sebulan. Buang tempahan semasa dalam Perbelanjaan untuk menukarnya.';

  @override
  String get airAge => 'Tempahan penerbangan dibuka pada umur 18 tahun.';

  @override
  String get airChanged =>
      'Pelan bulanan anda berubah. Sila semak tambang semula.';

  @override
  String get airCompareTitle => 'Bandingkan tambang pergi balik';

  @override
  String get airCompareDesc =>
      'Semak penerbangan ke dua destinasi berbeza di Lapangan Terbang Seri Bayu. Tempahan tidak diperlukan.';

  @override
  String get airBudgetTitle => 'Sediakan baki untuk perjalanan';

  @override
  String get airBudgetDesc =>
      'Pilih tambang pergi balik yang meninggalkan wang mencukupi untuk makanan dan pengangkutan tempatan.';

  @override
  String get airQuiz =>
      'Anda ada RM 800 untuk perjalanan dan perlu RM 180 untuk makanan dan pengangkutan tempatan. Tambang pergi balik mana yang sesuai?';

  @override
  String get airWhy =>
      'Anda boleh membelanjakan sehingga RM 620 untuk penerbangan. Tambang RM 240 meninggalkan RM 380 selepas makanan dan pengangkutan.';

  @override
  String get airOpen => 'Buka lapangan terbang';

  @override
  String get airDone => 'Kembali ke Kedai';

  @override
  String get airWallet => 'Baki bank';

  @override
  String get airManage => 'Lihat tiket';

  @override
  String get airOne => '1 penumpang';

  @override
  String airCount(int count) {
    return '$count penumpang';
  }

  @override
  String get airFlight => 'Penerbangan';

  @override
  String get airReviewOnly =>
      'Bandingkan tambang secara percuma. Bayar hanya selepas pengesahan.';

  @override
  String get studySeeking =>
      'Anda boleh belajar sambil mencari kerja. Rancang bayaran yuran tanpa gaji atau elaun pelajar. Anda boleh memilih kerja sambilan di Kerjaya.';

  @override
  String get studyEmployerLocked =>
      'Bantuan majikan memerlukan kerja sepenuh masa semasa pendaftaran.';

  @override
  String get studySelfPay =>
      'Tiada pembiayaan untuk kursus ini tanpa bantuan majikan.';

  @override
  String get studyShiftsOnly =>
      'Anda masih menerima gaji sambilan tanpa elaun pelajar.';

  @override
  String get studySeekingStress =>
      'Belajar sahaja tidak menambah tekanan. Bekerja sambil belajar menambah 2 mata tekanan sebulan.';

  @override
  String get studyJobLimit =>
      'Tangguhkan pengajian atau berhenti kerja sambilan sebelum memohon kerja sepenuh masa.';

  @override
  String get studyPlanTitle => 'Rancang pengajian';

  @override
  String get studyChoose => 'Pilih program anda';

  @override
  String get studyEntry => 'Syarat kemasukan';

  @override
  String get studyFundingTitle => 'Bagaimana anda akan membayar?';

  @override
  String get studyToFunding => 'Pilih pembiayaan';

  @override
  String get studyOther => 'Pilihan pembiayaan lain';

  @override
  String get studyUnavailable => 'Pembiayaan tidak tersedia';

  @override
  String get studyFullFee => 'Yuran bulanan';

  @override
  String get studyDue => 'Bayaran pertama';

  @override
  String get studyNoSupport => 'Tanpa pembiayaan';

  @override
  String get studyRefund => 'Bayaran balik bulan depan';

  @override
  String get studyEmployer => 'Majikan bayar';

  @override
  String get studySavings => 'Daripada KWSP';

  @override
  String get studyOptional => 'Semua permohonan adalah pilihan.';

  @override
  String get studyWork => 'Gaji kekal';

  @override
  String get studyLoanNote => 'PTPTN menambah hutang anda.';

  @override
  String get priceQuestbreakfast => 'Sarapan mengikut bajet';

  @override
  String get priceHintbreakfast =>
      'Bandingkan harga nasi lemak dengan roti canai.';

  @override
  String get priceQuestfares => 'Tambang paling murah';

  @override
  String get priceHintfares =>
      'Bandingkan dua tambang bas, kereta api atau e-panggilan.';

  @override
  String get priceQuestdrinks => 'Minuman lebih berbaloi';

  @override
  String get priceHintdrinks =>
      'Bandingkan harga dua minuman antara teh tarik, teh boba dan teh lemon.';

  @override
  String get priceQuesthealth => 'Penjagaan kesihatan mampu milik';

  @override
  String get priceHinthealth =>
      'Bandingkan harga kit pertolongan cemas dengan termometer.';

  @override
  String get priceQuestdining => 'Pilihan restoran';

  @override
  String get priceHintdining =>
      'Bandingkan harga akhir burger ayam dengan cop ayam di dua restoran.';

  @override
  String get priceQuestessentials => 'Keperluan rumah';

  @override
  String get priceHintessentials =>
      'Semak harga syampu dan sabun mandi cecair.';

  @override
  String get priceQuestsnacks => 'Bijak memilih snek';

  @override
  String get priceHintsnacks =>
      'Bandingkan harga kuih dengan buah potong dalam cawan.';

  @override
  String get priceQuestdigital => 'Langganan digital';

  @override
  String get priceHintdigital =>
      'Bandingkan dua pas untuk muzik, video atau buku digital.';

  @override
  String get priceQuestmeals => 'Masak atau makan di luar';

  @override
  String get priceHintmeals =>
      'Bandingkan harga sepuluh biji telur dengan sandwic siap dimakan.';

  @override
  String get pathDiploma => 'Diploma';

  @override
  String get pathDegree => 'Ijazah';

  @override
  String get pathWork => 'Kerja';

  @override
  String get pathEarning => 'Mula bekerja';

  @override
  String get pathTotal => 'Jumlah yuran';

  @override
  String get pathMonthly => 'Yuran bulanan';

  @override
  String pathOdds(int percent) {
    return 'Peluang $percent%';
  }

  @override
  String get pathSupport => 'Menampung baki yuran';

  @override
  String get pathAward => 'Menampung separuh yuran';

  @override
  String get pathLoan => 'Pinjam sehingga had pinjaman';

  @override
  String get pathLoanNote =>
      'Bayar balik sehingga RM150 sebulan apabila mula bekerja.';

  @override
  String get pathRules => 'Keputusan pembiayaan dibuat semasa pendaftaran.';

  @override
  String get pathBudget => 'Bulan pertama anda';

  @override
  String get pathAllowance => 'Elaun sara hidup';

  @override
  String get pathShifts => 'Gaji sambilan selepas potongan';

  @override
  String get pathTuition => 'Yuran yang anda bayar';

  @override
  String get pathLoanDraw => 'Tambahan hutang PTPTN';

  @override
  String get pathBalance => 'Baki selepas yuran';

  @override
  String get pathShort => 'Kekurangan untuk yuran';

  @override
  String get pathConditional => 'Jika semua permohonan diluluskan';

  @override
  String get pathWithout => 'Baki tanpa pembiayaan';

  @override
  String get pathBeforeLiving => 'Sebelum kos sara hidup';

  @override
  String get pathEnrol => 'Daftar sekarang';

  @override
  String get pathJobHint =>
      'Pilih kerjaya sepenuh masa atau mula dengan kerja sambilan.';

  @override
  String get pathStudyShift => '+2 Tekanan setiap bulan';

  @override
  String get pathRemove => 'Batalkan syif';

  @override
  String get pathDetails => 'Cara pembiayaan berfungsi';

  @override
  String get eduFoundation => 'Asasi';

  @override
  String get eduALevels => 'A-Level';

  @override
  String get eduPreU => 'Prauniversiti';

  @override
  String get eduPreUShort => 'Pra-U';

  @override
  String get eduDiplomaCredit =>
      'Tempoh ijazah dalam bidang yang sama dipendekkan 12 bulan.';

  @override
  String get eduField => 'Bidang pengajian';

  @override
  String get eduBusiness => 'Perniagaan dan Kewangan';

  @override
  String get eduTech => 'Teknologi Maklumat';

  @override
  String get eduScience => 'Sains';

  @override
  String get eduEngineering => 'Kejuruteraan';

  @override
  String get eduArts => 'Seni dan Komunikasi';

  @override
  String get eduDegreeLocked =>
      'Lengkapkan Asasi, A-Level atau diploma untuk membuka laluan ijazah.';

  @override
  String get eduTransfer =>
      'Kredit 12 bulan diterima. Anda hanya membayar yuran untuk 24 bulan.';

  @override
  String get eduSwitchField => 'Bidang lain memerlukan 36 bulan penuh.';

  @override
  String get eduLegacyField =>
      'Bidang diploma tidak direkodkan. Tempoh penuh 36 bulan diperlukan.';

  @override
  String get eduALevelPrivate =>
      'Dalam permainan ini, A-Level hanya ditawarkan di institusi swasta.';

  @override
  String get eduNoPreLoan =>
      'Dalam permainan ini, hanya pelajar Asasi swasta boleh memohon PTPTN sebelum diploma atau ijazah.';

  @override
  String get eduPreWorkAid =>
      'Bantuan prauniversiti sambil bekerja terhad kepada sokongan majikan.';

  @override
  String get eduContinue => 'Sambung belajar atau mula bekerja';

  @override
  String get eduFieldSaved => 'Bidang kelayakan';

  @override
  String get eduFundingLimit => 'Had pinjaman bulanan';

  @override
  String get careerAfter => 'Selepas tamat pengajian';

  @override
  String get careerMatch => 'Bidang sepadan';

  @override
  String get careerBonus => 'Kelayakan';

  @override
  String get careerBase => 'Peluang asas diterima bekerja';

  @override
  String get careerMax => 'Dengan dua jawapan betul';

  @override
  String get careerFuture =>
      'Anggaran gaji bulanan berdasarkan pengalaman semasa. Mohon jawatan baharu untuk menukar gaji.';

  @override
  String get careerLeadRule =>
      'Laluan sarjana ke jawatan ketua memerlukan 36 bulan bergaji dalam kerjaya sepadan.';

  @override
  String get careerPre =>
      'Membuka laluan diploma dan ijazah. Belum ada bonus bidang.';

  @override
  String get careerPoints => 'Bonus pengambilan (mata peratusan)';

  @override
  String get careerRole => 'Jawatan yang layak';

  @override
  String get careerWork => 'Mula bekerja';

  @override
  String get goalQuest => 'Menabung untuk beg sekolah';

  @override
  String get annualQuest => 'Bersedia untuk bil tahunan';

  @override
  String get goalQuiz =>
      'Beg sekolah berharga RM60. Anda ada RM15 dan tiga bulan untuk menabung. Berapa perlu disimpan setiap bulan?';

  @override
  String get goalFeedback =>
      'Simpan RM15 setiap bulan selama tiga bulan untuk mencukupkan baki RM45.';

  @override
  String get annualQuiz =>
      'Bil RM360 perlu dibayar dalam enam bulan. Berapa perlu disimpan setiap bulan?';

  @override
  String get annualFeedback =>
      'Simpanan RM60 setiap bulan selama enam bulan mencukupi untuk bil RM360.';

  @override
  String get questNeedsIncome =>
      'Pendapatan bulanan diperlukan untuk sasaran simpanan ini.';

  @override
  String get pantryStocked => 'Bekalan dapur mencukupi';

  @override
  String pantryGap(String amount) {
    return 'Keperluan dapur berbaki $amount.';
  }

  @override
  String afterOuting(String amount) {
    return 'Baki selepas aktiviti dan keperluan: $amount';
  }

  @override
  String get recapHeading => 'Ringkasan bulanan';

  @override
  String get recapEssentials => 'Keperluan yang masih belum dipenuhi';

  @override
  String recapQuestCount(String done, String total) {
    return '$done daripada $total selesai';
  }

  @override
  String get streetTitle => 'Pekan beli-belah';

  @override
  String get streetProperty => 'Hartanah dan perkhidmatan';

  @override
  String get streetLeisure => 'Riadah dan gaya hidup';

  @override
  String get optionalIdea => 'Cadangan beli-belah · Pilihan';

  @override
  String get streetGroceries => 'Beli barangan dapur';

  @override
  String get streetOutings => 'Bandingkan aktiviti';

  @override
  String get streetFare => 'Bandingkan tambang';

  @override
  String get streetSchool => 'Cari keperluan sekolah';

  @override
  String get streetLunch => 'Bandingkan makan tengah hari';

  @override
  String get streetXp => 'Misi XP';

  @override
  String get streetAdded => 'XP diterima';

  @override
  String get streetCompare => 'Bandingkan harga barangan dapur';

  @override
  String get streetCompareYouth => 'Bandingkan harga makan tengah hari';

  @override
  String get streetRiceHint => 'Semak harga sekilogram bagi dua pek beras.';

  @override
  String get streetYouthHint => 'Semak dua pilihan makan tengah hari di kedai.';

  @override
  String get valueRice => 'Beras jimat';

  @override
  String get valueRiceHint => 'Pek beras jimat 5 kg untuk masakan di rumah.';

  @override
  String get householdArrangements => 'Keadaan isi rumah';

  @override
  String get householdCount => 'Bilangan ahli isi rumah';

  @override
  String get familyShelter => 'Tinggal bersama keluarga';

  @override
  String get familyShelterHint =>
      'Anda mempunyai tempat tinggal yang stabil bersama keluarga.';

  @override
  String get familyShelterOff => 'Anda perlu mencari tempat tinggal sendiri.';

  @override
  String get loanDueNow => 'Perlu dibayar pada akhir bulan';

  @override
  String get loanOutstanding => 'Jumlah baki hutang';

  @override
  String get loanBalance => 'Baki hutang';

  @override
  String get loanInstalment => 'Ansuran bulanan';

  @override
  String get loanBreakdown => 'Butiran bayaran balik';

  @override
  String get loanRepaidLabel => 'Sudah dibayar';

  @override
  String get loanClosed => 'Selesai dibayar';

  @override
  String get loanMinIncome => 'Pendapatan bulanan minimum';

  @override
  String get loanRange => 'Jumlah pinjaman';

  @override
  String get loanTerm => 'Tempoh';

  @override
  String loanYearsRange(int years) {
    return '2–$years tahun';
  }

  @override
  String get loanLowIncome => 'Pendapatan di bawah minimum';

  @override
  String get loanNoDebt => 'Tiada baki bayaran balik';

  @override
  String get loanNoStudyDue => 'Bayaran balik PTPTN ditangguhkan bulan ini.';

  @override
  String get loanDetailRate => 'Kadar rata tahunan';

  @override
  String get loanOriginal => 'Jumlah asal';

  @override
  String get loanTotalCost => 'Jumlah bayaran balik';

  @override
  String get loanHow => 'Cara pinjaman berfungsi';

  @override
  String get walkCommute =>
      'Boleh berjalan kaki atau berkongsi kenderaan secara tetap';

  @override
  String get walkCommuteHint =>
      'Tiket bas dan tren turut memenuhi keperluan pengangkutan bulan ini.';

  @override
  String get shelterResult =>
      'Tempat tinggal yang tidak tetap menurunkan Kesihatan dan Keceriaan serta meningkatkan Tekanan.';

  @override
  String get commuteResult =>
      'Pengangkutan yang tidak menentu meningkatkan Tekanan dan menurunkan Keceriaan.';

  @override
  String get onTrackBeforeEvent =>
      'Mengikut sasaran sebelum perbelanjaan luar jangka';

  @override
  String get lessonAllowance => 'Urus elaun makan tengah hari';

  @override
  String get lessonBorrow => 'Bandingkan jumlah bayaran balik';

  @override
  String get allowanceQuestion =>
      'Anda ada RM25 untuk lima hari sekolah. Had harian manakah cukup untuk seminggu?';

  @override
  String get loanQuestion =>
      'Dua pinjaman membiayai pembelian yang sama. Yang manakah lebih murah secara keseluruhan?';

  @override
  String get allowanceAnswer =>
      'RM5 sehari mencukupi untuk lima kali makan tengah hari.';

  @override
  String get borrowAnswer =>
      'Jumlahnya ialah RM720 dan RM810. Ansuran lebih kecil menelan belanja tambahan RM90 secara keseluruhan.';

  @override
  String outingRoom(String amount) {
    return 'Baki selepas bil dan keperluan: $amount';
  }

  @override
  String netShortfall(String amount) {
    return 'Baki bersih bulanan kurang $amount daripada sasaran.';
  }

  @override
  String compareProgress(String done, String total) {
    return 'Bandingkan harga · $done/$total';
  }

  @override
  String get shopSearchItems => 'Cari barang di kedai';

  @override
  String get shopClearSearch => 'Kosongkan carian';

  @override
  String get shopSortBy => 'Isih mengikut';

  @override
  String get shopSortFeatured => 'Susunan katalog';

  @override
  String get shopSortPriceAscending => 'Harga: rendah ke tinggi';

  @override
  String get shopSortPriceDescending => 'Harga: tinggi ke rendah';

  @override
  String get shopSortNameAscending => 'Nama: A–Z';

  @override
  String get shopNoMatchingItems =>
      'Tiada barang sepadan. Cuba carian atau kategori lain.';

  @override
  String get eduProgrammeTotal => 'Yuran program sebelum pembiayaan';

  @override
  String get eduLivingCostsSeparate =>
      'Kos sara hidup berasingan daripada yuran ini.';

  @override
  String eduEstimatedAfterFunding(String amount) {
    return 'Bulan pertama jika pembiayaan yang dipilih diluluskan: $amount daripada baki bank selepas sebarang bayaran balik';
  }

  @override
  String eduTuitionUpfront(String amount) {
    return 'Bayar $amount dahulu sebelum menerima bayaran balik.';
  }

  @override
  String eduEstimatedLoanDraw(String amount) {
    return 'Anggaran pinjaman bulan ini: $amount. Anda perlu membayarnya semula kemudian.';
  }

  @override
  String get lessonTitleUnit => 'Bandingkan harga seunit';

  @override
  String get lessonTitleDeal => 'Kenal pasti perangkap promosi';

  @override
  String get lessonTitleNeeds => 'Utamakan keperluan';

  @override
  String get lessonDescription => 'Buat pilihan bijak dalam latihan di Kedai.';

  @override
  String get lessonOpen => 'Cuba misi membeli-belah';

  @override
  String get lessonComplete => 'Latihan selesai';

  @override
  String get lessonCheck => 'Semak jawapan';

  @override
  String get lessonCorrect => 'Betul';

  @override
  String get lessonTryAgain => 'Cuba lagi';

  @override
  String lessonSingle(String price) {
    return 'Satu pek · $price';
  }

  @override
  String lessonBundle(String count, String price) {
    return '$count pek · $price';
  }

  @override
  String lessonUnitQuestion(String item) {
    return 'Anda membandingkan pek $item yang sama. Pilihan manakah lebih murah bagi setiap pek?';
  }

  @override
  String lessonDealQuestion(String item) {
    return 'Anda hanya perlukan satu pek $item. Pilihan manakah memerlukan perbelanjaan paling rendah?';
  }

  @override
  String lessonUnitFeedback(String single, String perPack) {
    return 'Pek tunggal berharga $single setiap pek. Pakej berharga $perPack setiap pek. Pakej ini lebih berbaloi jika anda menggunakan pek tambahan.';
  }

  @override
  String lessonDealFeedback(String extra) {
    return 'Pakej ini lebih murah bagi setiap pek, tetapi anda membelanjakan $extra lebih daripada membeli satu pek yang diperlukan.';
  }

  @override
  String lessonNeedsQuestion(String budget, String reserve) {
    return 'Bajet latihan anda ialah $budget. Masukkan kedua-dua keperluan dan simpan sekurang-kurangnya $reserve untuk kemudian.';
  }

  @override
  String get lessonNeedsFeedback =>
      'Beli kedua-dua keperluan. Abaikan barang pilihan untuk mengekalkan baki simpanan.';

  @override
  String lessonEssential(String price) {
    return 'Keperluan · $price';
  }

  @override
  String lessonOptional(String price) {
    return 'Pilihan · $price';
  }

  @override
  String lessonBasketRemaining(String amount) {
    return 'Baki wang dalam bajet latihan: $amount';
  }

  @override
  String get wellbeingHealthTip =>
      'Penuhi keperluan asas apabila ia menjadi tanggungjawab anda.';

  @override
  String get wellbeingStressTip =>
      'Semak anggaran baki bersih bulanan sebelum membuat bayaran.';

  @override
  String get wellbeingJoyTip =>
      'Pilih aktiviti percuma atau luangkan masa bersama keluarga apabila ditawarkan.';

  @override
  String get wellbeingLowXpAndRecovery =>
      'XP bonus misi berkurang dan pilihan pemulihan';

  @override
  String get wellbeingLowXpEffect => 'XP bonus misi berkurang';

  @override
  String get wellbeingHealthXpEffect => '+8 XP pada akhir bulan';

  @override
  String get wellbeingMaxStressRecovery =>
      '−3 kesihatan, −3 kegembiraan dan pilihan pemulihan';

  @override
  String get wellbeingAppliesNow => 'Terpakai pada skor semasa anda';

  @override
  String get gameSettings => 'Tetapan';

  @override
  String get englishLanguage => 'English';

  @override
  String get malayLanguage => 'Bahasa Melayu';

  @override
  String get gameAppearance => 'Paparan';

  @override
  String get openSecondHousehold => 'Buka isi rumah 2';

  @override
  String get openFirstHousehold => 'Buka isi rumah 1';

  @override
  String get householdSwitchDetails =>
      'Setiap isi rumah mempunyai kemajuan dan sejarah perbelanjaan tersendiri.';

  @override
  String get householdResetDetails =>
      'Kembali ke persediaan isi rumah ini. Bermula semula menggantikan kemajuan isi rumah ini dan mengekalkan sejarah perbelanjaannya.';

  @override
  String get householdFinishSaving =>
      'Tunggu sehingga penyimpanan selesai sebelum bertukar isi rumah.';

  @override
  String get householdRetrySaving =>
      'Cuba simpan ke awan sekali lagi sebelum bertukar isi rumah.';

  @override
  String get householdLoadOtherFailed =>
      'Isi rumah yang lain tidak dapat dibuka.';

  @override
  String tierPromotionTitle(String tier) {
    return 'Tawaran kenaikan pangkat $tier';
  }

  @override
  String tierPromotionPay(String current, String offered) {
    return 'Gaji bulanan: $current → $offered';
  }

  @override
  String get reviewTierPromotionOnHome =>
      'Pergi ke Utama untuk menerima atau menolak tawaran ini.';

  @override
  String get monthEndPendingPromotion =>
      'Anda masih mempunyai tawaran kenaikan pangkat. Semak sebelum menamatkan bulan, atau teruskan dan buat keputusan kemudian.';

  @override
  String get monthEndContinueAnyway => 'Tetap tamatkan bulan';

  @override
  String get monthEndDecideLater => 'Putuskan kemudian';

  @override
  String get monthEndBasketTitle => 'Barang masih dalam bakul';

  @override
  String monthEndBasketDetails(int count) {
    return 'Anda mempunyai $count barang yang belum dibayar dalam bakul. Bakul akan dikosongkan apabila bulan tamat.';
  }

  @override
  String get monthEndReviewBasket => 'Semak bakul';

  @override
  String get acceptTierPromotion => 'Terima kenaikan pangkat';

  @override
  String get declineTierPromotion => 'Tolak';

  @override
  String get debtSettleEarly => 'Langsaikan hutang awal';

  @override
  String debtPayoffAmount(String amount) {
    return 'Jumlah pelunasan: $amount';
  }

  @override
  String debtCashAfterSettlement(String amount) {
    return 'Baki bank selepas pelunasan: $amount';
  }

  @override
  String debtSettlementShortfall(String amount) {
    return 'Anda perlukan tambahan $amount dalam baki bank.';
  }

  @override
  String debtInstalmentRemoved(String amount) {
    return 'Ansuran bulanan yang dihentikan: $amount';
  }

  @override
  String get debtNoLongerOutstanding => 'Hutang ini telah selesai.';

  @override
  String get debtSaveFailed =>
      'Perubahan hutang disimpan untuk sesi ini. Cuba simpan ke awan sekali lagi sebelum memuat semula.';

  @override
  String get debtHomeVehicle => 'Pembiayaan rumah dan kenderaan';

  @override
  String get earlyDebtSettlements => 'Pelunasan awal hutang';

  @override
  String get wellbeingXpAdjustment => 'Pelarasan XP kesejahteraan';

  @override
  String get wellbeingHealthRules =>
      'Kesihatan bertambah baik apabila keperluan asas dipenuhi. Skor 20 atau kurang boleh mengurangkan XP bonus misi. Skor 80 atau lebih memberi 8 XP, dengan status Kesihatan Cemerlang pada 100. Pada 0, pilih aktiviti pemulihan.';

  @override
  String get wellbeingStressRules =>
      'Kekurangan wang bulanan boleh menambah tekanan. Skor 20 atau kurang menambah 2 kesihatan. Pada 0, kegembiraan turut naik 3 mata. Skor 80 atau lebih mengurangkan 3 kesihatan dan 3 kegembiraan. Pada 100, pilih aktiviti pemulihan.';

  @override
  String get wellbeingJoyRules =>
      'Pilihan hidup boleh meningkatkan kegembiraan. Skor 20 atau kurang boleh mengurangkan XP bonus misi. Skor 80 atau lebih mengurangkan 3 tekanan. Pada 100, anda juga mendapat 6 XP. Pada 0, pilih aktiviti pemulihan.';

  @override
  String get wellbeingTiming =>
      'Kesan berdasarkan skor pada awal bulan dan dikenakan pada akhir bulan. Kehilangan XP misi dihadkan kepada 6. Pilihan pemulihan percuma sentiasa tersedia.';

  @override
  String get wellbeingScoreGuide => 'Apakah yang mempengaruhi skor ini?';

  @override
  String get wellbeingHealthRecovery =>
      'Kesihatan perlu dipulihkan pada akhir bulan.';

  @override
  String get wellbeingHealthLow =>
      'Kesihatan rendah mengurangkan XP bonus misi.';

  @override
  String get wellbeingHealthMax =>
      'Kesihatan cemerlang · +8 XP pada akhir bulan';

  @override
  String get wellbeingHealthHigh => 'Kesihatan baik · +8 XP pada akhir bulan';

  @override
  String get wellbeingStressMin =>
      'Sangat tenang · +2 kesihatan dan +3 kegembiraan';

  @override
  String get wellbeingStressLow => 'Tekanan rendah · +2 kesihatan';

  @override
  String get wellbeingStressMax =>
      'Pilihan pemulihan tersedia pada akhir bulan.';

  @override
  String get wellbeingStressHigh =>
      'Tekanan tinggi · −3 kesihatan dan −3 kegembiraan';

  @override
  String get wellbeingJoyRecovery =>
      'Kegembiraan perlu dipulihkan pada akhir bulan.';

  @override
  String get wellbeingJoyLow =>
      'Kegembiraan rendah mengurangkan XP bonus misi.';

  @override
  String get wellbeingJoyMax => 'Berkembang maju · +6 XP dan −3 tekanan';

  @override
  String get wellbeingJoyHigh => 'Kegembiraan tinggi · −3 tekanan';

  @override
  String get wellbeingRecoveryEvent => 'Masa untuk pulih';

  @override
  String get wellbeingRecoveryDescription =>
      'Skor kesejahteraan mencapai hadnya. Pilih aktiviti untuk membantu isi rumah anda pulih.';

  @override
  String get wellbeingExtraCare => 'Dapatkan penjagaan tambahan';

  @override
  String get wellbeingExtraCareResult =>
      'Isi rumah anda membayar untuk penjagaan tambahan dan mengambil masa untuk pulih.';

  @override
  String shopCartCount(int count) {
    return '$count barang';
  }

  @override
  String get shopContinueShopping => 'Teruskan membeli-belah';

  @override
  String get shopCheckoutPreview => 'Pratonton bayaran';

  @override
  String shopUnitPrice(String price) {
    return '$price seunit';
  }

  @override
  String shopRemoveItem(String item) {
    return 'Keluarkan $item';
  }

  @override
  String get shopPantryTitle => 'Isi semula bekalan dapur';

  @override
  String get shopPantryPrompt =>
      'Bandingkan barang dapur asas dengan pakej barangan runcit. Apakah yang memenuhi keperluan anda sambil membolehkan anda menyimpan?';

  @override
  String get shopOutingTitle => 'Peruntukkan bajet untuk bersiar-siar';

  @override
  String get shopOutingPrompt =>
      'Pilih aktiviti yang mampu dibayar, atau simpan wang untuk bulan lain. Semak baki sebelum membuat keputusan.';

  @override
  String get shopCommuteTitle => 'Rancang perjalanan ke bandar';

  @override
  String get shopCommutePrompt =>
      'Bandingkan tambang bas, kereta api dan e-panggilan. Berapakah tambahan yang sanggup anda bayar untuk perjalanan yang lebih mudah?';

  @override
  String get shopSchoolTitle => 'Bersedia untuk ke sekolah';

  @override
  String get shopSchoolPrompt =>
      'Bandingkan alat tulis, kasut dan beg sekolah. Pilih apa yang diperlukan sekarang dan simpan sebahagian wang saku untuk kemudian.';

  @override
  String get shopLunchTitle => 'Rancang makan tengah hari di sekolah';

  @override
  String get shopLunchPrompt =>
      'Bandingkan pek snek, bahan untuk bekal dan hidangan siap. Yang manakah sesuai dengan wang saku anda hari ini?';

  @override
  String get shopNeedsCoveredByFamily =>
      'Keluarga menanggung keperluan isi rumah. Rancang penggunaan wang saku anda.';

  @override
  String shopNeedCovered(String category) {
    return '$category sudah mencukupi';
  }

  @override
  String shopNeedRemaining(String category, String amount) {
    return '$category masih memerlukan $amount';
  }

  @override
  String shopChoicePrice(String current, String base) {
    return '$current bulan ini · $base harga asas permainan';
  }

  @override
  String get shopCompareChoices => 'Bandingkan pilihan';

  @override
  String get shopPlanEssentials => 'Tambah keperluan yang dicadangkan';

  @override
  String shopReviewBasket(String total) {
    return 'Semak bakul · $total';
  }

  @override
  String get shopBasket => 'Bakul anda';

  @override
  String get shopEmptyBasket => 'Bakul anda kosong.';

  @override
  String get shopNeedsAfterBasket => 'Keperluan selepas bayaran';

  @override
  String shopNetPreview(String amount) {
    return 'Anggaran baki bersih bulanan selepas bil berjadual: $amount';
  }

  @override
  String get shopForecastNote =>
      'Peristiwa kehidupan boleh mengubah anggaran ini.';

  @override
  String shopSavingsGoal(String amount) {
    return 'Sasaran simpanan bulanan: $amount';
  }

  @override
  String get shopSavingsWarning =>
      'Pelan ini akan menggunakan sebahagian simpanan sedia ada.';

  @override
  String shopCheckout(String total) {
    return 'Bayar $total';
  }

  @override
  String shopBasketPurchased(String total, String net) {
    return 'Bayaran $total diterima. Anggaran baki bersih bulanan: $net.';
  }

  @override
  String shopAddToBasket(String total) {
    return 'Tambah ke bakul · $total';
  }

  @override
  String get recapPurchases => 'Belian dan bil';

  @override
  String get recapFeatured => 'Termasuk barang pilihan';

  @override
  String get recapReached => 'Sasaran simpanan tercapai';

  @override
  String get recapRemaining => 'Baki untuk mencapai sasaran';

  @override
  String get recapSavingsUsed => 'Simpanan digunakan';

  @override
  String shopRecapSpent(String amount) {
    return 'Pembelian dan bil yang dibayar bulan ini: $amount';
  }

  @override
  String shopRecapUsedSavings(String amount) {
    return 'Anda menggunakan $amount daripada simpanan bulan ini.';
  }

  @override
  String shopRecapGoalMet(String goal) {
    return 'Anda mencapai sasaran simpanan sebanyak $goal.';
  }

  @override
  String shopRecapGoalMissed(String amount) {
    return 'Anda memerlukan $amount lagi untuk mencapai sasaran simpanan.';
  }

  @override
  String shopCashAfterBasket(String amount) {
    return 'Baki tunai sejurus selepas bayaran: $amount';
  }

  @override
  String shopShoppingRoom(String amount) {
    return 'Baki bajet bulanan selepas bil berjadual: $amount';
  }

  @override
  String shopRecapChoice(String amount) {
    return 'Anda membelanjakan $amount untuk pilihan yang diketengahkan di kedai bulan ini.';
  }

  @override
  String get wirelessMouse => 'Tetikus tanpa wayar';

  @override
  String get chargingCable => 'Kabel pengecas';

  @override
  String get phoneCase => 'Sarung telefon';

  @override
  String get laptopStand => 'Penyangga komputer riba';

  @override
  String get screenCleaningKit => 'Kit pembersihan skrin';

  @override
  String get portableCharger => 'Pengecas mudah alih';

  @override
  String get earphones => 'Fon telinga';

  @override
  String get uSBDrive => 'Pemacu USB';

  @override
  String get customPhoneAccessory => 'Aksesori telefon tersuai';

  @override
  String get streetwearTee => 'Kemeja-T kasual';

  @override
  String get everydaySneakers => 'Kasut sukan harian';

  @override
  String get personalizedBracelet => 'Gelang peribadi';

  @override
  String get preLovedDenimJacket => 'Jaket denim terpakai';

  @override
  String get everydayTrousers => 'Seluar harian';

  @override
  String get sportswear => 'Pakaian sukan';

  @override
  String get socks => 'Stoking';

  @override
  String get raincoat => 'Baju hujan';

  @override
  String get faceWash => 'Pencuci muka';

  @override
  String get lipBalm => 'Pelembap bibir';

  @override
  String get sunscreen => 'Pelindung matahari';

  @override
  String get cleanBeautyBalm => 'Balm kecantikan';

  @override
  String get tintedLipGloss => 'Pengilat bibir berwarna';

  @override
  String get shampoo => 'Syampu';

  @override
  String get bodyWash => 'Sabun mandian';

  @override
  String get teenSkincareKit => 'Kit penjagaan kulit remaja';

  @override
  String get schoolBackpack => 'Beg sekolah';

  @override
  String get schoolShoes => 'Kasut sekolah';

  @override
  String get schoolStationerySet => 'Set alat tulis sekolah';

  @override
  String get schoolSnackPack => 'Pek snek sekolah';

  @override
  String get packedLunchIngredients => 'Bahan bekal makan tengah hari';

  @override
  String get bubbleTea => 'Teh susu mutiara';

  @override
  String get viralDessertCup => 'Cawan pencuci mulut viral';

  @override
  String get chickenRice => 'Nasi ayam';

  @override
  String get specialtyCoffee => 'Kopi istimewa';

  @override
  String get sandwiches => 'Sandwic';

  @override
  String get fruitCup => 'Cawan buah';

  @override
  String get casualDiningSet => 'Set hidangan santai';

  @override
  String get musicStreamingPass => 'Pas penstriman muzik';

  @override
  String get videoStreamingPass => 'Pas penstriman video';

  @override
  String get gamingPass => 'Pas permainan';

  @override
  String get digitalBookPass => 'Pas buku digital';

  @override
  String get cloudStorage => 'Storan awan';

  @override
  String get languageLearningSubscription => 'Langganan pembelajaran bahasa';

  @override
  String get digitalNewspaper => 'Akhbar digital';

  @override
  String get learningPlatform => 'Platform pembelajaran';

  @override
  String get deliveredMeal => 'Hidangan dihantar';

  @override
  String get deliveredBreakfast => 'Sarapan dihantar';

  @override
  String get vegetarianLunch => 'Makan tengah hari vegetarian';

  @override
  String get familyMealBundle => 'Pakej hidangan keluarga';

  @override
  String get dinnerSet => 'Set makan malam';

  @override
  String get groceryDelivery => 'Penghantaran barangan dapur';

  @override
  String get cinemaTicket => 'Tiket wayang';

  @override
  String get concertTicket => 'Tiket konsert';

  @override
  String get weekendGetaway => 'Percutian hujung minggu';

  @override
  String get bowlingSession => 'Sesi boling';

  @override
  String get museumEntry => 'Tiket masuk muzium';

  @override
  String get fitnessClass => 'Kelas kecergasan';

  @override
  String get comicBook => 'Buku komik';

  @override
  String get novel => 'Novel';

  @override
  String get boardGame => 'Permainan papan';

  @override
  String get badmintonSet => 'Set badminton';

  @override
  String get haircut => 'Gunting rambut';

  @override
  String get laundry => 'Dobi';

  @override
  String get phoneRepair => 'Pembaikan telefon';

  @override
  String get tuitionSession => 'Sesi tuisyen';

  @override
  String get houseCleaning => 'Pembersihan rumah';

  @override
  String get homeRepairVisit => 'Lawatan pembaikan rumah';

  @override
  String get childcareDayPack => 'Pakej penjagaan kanak-kanak harian';

  @override
  String get communityContribution => 'Sumbangan komuniti';

  @override
  String get rentalRoom => 'Bilik sewa';

  @override
  String get studioApartment => 'Apartmen studio';

  @override
  String get affordableApartment => 'Apartmen mampu milik';

  @override
  String get semiDetachedHouse => 'Rumah berkembar';

  @override
  String get usedCompactCar => 'Kereta kompak terpakai';

  @override
  String get usedSedan => 'Sedan terpakai';

  @override
  String get hybridCar => 'Kereta hibrid';

  @override
  String get familyMPV => 'MPV keluarga';

  @override
  String get pantryBulkPack => 'Pek barangan dapur pukal';

  @override
  String get rice => 'Beras';

  @override
  String get cookingOil => 'Minyak masak';

  @override
  String get eggs => 'Telur';

  @override
  String get bread => 'Roti';

  @override
  String get milk => 'Susu';

  @override
  String get vegetables => 'Sayur-sayuran';

  @override
  String get chicken => 'Ayam';

  @override
  String get busTicket => 'Tiket bas';

  @override
  String get trainFare => 'Tambang tren';

  @override
  String get transitMonthlyPass => 'Pas transit bulanan';

  @override
  String get petrolTopUp => 'Isian petrol';

  @override
  String get parkingFee => 'Bayaran parkir';

  @override
  String get rideHailingTrip => 'Perjalanan e-panggilan';

  @override
  String get vehicleService => 'Servis kenderaan';

  @override
  String get clinicVisit => 'Lawatan klinik';

  @override
  String get dentalCheckUp => 'Pemeriksaan pergigian';

  @override
  String get eyeExamination => 'Pemeriksaan mata';

  @override
  String get prescriptionGlasses => 'Cermin mata preskripsi';

  @override
  String get firstAidKit => 'Kit pertolongan cemas';

  @override
  String get thermometer => 'Termometer';

  @override
  String get electricityBill => 'Bil elektrik';

  @override
  String get waterBill => 'Bil air';

  @override
  String get cookingGas => 'Gas memasak';

  @override
  String get homeInternet => 'Internet rumah';

  @override
  String get prepaidMobileData => 'Data mudah alih prabayar';

  @override
  String get aPortableMouseForStudyAndWork =>
      'Tetikus mudah alih untuk belajar dan bekerja.';

  @override
  String get aUSBChargingCableForEverydayDevices =>
      'Kabel pengecas USB untuk peranti harian.';

  @override
  String get aProtectiveCaseWithAPatternedFinish =>
      'Sarung pelindung dengan corak hiasan.';

  @override
  String get aStandToRaiseYourLaptopScreen =>
      'Penyangga untuk meninggikan skrin komputer riba anda.';

  @override
  String get aClothAndCleanerForYourDevices =>
      'Kain dan bahan pencuci untuk peranti anda.';

  @override
  String get backupPowerForADayOut =>
      'Kuasa tambahan untuk aktiviti sepanjang hari.';

  @override
  String get wiredEarphonesForMusicAndCalls =>
      'Fon telinga berwayar untuk muzik dan panggilan.';

  @override
  String get portableStorageForSchoolAndWorkFiles =>
      'Storan mudah alih untuk fail sekolah dan kerja.';

  @override
  String get aPersonalizedAccessoryForYourPhone =>
      'Aksesori peribadi untuk telefon anda.';

  @override
  String get aRelaxedGraphicTee => 'Kemeja-T bercorak untuk gaya santai.';

  @override
  String get casualSneakersForDailyWear =>
      'Kasut sukan kasual untuk kegunaan harian.';

  @override
  String get aBraceletWithACustomInitial =>
      'Gelang dengan huruf awal pilihan anda.';

  @override
  String get aSecondhandWardrobeStaple =>
      'Pakaian asas terpakai untuk almari anda.';

  @override
  String get comfortableTrousersForDailyWear =>
      'Seluar yang selesa untuk kegunaan harian.';

  @override
  String get aComfortableOutfitForExercise =>
      'Pakaian yang selesa untuk bersenam.';

  @override
  String get aPackOfThreePairsOfEveryday =>
      'Pek tiga pasang stoking untuk kegunaan harian.';

  @override
  String get aLightweightCoatForRainyDays =>
      'Baju hujan ringan untuk hari hujan.';

  @override
  String get aGentleDailyFacialCleanser =>
      'Pencuci muka lembut untuk kegunaan harian.';

  @override
  String get aMoisturizingBalmForDryLips => 'Balm pelembap untuk bibir kering.';

  @override
  String get aBottleOfEverydaySunProtection =>
      'Sebotol pelindung matahari untuk kegunaan harian.';

  @override
  String get aFragranceFreeMultipurposeBalm =>
      'Balm pelbagai guna tanpa pewangi.';

  @override
  String get aLightEverydayTint => 'Warna ringan untuk kegunaan harian.';

  @override
  String get aBottleOfShampooForRegularHair =>
      'Sebotol syampu untuk penjagaan rambut berkala.';

  @override
  String get aBottleOfEverydayBodyWash =>
      'Sebotol sabun mandian untuk kegunaan harian.';

  @override
  String get gentleCleanserAndMoisturizer =>
      'Pencuci dan pelembap yang lembut.';

  @override
  String get anEverydayBagForBooksAndSchool =>
      'Beg harian untuk buku dan kelengkapan sekolah.';

  @override
  String get aPairOfEverydaySchoolShoes =>
      'Sepasang kasut sekolah untuk kegunaan harian.';

  @override
  String get pensPencilsAndNotebooksForSchool =>
      'Pen, pensel dan buku nota untuk sekolah.';

  @override
  String get fruitCrackersAndADrinkForYour =>
      'Buah, biskut dan minuman untuk hari persekolahan anda.';

  @override
  String get breadEggsAndFruitToPrepareLunch =>
      'Roti, telur dan buah untuk menyediakan makan tengah hari di rumah.';

  @override
  String get milkTeaWithChewyPearls =>
      'Teh susu dengan bebola mutiara yang kenyal.';

  @override
  String get aLayeredChocolateAndPistachioTreat =>
      'Manisan coklat dan pistachio berlapis.';

  @override
  String get coconutRiceWithSambalAndTraditionalSides =>
      'Nasi lemak dengan sambal dan lauk tradisional.';

  @override
  String get aServingOfChickenWithRiceAnd =>
      'Sajian ayam bersama nasi dan sup.';

  @override
  String get aCafMadeSingleOriginCoffee =>
      'Kopi dari satu kawasan asal yang disediakan di kafe.';

  @override
  String get aSmallSelectionOfTraditionalKuih =>
      'Pilihan kecil kuih tradisional.';

  @override
  String get freshlyPreparedSandwichesForAQuickMeal =>
      'Sandwic segar untuk hidangan ringkas.';

  @override
  String get aCupOfFreshlyCutFruit => 'Secawan buah yang baru dipotong.';

  @override
  String get aMainDishAndADrink => 'Hidangan utama dan minuman.';

  @override
  String get oneMonthOfMusicStreaming => 'Penstriman muzik selama sebulan.';

  @override
  String get oneMonthOfVideoStreaming => 'Penstriman video selama sebulan.';

  @override
  String get accessToACollectionOfGamesFor =>
      'Akses kepada koleksi permainan selama sebulan.';

  @override
  String get oneMonthOfAccessToADigital =>
      'Akses kepada perpustakaan buku digital selama sebulan.';

  @override
  String get oneMonthOfExtraOnlineFileStorage =>
      'Storan fail dalam talian tambahan selama sebulan.';

  @override
  String get oneMonthOfLanguageLessonsAndPractice =>
      'Pelajaran dan latihan bahasa selama sebulan.';

  @override
  String get oneMonthOfDigitalNewsAccess =>
      'Akses berita digital selama sebulan.';

  @override
  String get oneMonthOfAccessToOnlineStudy =>
      'Akses bahan pembelajaran dalam talian selama sebulan.';

  @override
  String get aReadyToEatMealIncludingDelivery =>
      'Hidangan siap dimakan termasuk penghantaran.';

  @override
  String get aBreakfastMealIncludingDelivery =>
      'Hidangan sarapan termasuk penghantaran.';

  @override
  String get aMeatFreeLunchIncludingDelivery =>
      'Makan tengah hari tanpa daging termasuk penghantaran.';

  @override
  String get aSharedFamilyMealIncludingDelivery =>
      'Hidangan untuk dikongsi sekeluarga termasuk penghantaran.';

  @override
  String get aMainDishAndSidesIncludingDelivery =>
      'Hidangan utama dan lauk sampingan termasuk penghantaran.';

  @override
  String get aSmallGroceryOrderIncludingDelivery =>
      'Pesanan kecil barangan dapur termasuk penghantaran.';

  @override
  String get admissionToOneMovieScreening =>
      'Kemasukan untuk satu tayangan filem.';

  @override
  String get admissionToALiveShow => 'Kemasukan ke persembahan langsung.';

  @override
  String get aShortLocalTripPackage => 'Pakej percutian singkat dalam negara.';

  @override
  String get oneGameOfBowlingWithShoeRental =>
      'Satu permainan boling termasuk sewaan kasut.';

  @override
  String get admissionToALocalMuseum => 'Kemasukan ke muzium tempatan.';

  @override
  String get aSingleInstructorLedClass =>
      'Satu kelas yang dikendalikan oleh pengajar.';

  @override
  String get aPaperbackStoryForLeisureReading =>
      'Buku cerita kulit lembut untuk bacaan santai.';

  @override
  String get aNewStoryToReadInYour =>
      'Cerita baharu untuk dibaca pada masa lapang.';

  @override
  String get aTabletopGameToPlayWithFamily =>
      'Permainan papan untuk dimainkan bersama keluarga atau rakan.';

  @override
  String get aRacketAndShuttlecocksForGamesWith =>
      'Raket dan bulu tangkis untuk bermain bersama rakan.';

  @override
  String get aBasicHaircutAtALocalSalon =>
      'Guntingan rambut asas di salun tempatan.';

  @override
  String get aWashAndDryLoadOfEveryday =>
      'Satu muatan pakaian harian untuk dibasuh dan dikeringkan.';

  @override
  String get aBasicPhoneRepairService => 'Perkhidmatan pembaikan asas telefon.';

  @override
  String get oneGuidedAcademicTuitionSession =>
      'Satu sesi tuisyen akademik berpandu.';

  @override
  String get aBasicHouseholdCleaningSession =>
      'Satu sesi pembersihan asas rumah.';

  @override
  String get basicPlumbingOrElectricalCallOut =>
      'Lawatan pembaikan asas paip atau elektrik.';

  @override
  String get flexibleSupervisedChildcareSupport =>
      'Penjagaan kanak-kanak berpengawasan yang fleksibel.';

  @override
  String get supportAVerifiedLocalCommunityProgramme =>
      'Sokong program komuniti tempatan yang disahkan.';

  @override
  String get aMonthlyRentalForIndependentLiving =>
      'Sewaan bulanan untuk hidup berdikari.';

  @override
  String get compactCityLivingNearTransit =>
      'Kediaman bandar kompak berhampiran pengangkutan awam.';

  @override
  String get aHomeWithPurchaseAndInstalmentOptions =>
      'Kediaman dengan pilihan pembelian dan ansuran.';

  @override
  String get aModestFreeholdHomeWithRoomTo =>
      'Kediaman pegangan bebas sederhana dengan ruang untuk berkembang.';

  @override
  String get aPracticalFamilyTerraceHouse =>
      'Rumah teres praktikal untuk keluarga.';

  @override
  String get aRentedCondominiumWithSharedFacilities =>
      'Kondominium sewa dengan kemudahan bersama.';

  @override
  String get aPrestigeHomeForAResilientHousehold =>
      'Kediaman berprestij untuk isi rumah yang berdaya tahan.';

  @override
  String get fuelEfficientEverydayTransport =>
      'Pengangkutan harian yang menjimatkan bahan api.';

  @override
  String get comfortAndBootSpaceForTheFamily =>
      'Keselesaan dan ruang but untuk keluarga.';

  @override
  String get anEverydayVehicleWithPurchaseAndInstalment =>
      'Kenderaan harian dengan pilihan pembelian dan ansuran.';

  @override
  String get electricDrivingWithLowerRoutineFuelCost =>
      'Pemanduan elektrik dengan kos tenaga harian yang lebih rendah.';

  @override
  String get riceVegetablesProteinAndStaples =>
      'Beras, sayur-sayuran, protein dan makanan asas.';

  @override
  String get largerValueHouseholdPantryBundle =>
      'Pakej barangan dapur isi rumah yang lebih berbaloi.';

  @override
  String get a5KgBagOfRiceFor => 'Sebeg beras 5 kg untuk masakan di rumah.';

  @override
  String get a2KgBottleOfCookingOil => 'Sebotol minyak masak 2 kg.';

  @override
  String get aPackOfTenEggs => 'Sepeket sepuluh biji telur.';

  @override
  String get aLoafOfSlicedBread => 'Sebuku roti yang dihiris.';

  @override
  String get a1LitreCartonOfMilk => 'Sekotak susu 1 liter.';

  @override
  String get aSelectionOfFreshVegetables => 'Pilihan sayur-sayuran segar.';

  @override
  String get a1KgPortionOfFreshChicken => 'Ayam segar seberat 1 kg.';

  @override
  String get aSingleLocalBusJourney => 'Satu perjalanan bas tempatan.';

  @override
  String get aSingleLocalTrainJourney => 'Satu perjalanan tren tempatan.';

  @override
  String get predictablePublicTransportSpending =>
      'Perbelanjaan pengangkutan awam yang mudah dirancang.';

  @override
  String get aFuelTopUpForEverydayDriving =>
      'Isian bahan api untuk pemanduan harian.';

  @override
  String get aShortParkingSession => 'Sesi parkir singkat.';

  @override
  String get aShortLocalRideHailingJourney =>
      'Perjalanan e-panggilan tempatan yang singkat.';

  @override
  String get preventiveMaintenanceBeforeABreakdown =>
      'Penyelenggaraan pencegahan sebelum kerosakan berlaku.';

  @override
  String get primaryCareConsultationAndBasicMedicine =>
      'Konsultasi penjagaan kesihatan primer dan ubat asas.';

  @override
  String get routineExaminationAndCleaning =>
      'Pemeriksaan dan pembersihan berkala.';

  @override
  String get aRoutineVisionExamination => 'Pemeriksaan penglihatan berkala.';

  @override
  String get aBasicFrameAndPrescriptionLenses =>
      'Bingkai asas dan kanta preskripsi.';

  @override
  String get basicDressingsAndSuppliesForMinorInjuries =>
      'Pembalut dan bekalan asas untuk kecederaan ringan.';

  @override
  String get aDigitalThermometerForCheckingTemperature =>
      'Termometer digital untuk memeriksa suhu.';

  @override
  String get oneMonthOfHouseholdElectricityUsage =>
      'Penggunaan elektrik isi rumah selama sebulan.';

  @override
  String get oneMonthOfHouseholdWaterUsage =>
      'Penggunaan air isi rumah selama sebulan.';

  @override
  String get aHouseholdCookingGasTopUpFor =>
      'Isian gas memasak isi rumah untuk bulan ini.';

  @override
  String get oneMonthOfHouseholdConnectivity =>
      'Sambungan internet isi rumah selama sebulan.';

  @override
  String get aPrepaidDataTopUpForStaying =>
      'Tambah nilai data prabayar untuk kekal berhubung.';

  @override
  String get language => 'Bahasa';

  @override
  String welcome(String arg0) {
    return 'Selamat datang, $arg0';
  }

  @override
  String get welcomeToRinggitSavvy => 'Selamat datang ke RinggitSavvy';

  @override
  String get buildAHomeBuildResilience => 'Bina rumah.\nBina daya tahan.';

  @override
  String get mALAYSIANMONEYSIM => 'SIMULASI KEWANGAN MALAYSIA';

  @override
  String get chooseHowYouWantToPlay => 'Pilih cara anda mahu bermain.';

  @override
  String get playAsGuest => 'Main sebagai tetamu';

  @override
  String get playingAsGuest => 'Bermain sebagai tetamu';

  @override
  String get guestProgressLastsOnlyForThisSession =>
      'Kemajuan tetamu disimpan untuk sesi ini sahaja.';

  @override
  String get createAnAccount => 'Cipta akaun';

  @override
  String get logIn => 'Log masuk';

  @override
  String get logOut => 'Log keluar';

  @override
  String get register => 'Daftar';

  @override
  String get email => 'E-mel';

  @override
  String get password => 'Kata laluan';

  @override
  String get enterAValidEmail => 'Masukkan alamat e-mel yang sah';

  @override
  String get useAtLeast6Characters => 'Gunakan sekurang-kurangnya 6 aksara';

  @override
  String get forgotPassword => 'Lupa kata laluan?';

  @override
  String get alreadyHaveAnAccountLogIn => 'Sudah mempunyai akaun? Log masuk';

  @override
  String get newHereRegister => 'Pengguna baharu? Daftar';

  @override
  String get continueWithGoogle => 'Teruskan dengan Google';

  @override
  String get accountSignInNeedsSupabaseConfiguration =>
      'Log masuk akaun memerlukan konfigurasi Supabase.';

  @override
  String get checkYourEmailToConfirmYourAccount =>
      'Semak e-mel untuk mengesahkan akaun anda, kemudian log masuk.';

  @override
  String signInFailed(String arg0) {
    return 'Log masuk gagal: $arg0';
  }

  @override
  String googleSignInFailed(String arg0) {
    return 'Log masuk Google gagal: $arg0';
  }

  @override
  String get ifAnAccountExistsForThisEmail =>
      'Jika terdapat akaun untuk e-mel ini, anda akan menerima pautan penetapan semula kata laluan. Semak peti masuk dan folder spam.';

  @override
  String get couldNotSendTheResetEmailCheck =>
      'E-mel penetapan semula tidak dapat dihantar. Semak sambungan anda dan cuba lagi.';

  @override
  String get couldNotCompleteThisRequestCheckYour =>
      'Permintaan ini tidak dapat diselesaikan. Semak sambungan anda dan cuba lagi.';

  @override
  String get passwordUpdated => 'Kata laluan dikemas kini';

  @override
  String get resetYourPassword => 'Tetapkan semula kata laluan anda';

  @override
  String get yourNewPasswordIsReadyToUse =>
      'Kata laluan baharu anda sedia digunakan.';

  @override
  String get continueToRinggitSavvy => 'Teruskan ke RinggitSavvy';

  @override
  String get openAValidResetLinkFromYour =>
      'Buka pautan penetapan semula yang sah daripada e-mel anda untuk memilih kata laluan baharu.';

  @override
  String get openAValidPasswordResetLinkFrom =>
      'Buka pautan penetapan semula kata laluan yang sah daripada e-mel anda.';

  @override
  String get newPassword => 'Kata laluan baharu';

  @override
  String get confirmNewPassword => 'Sahkan kata laluan baharu';

  @override
  String get passwordsDoNotMatch => 'Kata laluan tidak sepadan';

  @override
  String get updatePassword => 'Kemas kini kata laluan';

  @override
  String get backToLogIn => 'Kembali ke log masuk';

  @override
  String get backToSignIn => 'Kembali ke log masuk';

  @override
  String get yourResetSessionHasExpiredRequestA =>
      'Sesi penetapan semula anda telah tamat tempoh. Minta e-mel penetapan semula yang baharu.';

  @override
  String get thisResetLinkIsInvalidOrHas =>
      'Pautan penetapan semula ini tidak sah atau telah tamat tempoh. Minta e-mel penetapan semula yang baharu.';

  @override
  String get invalidLoginCredentials => 'Maklumat log masuk tidak sah';

  @override
  String get emailNotConfirmed => 'E-mel belum disahkan';

  @override
  String get userAlreadyRegistered => 'Pengguna sudah berdaftar';

  @override
  String get signupRequiresAValidPassword =>
      'Pendaftaran memerlukan kata laluan yang sah';

  @override
  String get emailRateLimitExceeded => 'Had penghantaran e-mel telah dicapai';

  @override
  String get couldNotRestoreYourGame => 'Permainan anda tidak dapat dipulihkan';

  @override
  String get retryLoading => 'Cuba muat semula';

  @override
  String get couldNotLoadYourSavedGameCheck =>
      'Permainan tersimpan anda tidak dapat dimuatkan. Semak sambungan dan kebenaran jadual game_saves, kemudian cuba lagi. Simpanan awan anda tidak diganti.';

  @override
  String get restoreYourSavedGameBeforeStartingA =>
      'Pulihkan permainan tersimpan sebelum memulakan permainan baharu.';

  @override
  String get manageAHouseholdMonthByMonthYour =>
      'Urus isi rumah dari bulan ke bulan. Pilihan anda membentuk baki bank, kediaman dan masa depan anda.';

  @override
  String get householdName => 'Nama isi rumah';

  @override
  String get age => 'Umur';

  @override
  String get under18YouReceiveAParentalAllowance =>
      'Bawah 18 tahun: anda menerima elaun ibu bapa serta perbelanjaan dan misi yang sesuai dengan umur.';

  @override
  String get message18YouIndependentlyManageHouseholdIncomeBills =>
      '18 tahun ke atas: anda mengurus sendiri pendapatan isi rumah, bil, aset dan hutang.';

  @override
  String get chooseAHouseholdClass => 'Pilih kumpulan pendapatan isi rumah';

  @override
  String get yourMonthlyAllowanceIsRandomizedBetweenRM150 =>
      'Elaun bulanan berubah mengikut umur dan kumpulan isi rumah. Amaun baharu dipilih setiap bulan dalam julat yang dipaparkan.';

  @override
  String averageForPerMonth(String arg0, String arg1) {
    return 'Purata bagi $arg0 · $arg1 sebulan';
  }

  @override
  String get chooseOneOfThreeOccupations =>
      'Pilih satu daripada tiga pekerjaan';

  @override
  String get illustrativeGameRolesIncomeFollowsYourHousehold =>
      'Gaji bergantung pada pekerjaan anda. Kelas isi rumah menentukan keadaan permulaan anda.';

  @override
  String get startHousehold => 'Mulakan isi rumah';

  @override
  String get retailFBStaff => 'Kakitangan peruncitan dan makanan & minuman';

  @override
  String get retailFBManager => 'Pengurus peruncitan dan makanan & minuman';

  @override
  String get salesDirector => 'Pengarah jualan';

  @override
  String get warehouseDeliveryWorker => 'Pekerja gudang dan penghantaran';

  @override
  String get technicalLogisticsSpecialist => 'Pakar teknikal dan logistik';

  @override
  String get seniorTechnologySpecialist => 'Pakar teknologi kanan';

  @override
  String get customerServiceAdminAssistant =>
      'Pembantu khidmat pelanggan dan pentadbiran';

  @override
  String get businessFinanceExecutive => 'Eksekutif perniagaan dan kewangan';

  @override
  String get studentParentalAllowance => 'Pelajar (elaun ibu bapa)';

  @override
  String get allowanceMode => 'Mod elaun';

  @override
  String career(String arg0) {
    return 'Kerjaya $arg0';
  }

  @override
  String get home => 'Utama';

  @override
  String get spending => 'Perbelanjaan';

  @override
  String get shop => 'Kedai';

  @override
  String get quests => 'Misi';

  @override
  String get assets => 'Aset';

  @override
  String get resetProgress => 'Tetapkan semula kemajuan';

  @override
  String get resetProgress2 => 'Tetapkan semula kemajuan?';

  @override
  String get returnToHouseholdSetupAndStartAgain =>
      'Kembali ke persediaan isi rumah dan mulakan semula. Kemajuan isi rumah semasa anda akan hilang.';

  @override
  String get returnToHouseholdSetupStartingANew =>
      'Kembali ke persediaan isi rumah. Memulakan isi rumah baharu akan menggantikan permainan tersimpan anda. Akaun dan sejarah perbelanjaan terdahulu anda akan dikekalkan.';

  @override
  String get cancel => 'Batal';

  @override
  String get colorTheme => 'Tema warna';

  @override
  String get darkMode => 'Mod gelap';

  @override
  String get yellow => 'Kuning';

  @override
  String get blue => 'Biru';

  @override
  String get green => 'Hijau';

  @override
  String get pink => 'Merah jambu';

  @override
  String get purple => 'Ungu';

  @override
  String get orange => 'Jingga';

  @override
  String get red => 'Merah';

  @override
  String get black => 'Hitam';

  @override
  String message(String arg0, String arg1) {
    return '$arg0 · $arg1%';
  }

  @override
  String get spendingHistory => 'Sejarah perbelanjaan';

  @override
  String get account => 'Akaun';

  @override
  String get exitGuestGame => 'Keluar daripada permainan tetamu';

  @override
  String get howToPlay => 'Cara bermain';

  @override
  String month(String arg0, String arg1) {
    return 'Bulan $arg0 · $arg1';
  }

  @override
  String month2(String arg0) {
    return 'Bulan $arg0';
  }

  @override
  String allowanceMonth(String arg0) {
    return 'Elaun bulan $arg0';
  }

  @override
  String get yourHouseholdCommandCentre => 'Pusat pengurusan isi rumah anda';

  @override
  String get bANKBALANCE => 'BAKI BANK';

  @override
  String get allowance => 'Elaun';

  @override
  String get income => 'Pendapatan';

  @override
  String month3(String arg0, String arg1) {
    return '$arg0 $arg1 / bulan';
  }

  @override
  String get healthScore => 'Skor kesejahteraan';

  @override
  String get householdClass => 'Kumpulan pendapatan isi rumah';

  @override
  String get spentThisMonth => 'Dibelanjakan bulan ini';

  @override
  String level(String arg0, String arg1) {
    return 'Tahap $arg0 · $arg1';
  }

  @override
  String get threeConsecutiveScores80CanPromoteYour =>
      'Tiga skor berturut-turut ≥80 boleh menaikkan kumpulan pendapatan anda; tiga skor di bawah 35 boleh menurunkannya.';

  @override
  String get viewSpendingHistory => 'Lihat sejarah perbelanjaan';

  @override
  String get endMonthCalculateResults => 'Tamatkan bulan & kira keputusan';

  @override
  String get guestSessionProgressResetsWhenYouReload =>
      'Sesi tetamu · kemajuan ditetapkan semula apabila halaman dimuat semula';

  @override
  String get cloudSavesAreNotConfigured => 'Simpanan awan belum dikonfigurasi';

  @override
  String get savingProgress => 'Menyimpan kemajuan…';

  @override
  String get cloudSaveConnected => 'Simpanan awan disambungkan';

  @override
  String get cloudSaveUnavailableLogInOrRetry =>
      'Simpanan awan tidak tersedia · log masuk atau cuba lagi';

  @override
  String get cloudSaveFailedRetryBeforeReloading =>
      'Simpanan awan gagal · cuba lagi sebelum memuat semula halaman';

  @override
  String get retryCloudSave => 'Cuba simpan ke awan semula';

  @override
  String get cloudSaveIsUnavailableRetryLoadingYour =>
      'Simpanan awan tidak tersedia. Cuba muatkan akaun anda semula terlebih dahulu.';

  @override
  String get logInAgainToSaveYourProgress =>
      'Log masuk semula untuk menyimpan kemajuan anda.';

  @override
  String get accountChangedBeforeSaving =>
      'Akaun telah berubah sebelum penyimpanan.';

  @override
  String get couldNotLoadSavedSpendingHistory =>
      'Sejarah perbelanjaan tersimpan tidak dapat dimuatkan.';

  @override
  String get yourMonthlyResultIsAvailableInThis =>
      'Keputusan bulanan anda tersedia dalam sesi ini, tetapi sejarah perbelanjaan tidak dapat disegerakkan ke awan.';

  @override
  String get releaseSpending => 'Perbelanjaan dan resit';

  @override
  String get releaseSpendingBody =>
      'Semak baki bersih bulanan, tapis pembelian dan lihat bayaran balik. Tekan pensel pada gambar di laman utama untuk menukar avatar.';

  @override
  String spendShare(String percent) {
    return '$percent% pendapatan dibelanjakan';
  }

  @override
  String get spendNoIncome => 'Tiada pendapatan bulan ini';

  @override
  String get purchaseSubtotal => 'Pembelian dipaparkan';

  @override
  String get purchaseOutside => 'Perbelanjaan lain bulan ini';

  @override
  String get purchaseCategories => 'Semua kategori';

  @override
  String get purchaseNewest => 'Terbaharu dahulu';

  @override
  String get purchaseHighest => 'Jumlah tertinggi';

  @override
  String get purchaseLowest => 'Jumlah terendah';

  @override
  String get purchaseRefund => 'Bayaran balik';

  @override
  String get purchaseUnit => 'Harga dibayar seunit';

  @override
  String get purchaseDeposit => 'Deposit dibayar';

  @override
  String get purchaseRent => 'Sewa dibayar';

  @override
  String get purchaseFull => 'Dibayar penuh';

  @override
  String get purchaseDetails => 'Butiran bayaran';

  @override
  String get monthlySpending => 'Perbelanjaan bulanan';

  @override
  String get coverYourMonthlyEssentialsToBuildYour =>
      'Penuhi keperluan asas bulanan untuk meningkatkan skor kesejahteraan anda. Pembelian dipaparkan di sini secara automatik.';

  @override
  String get spentSoFar => 'Dibelanjakan setakat ini';

  @override
  String get monthlyIncomeLessSpendingSoFar =>
      'Pendapatan bulanan selepas perbelanjaan setakat ini';

  @override
  String get spendingByCategory => 'Perbelanjaan mengikut kategori';

  @override
  String get noSpendingYetMakeAPurchaseTo =>
      'Belum ada perbelanjaan. Buat pembelian untuk melihat pecahan mengikut kategori.';

  @override
  String get currentMonthSPurchasesMonthEndCosts =>
      'Pembelian bulan semasa. Kos akhir bulan dipaparkan dalam sejarah.';

  @override
  String spendingPieChartTotalSeeCategoryAmounts(String arg0) {
    return 'Carta pai perbelanjaan. Jumlah $arg0. Lihat amaun dan peratusan kategori di bawah.';
  }

  @override
  String get viewInflationByCategory => 'Lihat inflasi mengikut kategori';

  @override
  String get loans => 'Pinjaman';

  @override
  String dueAtMonthEnd(String arg0) {
    return '$arg0 perlu dibayar pada akhir bulan';
  }

  @override
  String incomeAfterPurchasesAndLoanRepayments(String arg0) {
    return 'Pendapatan selepas pembelian dan bayaran balik pinjaman · $arg0';
  }

  @override
  String get loansAreUnavailableToPlayersUnder18 =>
      'Pinjaman tidak tersedia kepada pemain bawah 18 tahun.';

  @override
  String get viewLoans => 'Lihat pinjaman';

  @override
  String get essentialTargetsAreMonthlyGameGoalsExtra =>
      'Sasaran keperluan asas ialah matlamat bulanan permainan. Perbelanjaan melebihi sasaran tidak menambah liputan keperluan. Kos akhir bulan dipaparkan dalam sejarah perbelanjaan.';

  @override
  String get noMinimumRM000TargetCovered =>
      'Tiada minimum · sasaran RM 0.00\nDitanggung oleh ibu bapa atau penjaga';

  @override
  String essentialCoveredTarget(String arg0) {
    return 'Keperluan asas dipenuhi · sasaran $arg0';
  }

  @override
  String essentialStillNeeded(String arg0) {
    return 'Keperluan asas · masih memerlukan $arg0';
  }

  @override
  String get thisMonthSPurchases => 'Pembelian bulan ini';

  @override
  String get techAccessories => 'Aksesori teknologi';

  @override
  String get fashionApparel => 'Fesyen & pakaian';

  @override
  String get beautySkincare => 'Kecantikan & penjagaan kulit';

  @override
  String get foodSnacks => 'Makanan & snek';

  @override
  String get subscriptionServices => 'Perkhidmatan langganan';

  @override
  String get foodDelivery => 'Penghantaran makanan';

  @override
  String get entertainmentExperiences => 'Hiburan & pengalaman';

  @override
  String get services => 'Perkhidmatan';

  @override
  String get homes => 'Kediaman';

  @override
  String get cars => 'Kereta';

  @override
  String get groceries => 'Barangan dapur';

  @override
  String get transport => 'Pengangkutan';

  @override
  String get healthcare => 'Penjagaan kesihatan';

  @override
  String get utilities => 'Utiliti';

  @override
  String get assetPayments => 'Bayaran aset';

  @override
  String get loanRepayments => 'Bayaran balik pinjaman';

  @override
  String get lifeEvent => 'Peristiwa kehidupan';

  @override
  String utilityReceiptMonth(String arg0) {
    return 'Resit utiliti · Bulan $arg0';
  }

  @override
  String uTIL(String arg0, String arg1) {
    return 'UTIL-$arg0 · $arg1';
  }

  @override
  String get pAID => 'SUDAH DIBAYAR';

  @override
  String get pAYMENTREQUIRED => 'PERLU DIBAYAR';

  @override
  String get noHomeOwnedOrRentedNoUtility =>
      'Tiada kediaman dimiliki atau disewa. Tiada caj utiliti dikenakan.';

  @override
  String monthlyUtilitiesForFeesUpdateWhenYou(String arg0) {
    return 'Utiliti bulanan untuk $arg0. Caj dikemas kini apabila anda berpindah; bayaran yang dibuat bulan ini kekal dikreditkan.';
  }

  @override
  String dOSMCPIBasePricesSep2026(String arg0) {
    return 'IHP DOSM: $arg0 · Harga asas: Sep 2026';
  }

  @override
  String get electricity => 'Elektrik';

  @override
  String get water => 'Air';

  @override
  String get cookingGas2 => 'Gas memasak';

  @override
  String get total => 'Jumlah';

  @override
  String get paymentsCredited => 'Bayaran dikreditkan';

  @override
  String get outstanding => 'Baki belum dibayar';

  @override
  String get utilitiesSettledForThisMonth =>
      'Utiliti bulan ini telah dijelaskan.';

  @override
  String get settleThisReceiptBeforeEndingTheMonth =>
      'Jelaskan resit ini sebelum menamatkan bulan. Pembelian utiliti dikira sebagai bayaran bil ini.';

  @override
  String get insufficientFundsPayingWillMakeYourBank =>
      'Dana tidak mencukupi: bayaran ini akan menjadikan baki bank anda negatif.';

  @override
  String get utilityReceiptPaid => 'Resit utiliti telah dibayar.';

  @override
  String get paid => 'Sudah dibayar';

  @override
  String pay(String arg0) {
    return 'Bayar $arg0';
  }

  @override
  String get payYourUtilityReceiptBeforeEndingThe =>
      'Bayar resit utiliti anda sebelum menamatkan bulan.';

  @override
  String get payYourUtilityReceiptOnHomeBefore =>
      'Bayar resit utiliti pada halaman Utama sebelum menamatkan bulan.';

  @override
  String get utilitiesApplyOnlyWhenYouOwnOr =>
      'Utiliti dikenakan hanya apabila anda memiliki atau menyewa kediaman.';

  @override
  String get goodsServices => 'Barangan & perkhidmatan';

  @override
  String get browseEverydayGoodsServicesAndHouseholdAssets =>
      'Layari barangan harian, perkhidmatan dan aset isi rumah.';

  @override
  String get browseSchoolEssentialsSnacksHobbiesAndEveryday =>
      'Layari keperluan sekolah, snek, hobi dan pembelian harian.';

  @override
  String get all => 'Semua';

  @override
  String mo(String arg0) {
    return '$arg0/bulan';
  }

  @override
  String get previousShopPage => 'Halaman kedai sebelumnya';

  @override
  String get nextShopPage => 'Halaman kedai seterusnya';

  @override
  String pageOf(String arg0, String arg1) {
    return 'Halaman $arg0 daripada $arg1';
  }

  @override
  String addedSuccessfully(String arg0) {
    return '$arg0 berjaya ditambah.';
  }

  @override
  String payInFull(String arg0) {
    return 'Bayar penuh · $arg0';
  }

  @override
  String message10DepositMo(String arg0, String arg1) {
    return 'Deposit 10% · $arg0 + $arg1/bulan';
  }

  @override
  String rentMo(String arg0) {
    return 'Sewa · $arg0/bulan';
  }

  @override
  String buy(String arg0) {
    return 'Beli · $arg0';
  }

  @override
  String get notEnoughBankBalanceForThisPayment =>
      'Baki bank tidak mencukupi untuk bayaran ini.';

  @override
  String get notEnoughBankBalance => 'Baki bank tidak mencukupi.';

  @override
  String get paymentPlanUnavailable => 'Pelan bayaran tidak tersedia.';

  @override
  String get homesAndCarsAreAvailableFromAge =>
      'Kediaman dan kereta tersedia mulai umur 18 tahun.';

  @override
  String get instalmentFinancingIsAvailableFromAge18 =>
      'Pembiayaan ansuran tersedia mulai umur 18 tahun.';

  @override
  String get yourAssets => 'Aset anda';

  @override
  String get tapAHomeOrCarToManage =>
      'Tekan kediaman atau kereta untuk mengurus pembiayaannya atau menjualnya.';

  @override
  String get noHomesOrCarsYet => 'Belum ada kediaman atau kereta';

  @override
  String get visitTheShopToRentOrBuy =>
      'Kunjungi kedai untuk menyewa atau membeli aset pertama anda.';

  @override
  String monthTenancy(String arg0) {
    return 'Sewaan $arg0/bulan';
  }

  @override
  String remaining(String arg0) {
    return 'Baki $arg0';
  }

  @override
  String get fullyPaid => 'Dibayar penuh';

  @override
  String currentMonthlyRent(String arg0) {
    return 'Sewa bulanan semasa: $arg0';
  }

  @override
  String estimatedResaleValue(String arg0) {
    return 'Anggaran nilai jualan semula: $arg0';
  }

  @override
  String isNowPaidInFull(String arg0) {
    return '$arg0 kini telah dibayar penuh.';
  }

  @override
  String get payRemainingBalanceInFull => 'Bayar penuh baki yang tinggal';

  @override
  String get tenancyEnded => 'Sewaan ditamatkan.';

  @override
  String soldOutstandingFinanceWasSettled(String arg0) {
    return '$arg0 telah dijual; baki pembiayaan telah dijelaskan.';
  }

  @override
  String get endTenancy => 'Tamatkan sewaan';

  @override
  String get sellAsset => 'Jual aset';

  @override
  String get thisAssetIsAlreadyFullyPaid => 'Aset ini sudah dibayar penuh.';

  @override
  String get inflationByCategory => 'Inflasi mengikut kategori';

  @override
  String get categoryInflationRates => 'Kadar inflasi mengikut kategori';

  @override
  String get malaysiaDOSMConsumerPriceIndexCPI =>
      'Malaysia · Indeks Harga Pengguna (IHP) DOSM';

  @override
  String get cPIDataIsUnavailablePleaseTryAgain =>
      'Data IHP tidak tersedia. Cuba lagi selepas memulakan semula aplikasi.';

  @override
  String cpiDataMonth(String arg0) {
    return 'Bulan data · $arg0';
  }

  @override
  String get yearEarlierComparisonUnavailable =>
      'Perbandingan dengan tahun sebelumnya tidak tersedia';

  @override
  String cpiIndexPoints(String arg0) {
    return 'IHP · $arg0 mata';
  }

  @override
  String cpiYearOnYearChange(String arg0) {
    return 'Perubahan berbanding bulan yang sama tahun lalu · $arg0';
  }

  @override
  String get cpiReadingGuide =>
      'IHP ialah Indeks Harga Pengguna. Indeks ini menjejaki harga sebakul barangan dan perkhidmatan. DOSM menggunakan tahun 2010 sebagai tahun asas (2010 = 100). IHP 161.5 mata bermaksud kos bakul itu 61.5% lebih tinggi berbanding tahun 2010.\n\nPerubahan tahun ke tahun membandingkan harga dengan bulan yang sama tahun lalu. Pada kadar +1.7%, bakul yang berharga RM100 ketika itu kini berharga kira-kira RM101.70. Peratus negatif bermaksud harga turun dalam tempoh setahun itu.';

  @override
  String get nA => 'T/B';

  @override
  String get sourceDOSMMonthlyCPIDataLoadedBy =>
      'Sumber: Data IHP bulanan DOSM yang dimuatkan oleh aplikasi, dengan data luar talian disertakan sebagai sandaran. Paparan merangkumi 11 bahagian yang digunakan untuk harga permainan. Harga permainan menggunakan perubahan IHP sejak September 2026; inflasi tahunan tidak dikenakan semula setiap bulan permainan.';

  @override
  String get foodBeverages => 'Makanan & minuman';

  @override
  String get clothingFootwear => 'Pakaian & kasut';

  @override
  String get housingUtilities => 'Perumahan & utiliti';

  @override
  String get furnishingsHouseholdMaintenance =>
      'Hiasan & penyelenggaraan isi rumah';

  @override
  String get health => 'Kesihatan';

  @override
  String get informationCommunication => 'Maklumat & komunikasi';

  @override
  String get recreationSportCulture => 'Rekreasi, sukan & kebudayaan';

  @override
  String get education => 'Pendidikan';

  @override
  String get restaurantsAccommodation => 'Restoran & penginapan';

  @override
  String get personalCareMiscellaneousServices =>
      'Penjagaan diri & perkhidmatan pelbagai';

  @override
  String get noCompletedMonthsYetEndAMonth =>
      'Belum ada bulan yang selesai. Tamatkan satu bulan untuk melihat perbelanjaan anda di sini.';

  @override
  String spentScore100(String arg0, String arg1) {
    return 'Dibelanjakan $arg0 · Skor Bajet $arg1/100';
  }

  @override
  String get netForTheMonth => 'Baki bersih bulan ini';

  @override
  String get thisOlderRecordHasCategorySpendingOnly =>
      'Rekod lama ini hanya mempunyai perbelanjaan kategori; kos peristiwa dan aset tidak disimpan secara berasingan.';

  @override
  String get expenditures => 'Perbelanjaan';

  @override
  String event(String arg0) {
    return 'Peristiwa: $arg0';
  }

  @override
  String quests2(String arg0) {
    return 'Misi $arg0';
  }

  @override
  String get youth => 'Remaja';

  @override
  String get progressUpdatesAutomaticallyFromYourPurchasesAnd =>
      'Kemajuan dikemas kini secara automatik berdasarkan pembelian dan keputusan akhir bulan anda.';

  @override
  String get aUTO => 'AUTO';

  @override
  String get completedAutomatically => 'Selesai secara automatik';

  @override
  String waitingForMatchingAction(String arg0, String arg1) {
    return '$arg0 / $arg1 · menunggu tindakan yang sepadan';
  }

  @override
  String get planYourAllowance => 'Rancang elaun anda';

  @override
  String get allowanceKeeper => 'Penjaga elaun';

  @override
  String get smartShopper => 'Pembeli bijak';

  @override
  String get chooseEssentials => 'Pilih keperluan asas';

  @override
  String get planTheJourney => 'Rancang perjalanan';

  @override
  String get everyRinggitHasAJob => 'Setiap ringgit ada tujuannya';

  @override
  String get compareBeforeBuying => 'Bandingkan sebelum membeli';

  @override
  String get stockTheDapur => 'Lengkapkan dapur';

  @override
  String get safetyBuffer => 'Dana penampan';

  @override
  String get utilityEssentials => 'Keperluan utiliti';

  @override
  String get moveAffordably => 'Bergerak dengan berjimat';

  @override
  String get futureFund => 'Dana masa depan';

  @override
  String get emergencyBuilder => 'Pembina dana kecemasan';

  @override
  String get healthReady => 'Persediaan kesihatan';

  @override
  String get wealthDiscipline => 'Disiplin kekayaan';

  @override
  String get clearTheTitle => 'Bebaskan aset daripada hutang';

  @override
  String get communityFund => 'Dana komuniti';

  @override
  String get shopInThreeCategoriesAndFinishWithin =>
      'Beli daripada tiga kategori dan tamatkan bulan dalam had elaun anda.';

  @override
  String get coverEssentialsAndEndTheMonthWith =>
      'Penuhi keperluan asas dan tamatkan bulan dengan sekurang-kurangnya 20% elaun anda belum dibelanjakan.';

  @override
  String get openAndCompare2CatalogItems =>
      'Buka dan bandingkan 2 barangan katalog.';

  @override
  String get buyOneGroceryItemFromTheShop =>
      'Beli satu barangan dapur daripada kedai.';

  @override
  String get buyOneTransportItemOrService =>
      'Beli satu barangan atau perkhidmatan pengangkutan.';

  @override
  String get shopInThreeCategoriesAndFinishWithin2 =>
      'Beli daripada tiga kategori dan tamatkan bulan dalam had pendapatan anda.';

  @override
  String get openAndCompare3GoodsOrServices =>
      'Buka dan bandingkan 3 barangan atau perkhidmatan.';

  @override
  String get coverEssentialsAndFinishTheMonthSaving =>
      'Penuhi keperluan asas dan tamatkan bulan dengan simpanan sekurang-kurangnya 5%.';

  @override
  String get coverYourMonthlyUtilityTargetAndFinish =>
      'Penuhi sasaran utiliti bulanan dan tamatkan bulan dalam had pendapatan anda.';

  @override
  String get coverEssentialsAndFinishTheMonthSaving2 =>
      'Penuhi keperluan asas dan tamatkan bulan dengan simpanan sekurang-kurangnya 15%.';

  @override
  String get coverEssentialsShopInThreeCategoriesAnd =>
      'Penuhi keperluan asas, beli daripada tiga kategori dan simpan sekurang-kurangnya 15% pendapatan anda.';

  @override
  String get buyOneHealthcareGoodOrService =>
      'Beli satu barangan atau perkhidmatan penjagaan kesihatan.';

  @override
  String get coverEssentialsAndFinishTheMonthSaving3 =>
      'Penuhi keperluan asas dan tamatkan bulan dengan simpanan sekurang-kurangnya 25%.';

  @override
  String get payTheRemainingBalanceOfAHome =>
      'Bayar penuh baki kediaman atau kereta.';

  @override
  String get buyTheCommunityContributionService =>
      'Beli perkhidmatan Sumbangan Komuniti.';

  @override
  String get monthComplete => 'Bulan selesai!';

  @override
  String get aDifficultMonth => 'Bulan yang mencabar';

  @override
  String get questsFulfilled => 'Misi diselesaikan';

  @override
  String get xPGained => 'XP diperoleh';

  @override
  String monthlyEssentialTargetsStillToCover(String arg0) {
    return 'Sasaran keperluan asas bulanan yang belum dipenuhi: $arg0.';
  }

  @override
  String message2(String arg0, String arg1, String arg2) {
    return '$arg0: $arg1 ($arg2)';
  }

  @override
  String promotedToAfter3StrongMonths(String arg0) {
    return 'Naik ke $arg0 selepas 3 bulan yang cemerlang.';
  }

  @override
  String movedToRebuildYourSafetyBuffer(String arg0) {
    return 'Berpindah ke $arg0. Bina semula dana penampan anda.';
  }

  @override
  String careerUpdated(String arg0, String arg1) {
    return '$arg0 Kerjaya dikemas kini: $arg1.';
  }

  @override
  String get releaseBankruptcy => 'Permainan tamat apabila muflis';

  @override
  String get releaseBankruptcyBody =>
      'Selepas bertukar isi rumah atau memuat semula, anda akan kembali ke keputusan akhir.';

  @override
  String get releaseRestart => 'Permulaan baharu untuk satu isi rumah';

  @override
  String get releaseRestartBody =>
      'Semak bulan terakhir dan sahkan untuk mula semula. Isi rumah anda yang lain tidak berubah.';

  @override
  String get bankruptNoIncome =>
      'Tiada pendapatan bulan ini. Lain kali, simpan wang untuk membayar bil semasa mencari kerja.';

  @override
  String get bankruptTip =>
      'Kekurangan wang bulan ini menghabiskan simpanan anda. Lain kali, asingkan wang untuk keperluan asas dan bil luar jangka dahulu.';

  @override
  String get bankruptConfirm =>
      'Kemajuan isi rumah ini sahaja akan dipadam walaupun anda keluar daripada persediaan. Sejarah perbelanjaan dan isi rumah yang lain akan kekal.';

  @override
  String get bankruptGuest =>
      'Isi rumah tetamu dan sejarah perbelanjaannya akan dipadam.';

  @override
  String get bankruptError =>
      'Tetapan semula tidak dapat disahkan. Semak sambungan anda dan cuba lagi.';

  @override
  String bankruptSlot(String slot) {
    return 'Isi rumah $slot';
  }

  @override
  String get gameOverBankrupt => 'Permainan tamat: muflis';

  @override
  String get yourBankBalanceFellBelowRM0 =>
      'Baki bank anda jatuh di bawah RM 0. Dalam permainan seterusnya, utamakan keperluan asas, pantau perbelanjaan berbanding pendapatan, dan sediakan ruang untuk ansuran serta kecemasan.';

  @override
  String get startAgain => 'Mulakan semula';

  @override
  String get schoolProject => 'Projek sekolah';

  @override
  String get materialsAreDueThisWeek => 'Bahan diperlukan minggu ini.';

  @override
  String get birthdayGift => 'Hadiah hari lahir';

  @override
  String get aFriendInvitedYouToAParty =>
      'Rakan menjemput anda ke majlis hari lahir.';

  @override
  String get crackedScreen => 'Skrin retak';

  @override
  String get aBasicPhoneRepairIsNeeded => 'Pembaikan asas telefon diperlukan.';

  @override
  String get quietMonth => 'Bulan yang tenang';

  @override
  String get noSurpriseSpendingThisMonth =>
      'Tiada perbelanjaan mengejut bulan ini.';

  @override
  String get clinicVisit2 => 'Lawatan klinik';

  @override
  String get anUnexpectedHouseholdMedicalBill =>
      'Bil perubatan isi rumah yang tidak dijangka.';

  @override
  String get carBreakdown => 'Kerosakan kereta';

  @override
  String get aWornComponentNeedsReplacement =>
      'Komponen yang haus perlu diganti.';

  @override
  String get festiveSeason => 'Musim perayaan';

  @override
  String get celebrationsIncreaseHouseholdSpending =>
      'Sambutan perayaan meningkatkan perbelanjaan isi rumah.';

  @override
  String get applianceRepair => 'Pembaikan perkakas';

  @override
  String get theRefrigeratorNeedsAttention =>
      'Peti sejuk memerlukan pembaikan.';

  @override
  String get familySupport => 'Bantuan keluarga';

  @override
  String get aRelativeNeedsTemporaryHelp =>
      'Ahli keluarga memerlukan bantuan sementara.';

  @override
  String get noMajorSurpriseExpenseArrived =>
      'Tiada perbelanjaan mengejut yang besar berlaku.';

  @override
  String get personalLoans => 'Pinjaman peribadi';

  @override
  String get startOrLoadAHouseholdToView =>
      'Mulakan atau muatkan isi rumah untuk melihat pinjaman.';

  @override
  String get monthlyLoanRepayments => 'Bayaran balik pinjaman bulanan';

  @override
  String dueAtTheEndOfMonth(String arg0, String arg1) {
    return '$arg0 perlu dibayar pada akhir bulan $arg1.';
  }

  @override
  String get loanProceedsIncreaseYourBankBalanceRepayments =>
      'Wang pinjaman menambah baki bank anda. Bayaran balik mengurangkan baki bersih bulanan dan direkodkan dalam sejarah perbelanjaan.';

  @override
  String get yourLoans => 'Pinjaman anda';

  @override
  String remainingRepayments(String arg0) {
    return 'Baki bayaran balik · $arg0';
  }

  @override
  String get fullyRepaid => 'Dibayar balik sepenuhnya';

  @override
  String monthlyInstalment(String arg0) {
    return 'Ansuran bulanan · $arg0';
  }

  @override
  String originalAmount(String arg0) {
    return 'Amaun asal · $arg0';
  }

  @override
  String flatInterestProfitRatePA(String arg0) {
    return 'Kadar faedah / keuntungan rata · $arg0% setahun';
  }

  @override
  String ofPaymentsRemaining(String arg0, String arg1) {
    return 'Baki $arg0 daripada $arg1 bayaran';
  }

  @override
  String firstPaymentDueAtTheEndOf(String arg0) {
    return 'Bayaran pertama perlu dibayar pada akhir bulan $arg0.';
  }

  @override
  String get loanOptions => 'Pilihan pinjaman';

  @override
  String get compareCostsBeforeBorrowing => 'Bandingkan kos sebelum meminjam.';

  @override
  String get loansUnlockAtAge18 => 'Pinjaman tersedia mulai umur 18 tahun';

  @override
  String get under18PlayersCannotTakePersonalLoans =>
      'Pemain bawah 18 tahun tidak boleh mengambil pinjaman peribadi atau membiayai pembelian kedai.';

  @override
  String get gameEligibilityUsesYourHouseholdSCurrent =>
      'Kelayakan permainan menggunakan pendapatan bulanan semasa isi rumah anda. Hanya satu pinjaman peribadi boleh aktif pada satu masa.';

  @override
  String minimumMonthlyIncome(String arg0) {
    return 'Pendapatan bulanan minimum · $arg0';
  }

  @override
  String fromPAFlat(String arg0) {
    return 'Daripada $arg0% setahun pada kadar rata';
  }

  @override
  String amount(String arg0, String arg1) {
    return 'Amaun · $arg0–$arg1';
  }

  @override
  String term2Years(String arg0) {
    return 'Tempoh · 2–$arg0 tahun';
  }

  @override
  String get yourCurrentIncomeIsBelowThisLoan =>
      'Pendapatan semasa anda di bawah syarat minimum pinjaman ini.';

  @override
  String get repayYourCurrentPersonalLoanToBorrow =>
      'Bayar balik pinjaman peribadi semasa untuk meminjam lagi.';

  @override
  String get reviewLoan => 'Semak pinjaman';

  @override
  String get bankNamesAreFictionalQuotesUseSimulated =>
      'Nama bank adalah rekaan. Sebut harga menggunakan kadar rata simulasi dan tidak termasuk fi, insurans dan rebat. Kadar dan kelayakan ialah andaian permainan. Pemberi pinjaman sebenar mempunyai syarat kelayakan dan semakan kelulusan sendiri.';

  @override
  String get loanAmountRM => 'Amaun pinjaman (RM)';

  @override
  String enter(String arg0, String arg1) {
    return 'Masukkan $arg0–$arg1';
  }

  @override
  String get repaymentTerm => 'Tempoh bayaran balik';

  @override
  String years(String arg0) {
    return '$arg0 tahun';
  }

  @override
  String amountReceived(String arg0) {
    return 'Amaun diterima · $arg0';
  }

  @override
  String flatRatePA(String arg0) {
    return 'Kadar rata · $arg0% setahun';
  }

  @override
  String totalInterestProfit(String arg0) {
    return 'Jumlah faedah / keuntungan · $arg0';
  }

  @override
  String totalRepayment(String arg0) {
    return 'Jumlah bayaran balik · $arg0';
  }

  @override
  String firstRepaymentEndOfMonth(String arg0) {
    return 'Bayaran balik pertama · akhir bulan $arg0';
  }

  @override
  String get repaymentsAreDeductedAutomaticallyAtMonthEnd =>
      'Bayaran balik ditolak secara automatik pada akhir bulan. Ansuran terakhir diselaraskan untuk pembundaran.';

  @override
  String get savingLoan => 'Menyimpan pinjaman…';

  @override
  String get takeThisLoan => 'Ambil pinjaman ini';

  @override
  String get loanAddedToYourBankBalanceRepayments =>
      'Pinjaman ditambah ke baki bank anda. Bayaran balik bermula pada bulan permainan seterusnya.';

  @override
  String get loansAreAvailableFromAge18 =>
      'Pinjaman tersedia mulai umur 18 tahun.';

  @override
  String get repayYourCurrentPersonalLoanBeforeTaking =>
      'Bayar balik pinjaman peribadi semasa sebelum mengambil pinjaman lain.';

  @override
  String get chooseAnAvailableLoan => 'Pilih pinjaman yang tersedia.';

  @override
  String get yourMonthlyIncomeDoesNotMeetThis =>
      'Pendapatan bulanan anda tidak memenuhi syarat pinjaman ini.';

  @override
  String get chooseAValidRepaymentTerm =>
      'Pilih tempoh bayaran balik yang sah.';

  @override
  String get enterAnAmountWithinThisLoanS =>
      'Masukkan amaun dalam had pinjaman ini.';

  @override
  String get yourLoanIsBeingSaved => 'Pinjaman anda sedang disimpan.';

  @override
  String get yourLoanIsActiveInThisSession =>
      'Pinjaman anda aktif dalam sesi ini, tetapi penyegerakan awan gagal. Cuba simpan kemajuan anda semula.';

  @override
  String get meibankPersonalLoanFinancingI =>
      'Pinjaman Peribadi / Pembiayaan-i Meibank';

  @override
  String get cemerlangBankPersonalLoan => 'Pinjaman Peribadi Cemerlang Bank';

  @override
  String get harmoniBankPersonalLoanFinancingI =>
      'Pinjaman Peribadi / Pembiayaan-i Harmoni Bank';

  @override
  String get howRinggitSavvyWorks => 'Cara RinggitSavvy berfungsi';

  @override
  String get buildFinancialResilience => 'Bina daya tahan kewangan';

  @override
  String get aMonthByMonthMalaysianHouseholdSimulation =>
      'Simulasi isi rumah Malaysia dari bulan ke bulan.';

  @override
  String get message1PlanYourMonth => '1. Rancang bulan anda';

  @override
  String get yourSalaryOrAllowanceIsRandomizedOpen =>
      'Gaji atau elaun anda dipilih secara rawak. Buka Perbelanjaan untuk melihat pembelian kedai mengikut kategori.';

  @override
  String get message2MakeChoices => '2. Buat pilihan';

  @override
  String get buyGoodsAndServicesHomesAndCars =>
      'Beli barangan dan perkhidmatan. Kediaman dan kereta boleh dibayar penuh atau dibiayai; kediaman sewa juga tersedia dalam kategori Kediaman.';

  @override
  String get borrowAndRepay => 'Pinjam dan bayar balik';

  @override
  String get openSpendingViewLoansToCompareMeibank =>
      'Buka Kedai → Bank Seri Makmur → Pinjaman peribadi untuk membandingkan simulasi Meibank, Cemerlang Bank dan Harmoni Bank. Pinjaman permainan bermula pada umur 18 tahun dan bergantung pada pendapatan bulanan. Hanya satu pinjaman peribadi boleh aktif pada satu masa. Amaun diterima menambah baki bank; ansuran bermula bulan permainan seterusnya dan dipaparkan dalam sejarah perbelanjaan. Pemain bawah 18 tahun tidak boleh meminjam atau membiayai pembelian kedai.';

  @override
  String get message3CompleteQuests => '3. Selesaikan misi';

  @override
  String get questHelpByAge =>
      'Pemain bawah 18 tahun menerima misi wang saku dan semakan harga. Pemain dewasa menerima misi isi rumah yang berubah mengikut kumpulan B40, M40 atau T20.';

  @override
  String get message4EndTheMonth => '4. Tamatkan bulan';

  @override
  String get incomeAnyRentAndInstalmentsDueAnd =>
      'Pendapatan, sewa dan ansuran yang perlu dibayar, serta satu peristiwa kehidupan rawak akan dikira. Bulan yang positif memainkan bunyi gembira; bulan yang mencabar memainkan bunyi sedih.';

  @override
  String get message5ReadYourScore => '5. Fahami skor anda';

  @override
  String get coverGroceriesHealthcareAndAnyHomeUtility =>
      'Penuhi keperluan barangan dapur, penjagaan kesihatan dan caj utiliti kediaman setiap bulan. Utiliti dikenakan hanya apabila anda memiliki atau menyewa kediaman, dan bergantung pada tempat tinggal semasa. Bilik sewa RM450 bermula dengan elektrik RM45, air RM10 dan gas memasak RM5 sebulan, sebelum pelarasan inflasi. Perbelanjaan memaparkan setiap sasaran keperluan asas dan kemajuan anda. Pemenuhan keperluan asas menentukan Skor Bajet 0–100; berbelanja dalam had pendapatan, menyimpan dan menyelesaikan misi memberi bonus. Mengabaikan semua keperluan asas menghasilkan skor 0. Pemain bawah 18 tahun mempunyai sasaran barangan dapur dan penjagaan kesihatan RM0 kerana keperluan ini ditanggung ibu bapa atau penjaga, dan tiada sasaran utiliti. Keputusan anda menentukan XP.';

  @override
  String get message6GrowCarefully => '6. Maju dengan cermat';

  @override
  String get every500XPUpgradesYourHouseholdAvatar =>
      'Setiap 500 XP menaikkan tahap anda. Kumpulan isi rumah permulaan anda kekal sama. Tempoh semakan kenaikan pangkat ialah 12, 18, 24 dan 36 bulan mengikut tahap kerjaya.';

  @override
  String get avoidBankruptcy => 'Elakkan muflis';

  @override
  String get ifBankBalanceFallsBelowRM0 =>
      'Jika baki bank jatuh di bawah RM 0, permainan tamat. Utamakan keperluan asas, simpan dana kecemasan dan semak ansuran bulanan sebelum membeli.';

  @override
  String get incomeUsesDOSM2022ClassRangesAs =>
      'Simpanan permulaan dewasa menggunakan julat pendapatan isi rumah DOSM 2022 jika data tinjauan tiada. Had permainan T20 ialah RM30,000.';

  @override
  String incomeIsSampledFromDOSMGrossMonthly(String arg0) {
    return 'Simpanan permulaan dewasa menggunakan sampel pendapatan kasar bulanan isi rumah DOSM $arg0.';
  }

  @override
  String b40SamplesPercentiles140M4041(String arg0) {
    return '$arg0 B40 menggunakan persentil 1–40, M40 41–80 dan T20 81–100 apabila data DOSM tersedia. Simulasi ini untuk pendidikan dan bukan nasihat kewangan.';
  }

  @override
  String get continueButton => 'Teruskan';

  @override
  String get setupTierHint =>
      'Pilih titik permulaan anda. Bina masa depan anda.';

  @override
  String get chooseOccupationHint =>
      'Pilih kerjaya untuk memulakan perjalanan anda.';

  @override
  String get chooseOccupationToContinue => 'Pilih pekerjaan untuk meneruskan';

  @override
  String get averageMonthlyIncome => 'Purata pendapatan bulanan isi rumah';

  @override
  String get monthlyAllowance => 'Elaun bulanan';

  @override
  String get nextCareer => 'Kerjaya seterusnya';

  @override
  String get topTierCareer => 'Terus bina daya tahan kewangan anda.';

  @override
  String get careerJobRanks => 'Kerjaya · pangkat pekerjaan';

  @override
  String get careerPopupHint =>
      'Pilih pekerjaan dan bina kerjaya anda, bulan demi bulan.';

  @override
  String get chooseThisOccupation => 'Pilih pekerjaan ini';

  @override
  String get juniorRank => 'Junior';

  @override
  String get seniorRank => 'Senior';

  @override
  String get currentCareer => 'Kerjaya semasa';

  @override
  String jobsDone(String count) {
    return '$count pekerjaan selesai';
  }

  @override
  String careerEarnings(String amount) {
    return 'Pendapatan $amount';
  }

  @override
  String jobsToSenior(String count) {
    return '$count lagi untuk Senior';
  }

  @override
  String get seniorRankReached => 'Pangkat Senior dicapai';

  @override
  String get jobsProgressExplanation =>
      'Setiap bulan bekerja direkodkan dalam sejarah kerjaya. Jumlah pendapatan dikira pada akhir bulan. Status Senior dicapai selepas 25 bulan bekerja. Tempoh semakan kenaikan pangkat ialah 12, 18, 24 dan 36 bulan mengikut tahap kerjaya.';

  @override
  String get closeCareerPopup => 'Tutup';

  @override
  String get viewCareerProgress => 'Lihat kemajuan kerjaya';

  @override
  String get questYouthShoppingCap =>
      'Pastikan perbelanjaan di kedai tidak melebihi 70% daripada wang saku bulanan anda.';

  @override
  String get questYouthAllowanceSaved =>
      'Akhiri bulan dengan baki sekurang-kurangnya 20% daripada wang saku selepas membeli-belah dan membayar perbelanjaan mengejut.';

  @override
  String get questYouthCheckPrices =>
      'Buka 2 barangan berbeza di luar cabaran harga +40 XP.';

  @override
  String get questAdultCheckPrices =>
      'Buka 3 barangan berbeza di luar cabaran harga +40 XP.';

  @override
  String get questAdultBudget =>
      'Penuhi keperluan bulanan dan pastikan perbelanjaan tidak melebihi pendapatan.';

  @override
  String get questGroceryTarget =>
      'Capai sasaran perbelanjaan bulanan barangan dapur.';

  @override
  String get questHealthcareTarget =>
      'Capai sasaran perbelanjaan bulanan penjagaan kesihatan.';

  @override
  String get questProgressSubtitle =>
      'Kemajuan dikemas kini apabila anda melihat barangan, membeli-belah dan menamatkan bulan.';

  @override
  String get questCheckedAtMonthEnd => 'Disemak pada akhir bulan';

  @override
  String get monthlyPurchasesTitle => 'Pembelian bulan ini';

  @override
  String get emptyPurchaseList => 'Tiada butiran pembelian bulan ini.';

  @override
  String get purchaseQuantityLabel => 'Kuantiti';

  @override
  String get increasePurchaseQuantity => 'Tambah kuantiti';

  @override
  String get decreasePurchaseQuantity => 'Kurangkan kuantiti';

  @override
  String get removePurchaseQuantity => 'Kuantiti untuk dibuang';

  @override
  String get confirmPurchaseRemoval => 'Buang dan pulangkan wang';

  @override
  String get assetPurchaseDetails => 'Urus dalam Aset';

  @override
  String get invalidPurchaseQuantity => 'Kuantiti pembelian tidak sah.';

  @override
  String get purchaseUpdateFailed => 'Pembelian ini tidak dapat dikemas kini.';

  @override
  String purchaseLineDetails(String arg0, String arg1, String arg2) {
    return '$arg0 × $arg1 · Jumlah $arg2';
  }

  @override
  String purchaseRefundAmount(String arg0) {
    return 'Pulangkan $arg0 ke baki permainan anda.';
  }

  @override
  String get eduAnnualTuitionCoveredByFamily =>
      'Yuran tahunan ditanggung keluarga';

  @override
  String get eduAnnualTuitionEstimate => 'Anggaran yuran tahunan';

  @override
  String get eduApplyForAScholarship => 'Mohon biasiswa';

  @override
  String get eduApplyForSimulatedPTPTN => 'Mohon PTPTN dalam permainan';

  @override
  String get eduApproved => 'Diluluskan';

  @override
  String get eduChooseAnOccupation => 'Pilih pekerjaan';

  @override
  String get eduChooseYourNextStepFirst => 'Pilih langkah seterusnya dahulu.';

  @override
  String get eduCollegeDiploma => 'Diploma kolej';

  @override
  String get eduDeclined => 'Ditolak';

  @override
  String get eduEducationProfile => 'Profil pendidikan';

  @override
  String get eduEnrolAndSeeFundingDecisions =>
      'Daftar dan lihat keputusan pembiayaan';

  @override
  String get eduFindAJob => 'Cari kerja';

  @override
  String get eduGameFundingDecisionsAreDrawnOnceAtEnrolment =>
      'Keputusan pembiayaan dibuat sekali semasa pendaftaran. Yuran dan peluang kelulusan ialah tetapan permainan.';

  @override
  String get eduGraduation => 'Tamat pengajian';

  @override
  String get eduKindergarten => 'Tadika';

  @override
  String get eduMonthlyPTPTNDraw => 'Pinjaman PTPTN bulan ini';

  @override
  String get eduMonthlyFamilyPayment => 'Bayaran keluarga bulan ini';

  @override
  String get eduMonthlyScholarship => 'Biasiswa bulanan';

  @override
  String get eduMonthlyTuitionBeforeFunding => 'Yuran bulanan sebelum bantuan';

  @override
  String get eduMonthlyTuitionYouPay => 'Yuran bulanan yang anda bayar';

  @override
  String get eduPTPTNBalance => 'Baki hutang PTPTN';

  @override
  String get eduPTPTNRepayment => 'Bayaran balik PTPTN';

  @override
  String get eduPlayerProfile => 'Profil pemain';

  @override
  String get eduPrimarySchool => 'Sekolah rendah';

  @override
  String get eduPrivateInstitution => 'Institusi swasta';

  @override
  String get eduPrivateSchool => 'Sekolah swasta';

  @override
  String get eduProgrammeLengthInMonths => 'Tempoh program dalam bulan';

  @override
  String get eduPublicInstitution => 'Institusi awam';

  @override
  String get eduRequestFamilySupport => 'Mohon bantuan keluarga';

  @override
  String get eduScholarship => 'Biasiswa';

  @override
  String get eduSecondarySchool => 'Sekolah menengah';

  @override
  String get eduStudentLivingAllowanceIsRM900PerMonthTuition =>
      'Elaun sara hidup pelajar ialah RM900 sebulan. Yuran dibayar setiap bulan.';

  @override
  String get eduStudyMonthsCompleted => 'Bulan pengajian selesai';

  @override
  String get eduTuition => 'Yuran pengajian';

  @override
  String get eduUniversityDegree => 'Ijazah universiti';

  @override
  String get eduYourNextStepAt18 => 'Pilihan pada usia 18';

  @override
  String get eduYourProgrammeIsCompleteChooseAnOccupationTo =>
      'Pengajian anda selesai. Pilih pekerjaan untuk mula menerima gaji.';

  @override
  String get edu60ChanceCoversTuitionLeftAfterAScholarship =>
      'Peluang 60%. Menanggung baki yuran selepas biasiswa.';

  @override
  String get edu40ChanceCoversHalfOfTuitionThroughoutThe =>
      'Peluang 40%. Menanggung separuh yuran sepanjang pengajian.';

  @override
  String get edu75ChanceBorrowsOnlyUncoveredTuitionUpTo =>
      'Peluang 75%. Pinjaman menampung baki yuran sehingga had program. Bayar balik sehingga RM150 sebulan selepas mula bekerja, tanpa faedah dalam permainan.';

  @override
  String get eduMonthsUntilBirthday => 'bulan sebelum hari lahir';

  @override
  String get adultEmployerReimbursement => 'Bayaran balik majikan';

  @override
  String get adultEmployerReimbursementDueThisMonth =>
      'Bayaran balik majikan bulan ini';

  @override
  String get adultEmployerReimbursementNextMonth =>
      'Bayaran balik majikan bulan depan';

  @override
  String get adultEmployerSponsorship => 'Tajaan majikan';

  @override
  String get adultEmployerSupportHasA60ApprovalChanceAnd =>
      'Peluang kelulusan bantuan majikan ialah 60% untuk separuh yuran. Tajaan dibayar terus. Jika anda mendahulukan bayaran, majikan membayarnya semula bulan depan.';

  @override
  String get adultKWSPEducationSavings => 'Simpanan pendidikan KWSP';

  @override
  String get adultKWSPEducationWithdrawal => 'Pengeluaran pendidikan KWSP';

  @override
  String get adultMastersDegree => 'Ijazah sarjana';

  @override
  String get adultNoEmployerSupport => 'Tanpa bantuan majikan';

  @override
  String get adultPauseStudies => 'Tangguhkan pengajian';

  @override
  String get adultResumeStudies => 'Sambung pengajian';

  @override
  String get pursueTertiaryStudies => 'Sambung pengajian tinggi';

  @override
  String get careerProfile => 'Profil kerjaya';

  @override
  String get highestQualification => 'Kelayakan tertinggi';

  @override
  String get completeDegreeToUnlockMasters =>
      'Tamatkan ijazah universiti untuk meneruskan pengajian sarjana.';

  @override
  String get adultStudiesPaused => 'Pengajian ditangguhkan';

  @override
  String get adultStudyAlongsideYourJobAndKeepYourSalary =>
      'Belajar sambil bekerja dan terus terima gaji. Jika pengajian ditangguhkan, tempoh yang sudah selesai dan keputusan pembiayaan disimpan.';

  @override
  String get adult85ApprovalBeforeAge55UsesYourAvailable =>
      'Peluang kelulusan 85% sebelum umur 55 tahun. Baki yuran selepas bantuan majikan menggunakan simpanan KWSP yang tersedia.';

  @override
  String get adult75ApprovalThroughAge45CoversRemainingFees =>
      'Peluang kelulusan 75% sehingga umur 45 tahun. Pinjaman menampung baki yuran sehingga had pinjaman. Pembiayaan sarjana memerlukan universiti awam.';

  @override
  String get adultStudyProgramme => 'Program pengajian';

  @override
  String get adultStudySalary => 'Gaji diteruskan semasa belajar.';

  @override
  String get adultStudyMastersLocked => 'Perlu ijazah sarjana muda.';

  @override
  String get adultStudyInstitution => 'Institusi';

  @override
  String get adultStudyPublic => 'Awam';

  @override
  String get adultStudyPrivate => 'Swasta';

  @override
  String get adultStudyDuration => 'Tempoh';

  @override
  String adultStudyMonths(int count) {
    return '$count bulan';
  }

  @override
  String get adultStudyFunding => 'Pembiayaan';

  @override
  String get adultStudyRulesTitle => 'Peraturan pengajian dan pembiayaan';

  @override
  String get adultStudyEmployer => 'Bantuan majikan';

  @override
  String get adultStudyNoAid => 'Tiada';

  @override
  String get adultStudySponsorship => 'Tajaan';

  @override
  String get adultStudyReimbursement => 'Bayaran balik';

  @override
  String get adultStudyEmployerTerms =>
      '60% peluang lulus · Menampung 50% yuran';

  @override
  String get adultStudySponsorshipTiming => 'Majikan membayar bulan ini.';

  @override
  String get adultStudyReimbursementTiming =>
      'Majikan membayar balik bulan depan.';

  @override
  String adultStudyEpfSummary(String amount) {
    return '85% peluang lulus · Baki $amount';
  }

  @override
  String get adultStudyEpfAgeLimit => 'Tersedia sebelum umur 55 tahun';

  @override
  String get adultStudyNoEpfSavings => 'Tiada simpanan pendidikan KWSP';

  @override
  String get adultStudyPtptn => 'Pinjaman PTPTN';

  @override
  String get adultStudyLoanSummary =>
      '75% peluang lulus · Menampung baki yuran hingga had pinjaman';

  @override
  String get adultStudyLoanAgeLimit => 'Tersedia sehingga umur 45 tahun';

  @override
  String get adultStudyLoanMastersLimit =>
      'Pinjaman sarjana memerlukan institusi awam';

  @override
  String get adultStudyEnrol => 'Daftar';

  @override
  String get adultStudyFundingAtEnrolment =>
      'Keputusan pembiayaan dibuat semasa pendaftaran.';

  @override
  String get withdrawFromProgramme => 'Tarik diri daripada program';

  @override
  String get confirmProgrammeWithdrawal => 'Tarik diri daripada program?';

  @override
  String get programmeWithdrawalDetails =>
      'Program semasa tamat dan kemajuan anda dipadam. Yuran dan pembiayaan akan datang dihentikan. Baki hutang PTPTN masih perlu dibayar.';

  @override
  String get monthUntilBirthday => 'bulan sebelum hari lahir';

  @override
  String get lookingForWork => 'Sedang mencari kerja';

  @override
  String get jobHired =>
      'Anda mendapat pekerjaan itu. Gaji anda bermula bulan ini.';

  @override
  String get jobRejected =>
      'Permohonan ini tidak berjaya. Anda boleh memohon lagi bulan depan.';

  @override
  String get jobSalaryPaused => 'Gaji dihentikan sementara anda mencari kerja.';

  @override
  String get managerWarning => 'Amaran daripada pengurus';

  @override
  String get jobApplications => 'Permohonan kerja';

  @override
  String get jobWarningDetails =>
      'Skor Bajet anda di bawah 35 selama tiga bulan berturut-turut. Capai skor sekurang-kurangnya 35 bulan depan untuk kekal bekerja.';

  @override
  String get hiringChance => 'Peluang mendapat kerja';

  @override
  String get hiringReviewDetails =>
      'Prestasi tiga bulan terakhir diambil kira. Utamakan keperluan asas dan elakkan pembelian pilihan semasa mencari kerja.';

  @override
  String get jobResumeStudy =>
      'Buka Pendidikan untuk menyambung pengajian sambil mencari kerja. Semak yuran dahulu.';

  @override
  String get applyAgainNextMonth => 'Mohon lagi bulan depan';

  @override
  String get applyForJob => 'Mohon kerja';

  @override
  String get jobDismissalDetails =>
      'Pengurus menamatkan pekerjaan anda selepas empat bulan berturut-turut dengan Skor Bajet di bawah 35. Mohon kerja baharu dari laman Utama.';

  @override
  String get startingCareerLevel => 'Tahap kerjaya permulaan';

  @override
  String get careerEntryLevel => 'Kerjaya peringkat permulaan';

  @override
  String get careerExperiencedLevel => 'Kerjaya berpengalaman';

  @override
  String get careerAdvancedLevel => 'Kerjaya peringkat tinggi';

  @override
  String get companyDirector => 'Pengarah syarikat';

  @override
  String get fixedSalaryOffer => 'Tawaran gaji bulanan tetap';

  @override
  String get changeOccupation => 'Tukar pekerjaan';

  @override
  String get careerPromotion => 'Kenaikan pangkat';

  @override
  String get newMonthlySalary => 'Gaji bulanan baharu';

  @override
  String get householdIncomeBenchmark =>
      'Purata pendapatan isi rumah sebagai penanda aras';

  @override
  String get salaryBudgetHelp =>
      'Gaji kekal tetap sehingga kenaikan pangkat atau pertukaran kerja. Elaun remaja boleh berubah setiap bulan. Buka Perbelanjaan untuk melihat pembelian mengikut kategori.';

  @override
  String get businessStartupExpense => 'Modal permulaan perniagaan';

  @override
  String get unfinishedQuests => 'Misi belum selesai';

  @override
  String get playTutorial => 'Main tutorial';

  @override
  String get replayTutorial => 'Ulang tutorial';

  @override
  String get exitTutorial => 'Keluar daripada tutorial';

  @override
  String get finishTutorial => 'Tamatkan tutorial';

  @override
  String get nextTutorialStep => 'Langkah seterusnya';

  @override
  String get practiceHousehold => 'Isi rumah latihan';

  @override
  String get practiceMonth => 'Bulan latihan';

  @override
  String get startPracticeMonth => 'Mulakan bulan latihan';

  @override
  String get tutorialOffer =>
      'Cuba beberapa pilihan belanja dan lihat kesannya pada isi rumah anda. Anda boleh keluar bila-bila masa.';

  @override
  String get tutorialSetup =>
      'Pilih umur dan kategori isi rumah. Umur mempengaruhi perbelanjaan dan misi anda. Kategori menentukan kewangan permulaan, manakala kerjaya menentukan gaji.';

  @override
  String get tutorialHome =>
      'Cari baki bank dan pendapatan atau elaun bulanan anda.';

  @override
  String get tutorialShop =>
      'Masuk ke Seri Pagi, tambah barangan dapur ke dalam bakul, kemudian semak dan bayar dengan wang latihan.';

  @override
  String get tutorialSpending =>
      'Buka Pembelian bulan ini di Perbelanjaan, keluarkan satu unit barangan dapur dan semak bayaran balik.';

  @override
  String get tutorialQuests =>
      'Baca misi yang bertanda Disemak pada akhir bulan. Keputusan akan menyenaraikan misi yang belum selesai.';

  @override
  String get tutorialYouthAssets =>
      'Buka kereta contoh isi rumah untuk melihat nilainya.';

  @override
  String get tutorialAssets =>
      'Buka kereta contoh untuk melihat ansuran bulanan dan nilai jualannya.';

  @override
  String get tutorialCloseMonth =>
      'Tatal ke bawah di laman Utama untuk menamatkan bulan. Semak baki bersih dan misi yang belum selesai.';

  @override
  String get tutorialStepsBeforeClose =>
      'Ikuti langkah tutorial sebelum menamatkan bulan.';

  @override
  String get scenarioBuySupplies => 'Beli bahan baharu';

  @override
  String get scenarioBoughtSupplies => 'Anda membeli set lengkap bahan baharu.';

  @override
  String get scenarioReuse => 'Guna semula bahan di rumah';

  @override
  String get scenarioReused =>
      'Anda menggunakan semula bahan dan membeli bahan yang masih diperlukan.';

  @override
  String get scenarioOwnGift => 'Beli hadiah sendiri';

  @override
  String get scenarioOwnGiftResult => 'Anda membayar kos penuh hadiah.';

  @override
  String get scenarioGroupGift => 'Kongsi kos hadiah';

  @override
  String get scenarioGroupGiftResult =>
      'Anda berkongsi kos hadiah dengan rakan-rakan.';

  @override
  String get scenarioSameDay => 'Baiki telefon pada hari yang sama';

  @override
  String get scenarioSameDayResult =>
      'Anda membayar caj pembaikan segera dan mendapat semula telefon pada hari yang sama.';

  @override
  String get scenarioBorrowPhone => 'Pinjam telefon sementara menunggu';

  @override
  String get scenarioBorrowPhoneResult =>
      'Anda meminjam telefon sementara dan menempah pembaikan yang lebih murah.';

  @override
  String get scenarioExpressCar => 'Bayar untuk pembaikan segera';

  @override
  String get scenarioExpressCarResult =>
      'Anda membayar caj perkhidmatan segera untuk mendapatkan semula kereta lebih awal.';

  @override
  String get scenarioTransit =>
      'Naik pengangkutan awam sementara kereta dibaiki';

  @override
  String get scenarioTransitResult =>
      'Anda membayar caj pembaikan biasa serta tambang pengangkutan awam.';

  @override
  String get scenarioDisruption => 'Gangguan pengangkutan';

  @override
  String get scenarioDisruptionPrompt =>
      'Laluan biasa anda ditutup selama beberapa hari.';

  @override
  String get scenarioDirectRide => 'Tempah perjalanan terus';

  @override
  String get scenarioDirectRideResult =>
      'Anda membayar tambang perjalanan terus dan bertolak pada waktu biasa.';

  @override
  String get scenarioBus =>
      'Bertolak awal dan naik bas melalui laluan alternatif';

  @override
  String get scenarioBusResult =>
      'Anda membayar tambang yang lebih rendah tetapi mengambil masa lebih lama untuk sampai.';

  @override
  String get scenarioHost => 'Anjurkan jamuan sendiri';

  @override
  String get scenarioHostResult =>
      'Anda menanggung kos makanan dan keperluan jamuan.';

  @override
  String get scenarioPotluck => 'Anjurkan jamuan potluck';

  @override
  String get scenarioPotluckResult =>
      'Tetamu membawa hidangan dan anda menyediakan keperluan asas.';

  @override
  String get scenarioUrgentFridge => 'Tempah pembaikan segera di rumah';

  @override
  String get scenarioUrgentFridgeResult =>
      'Anda membayar caj pembaikan segera supaya peti sejuk boleh digunakan lebih awal.';

  @override
  String get scenarioNeighbour =>
      'Tumpang simpan barang dapur di rumah jiran sementara menunggu';

  @override
  String get scenarioNeighbourResult =>
      'Jiran menyimpan barang dapur anda sehingga tiba waktu pembaikan biasa.';

  @override
  String get scenarioFullSupport => 'Tanggung jumlah penuh';

  @override
  String get scenarioFullSupportResult =>
      'Anda menanggung kekurangan itu sendiri.';

  @override
  String get scenarioSplitSupport => 'Kongsi sumbangan dengan keluarga';

  @override
  String get scenarioSplitSupportResult =>
      'Ahli keluarga lain membantu menampung kekurangan itu.';

  @override
  String get scenarioHelp =>
      'Apabila senario menawarkan pilihan, bandingkan kos sebelum membuat keputusan. Pilihan anda mempengaruhi keputusan bulanan.';

  @override
  String get budgetScore => 'Skor Bajet';

  @override
  String get wellbeingHousehold => 'Kesejahteraan Isi Rumah';

  @override
  String get wellbeingStress => 'Tekanan';

  @override
  String get wellbeingJoy => 'Kegembiraan';

  @override
  String get wellbeingStressHint => 'Tekanan yang lebih rendah lebih baik.';

  @override
  String get householdSetup => 'Tetapan isi rumah';

  @override
  String get setupRandomise => 'Pilih isi rumah secara rawak';

  @override
  String get setupCustomise => 'Sesuaikan kehidupan anda';

  @override
  String get setupRecommended => 'Mod disyorkan: Pilih secara rawak';

  @override
  String get setupRandomProfile =>
      'Dapatkan isi rumah berumur 18–45 tahun dengan latar kerja atau pengajian. Semak pendapatan dan simpanan sebelum bermain.';

  @override
  String get setupRandomTutorial =>
      'Bulan latihan menggunakan tetapan isi rumah yang sama seperti permainan anda.';

  @override
  String get wellbeingHelp =>
      'Kesihatan bergantung pada sejauh mana anda memenuhi keperluan asas. Tekanan meningkat apabila perbelanjaan melebihi pendapatan atau baki menjadi negatif. Pilihan senario juga boleh mempengaruhi Kesihatan, Tekanan dan Kegembiraan.';

  @override
  String get wellbeingSpendingHint =>
      'Penuhi keperluan asas bulanan untuk meningkatkan Skor Bajet. Pembelian dipaparkan di sini secara automatik.';

  @override
  String get setupTierOdds =>
      'Peluang setiap 100 isi rumah: B40 80 · M40 18 · T20 2';

  @override
  String get quietRest => 'Berehat di rumah';

  @override
  String get quietRestResult => 'Isi rumah anda berehat dan kembali bertenaga.';

  @override
  String get quietOuting => 'Rancang aktiviti keluarga percuma';

  @override
  String get quietOutingResult =>
      'Isi rumah anda meluangkan masa bersama tanpa berbelanja.';

  @override
  String get startJobInterview => 'Mulakan temu duga';

  @override
  String get jobInterview => 'Temu duga kerja';

  @override
  String interviewQuestionProgress(int number) {
    return 'Soalan $number daripada 2';
  }

  @override
  String interviewHiringChance(int chance) {
    return 'Peluang diterima: $chance%';
  }

  @override
  String get interviewRules =>
      'Setiap jawapan betul menambah 20 mata peratusan. Jawapan salah menamatkan temu duga.';

  @override
  String reapplyInMonth(int month) {
    return 'Anda boleh memohon jawatan ini semula pada bulan $month.';
  }

  @override
  String get applicationRejected => 'Permohonan ditolak';

  @override
  String interviewPassedButRejected(int chance) {
    return 'Anda menjawab kedua-dua soalan dengan betul. Majikan menolak permohonan anda walaupun peluang diterima ialah $chance%.';
  }

  @override
  String get incorrectAnswerRejection =>
      'Jawapan salah menurunkan peluang anda diterima kepada 0%.';

  @override
  String get interviewEncouragement =>
      '“Setiap temu duga ialah latihan untuk peluang seterusnya. Teruskan usaha.”';

  @override
  String get interviewServiceStock =>
      'Pelanggan meminta barang yang tiada di rak. Apakah tindakan pertama anda?';

  @override
  String get interviewCheckStock =>
      'Semak stok dan tawarkan pilihan lain jika perlu.';

  @override
  String get interviewPromiseItem => 'Janji barang itu akan tiba hari ini.';

  @override
  String get interviewEndConversation => 'Suruh pelanggan pergi dengan segera.';

  @override
  String get interviewServiceAllergy =>
      'Pelanggan bertanya sama ada hidangan mengandungi bahan yang menyebabkan alahan mereka. Apakah jawapan anda?';

  @override
  String get interviewVerifyIngredients =>
      'Semak senarai bahan atau sahkan dengan pihak dapur.';

  @override
  String get interviewGuessIngredients => 'Teka berdasarkan rupa hidangan.';

  @override
  String get interviewRecommendPopular =>
      'Terus cadangkan hidangan paling popular.';

  @override
  String get interviewTechnicalLabels =>
      'Label bungkusan dan rekod penghantaran menunjukkan alamat berbeza. Apakah tindakan anda?';

  @override
  String get interviewCheckShipment =>
      'Tahan bungkusan dan sahkan alamat penghantaran.';

  @override
  String get interviewSendShipment => 'Hantar ke alamat pada label.';

  @override
  String get interviewSwapLabels => 'Tukar labelnya dengan bungkusan lain.';

  @override
  String get interviewTechnicalTracking =>
      'Sistem penjejakan menunjukkan penghantaran yang sama sebagai belum selesai dan selesai. Bagaimanakah anda menyiasatnya?';

  @override
  String get interviewCompareRecords =>
      'Bandingkan sejarah imbasan dan bukti penghantaran.';

  @override
  String get interviewClearRecords =>
      'Padam sejarah penjejakan dan mula semula.';

  @override
  String get interviewCloseIssue => 'Tandakan selesai dan tutup isu tersebut.';

  @override
  String get interviewBusinessPrivacy =>
      'Seseorang menelefon untuk meminta butiran akaun pelanggan. Apakah tindakan pertama anda?';

  @override
  String get interviewVerifyIdentity =>
      'Sahkan identiti dan kebenaran mereka untuk mengakses akaun.';

  @override
  String get interviewShareDetails =>
      'Kongsi butiran dahulu dan tanya identiti pemanggil selepas itu.';

  @override
  String get interviewConfirmName =>
      'Kongsi butiran jika mereka tahu nama pelanggan.';

  @override
  String get interviewBusinessInvoice =>
      'Anda menjumpai invois pembekal yang mungkin direkodkan dua kali. Apakah tindakan anda?';

  @override
  String get interviewCheckInvoice =>
      'Bandingkan invois dan rekod pembayaran sebelum meluluskannya.';

  @override
  String get interviewPayInvoice =>
      'Bayar sekali lagi untuk mengelakkan kelewatan kepada pembekal.';

  @override
  String get interviewDeleteInvoice =>
      'Padam kedua-dua catatan daripada rekod.';

  @override
  String get setupNext => 'Seterusnya';

  @override
  String get setupBack => 'Kembali';

  @override
  String get setupReview => 'Semak isi rumah anda';

  @override
  String get setupSchool => 'Sekolah';

  @override
  String get setupOccupation => 'Pekerjaan';

  @override
  String setupStepProgress(String current, String total) {
    return 'Langkah $current daripada $total';
  }

  @override
  String get viewRollChances => 'Lihat peluang';

  @override
  String get pickPartTime => 'Pilih kerja sambilan';

  @override
  String get pickFullTime => 'Pilih kerja sepenuh masa';

  @override
  String get leavePartTime => 'Berhenti kerja';

  @override
  String get partTimeMode => 'Sambilan';

  @override
  String get cafeCrew => 'Kru kafe';

  @override
  String get retailAssistant => 'Pembantu kedai';

  @override
  String get eventCrew => 'Kru acara';

  @override
  String get leadCareer => 'Peringkat ketua';

  @override
  String get executiveCareer => 'Peringkat eksekutif';

  @override
  String get regionalSales => 'Pengarah jualan wilayah';

  @override
  String get chiefCommercial => 'Ketua pegawai komersial';

  @override
  String get techLead => 'Ketua teknologi';

  @override
  String get techDirector => 'Pengarah teknologi';

  @override
  String get managingDirector => 'Pengarah urusan';

  @override
  String get groupDirector => 'Pengarah urusan kumpulan';

  @override
  String shiftTerms(String shifts, String hours, String rate, String total) {
    return '$shifts syif/bulan · $hours jam setiap syif · RM$rate/syif · RM$total/bulan';
  }

  @override
  String careerRollOdds(
      String age, String entry, String experienced, String advanced) {
    return 'Umur $age · Permulaan $entry% · Berpengalaman $experienced% · Lanjutan $advanced%';
  }

  @override
  String get rerollHousehold => 'Jana semula isi rumah';

  @override
  String get setupRandomDescription =>
      'Dapatkan isi rumah berumur 18–45 tahun dengan latar kerja atau pengajian. Semak pendapatan dan simpanan sebelum bermain.';

  @override
  String get setupCustomDescription =>
      'Pilih umur, kelas isi rumah serta kerjaya atau sekolah. Kemudian lihat sejauh mana bajet bulan pertama anda boleh membantu.';

  @override
  String nextPromotionMonths(String months, String requiredMonths) {
    return 'Kenaikan seterusnya · $months/$requiredMonths bulan';
  }

  @override
  String get ringgitRookie => 'Pemula Ringgit';

  @override
  String get budgetBuilder => 'Perancang Bajet';

  @override
  String get ringgitStrategist => 'Ahli Strategi Ringgit';

  @override
  String get rollChance => 'Peluang pada setiap cabutan';

  @override
  String get lowerIncomeStart => 'Pendapatan awal rendah';

  @override
  String get middleIncomeStart => 'Pendapatan awal sederhana';

  @override
  String get higherIncomeStart => 'Pendapatan awal tinggi';

  @override
  String get rerollSameOdds =>
      'Peluang tetap sama setiap kali anda mencabut semula.';

  @override
  String get workTypeLabel => 'Jenis pekerjaan';

  @override
  String get fullTimeMode => 'Sepenuh masa';

  @override
  String get alongsideStudy => 'Boleh dilakukan sambil belajar.';

  @override
  String get startGroup => 'Kumpulan isi rumah permulaan';

  @override
  String get careerOfferHeading => 'Tawaran kenaikan pangkat';

  @override
  String get browsePartTime => 'Terokai kerja sambilan';

  @override
  String get switchPay => 'Pendapatan bulanan dengan kerja ini';

  @override
  String get confirmWork => 'Sahkan pilihan kerja';

  @override
  String get resetRole =>
      'Pertukaran ini menetapkan semula tempoh untuk kenaikan pangkat.';

  @override
  String get loseOffer => 'Tawaran kenaikan pangkat anda akan luput.';

  @override
  String get loseAid =>
      'Pembiayaan majikan dan permohonan berkaitan akan ditamatkan.';

  @override
  String get studyAllowance => 'Elaun pelajar';

  @override
  String get monthlyChange => 'Perubahan bulanan';

  @override
  String get startingCareerChances => 'Peluang tahap kerjaya permulaan';

  @override
  String careerChancesDescription(String age) {
    return 'Peluang setiap tahap kerjaya jika cabutan isi rumah memilih umur $age.';
  }

  @override
  String get practicePlanTeen =>
      'Semak elaun anda dan tentukan jumlah yang mahu disimpan untuk perbelanjaan mengejut.';

  @override
  String get practicePlanAdult =>
      'Semak baki selepas membayar bil. Simpan sedikit untuk perbelanjaan mengejut.';

  @override
  String get practiceShopTeen =>
      'Keluarga menanggung keperluan rumah. Bandingkan harga barangan sendiri dan simpan sebahagian elaun.';

  @override
  String get practiceShopAdult =>
      'Cukupkan barangan dapur dan penjagaan kesihatan. Bandingkan harga dan semak apa yang masih kurang sebelum membeli lagi.';

  @override
  String get practiceReviewSpending =>
      'Semak bayaran anda. Cuba buang satu pembelian dan lihat perubahan pada baki bersih bulanan.';

  @override
  String practiceChooseQuest(String amount) {
    return 'Pilih misi yang mampu dicapai. Bolehkah anda menyimpan $amount pada akhir bulan?';
  }

  @override
  String get practiceAssetsTeen =>
      'Buka kereta contoh untuk melihat nilai aset isi rumah.';

  @override
  String get practiceAssetsAdult =>
      'Buka kereta contoh untuk melihat ansuran yang telah dikira dalam bajet bulanan.';

  @override
  String get practiceReady =>
      'Pilih Tamatkan bulan di laman Utama apabila sedia, kemudian bandingkan kos dan kesan setiap pilihan terhadap kesejahteraan.';

  @override
  String practiceNeeds(String items) {
    return 'Masih diperlukan · $items';
  }

  @override
  String get practiceNeedsMet =>
      'Keperluan sudah cukup. Belanja tambahan tidak menambah liputan.';

  @override
  String practiceNetBeforeEvent(String amount) {
    return 'Anggaran baki bersih bulanan sebelum peristiwa · $amount';
  }

  @override
  String practiceNetAfterChoice(String amount) {
    return 'Anggaran baki bersih bulanan · $amount';
  }

  @override
  String get practiceBackToPlan => 'Kembali ke rancangan';

  @override
  String get practiceStartMyGame => 'Mulakan permainan saya';

  @override
  String get practiceReturnToGame => 'Kembali ke permainan saya';

  @override
  String get practiceWhyResult => 'Faktor yang mempengaruhi bulan anda';

  @override
  String practiceRecapGaps(String items) {
    return '$items belum mencukupi. Kekurangan ini menurunkan Skor Bajet dan mengehadkan peningkatan Kesihatan.';
  }

  @override
  String get practiceRecapNeedsMet =>
      'Anda memenuhi keperluan asas, lalu membantu Skor Bajet dan Kesihatan.';

  @override
  String get practiceRecapWithinIncome =>
      'Belanja biasa dan kos peristiwa muat dalam pendapatan anda. Ini membantu Skor Bajet dan mengurangkan Tekanan.';

  @override
  String get practiceRecapShortfall =>
      'Belanja biasa dan kos peristiwa melebihi pendapatan anda. Ini menurunkan Skor Bajet dan meningkatkan Tekanan.';

  @override
  String get practiceRecapQuests =>
      'Misi yang selesai boleh menambah mata kepada Skor Bajet.';

  @override
  String get practiceRetryEssentials =>
      'Cuba lagi dengan memenuhi satu lagi keperluan dan bandingkan hasilnya.';

  @override
  String get practiceRetryShortfall =>
      'Cuba lagi dengan menukar satu pembelian atau memilih pilihan peristiwa yang lebih murah.';

  @override
  String get practiceRetryChoice =>
      'Cuba lagi dengan menukar satu keputusan dan lihat kesannya pada simpanan dan kesejahteraan.';

  @override
  String get practiceSinceLastAttempt =>
      'Perubahan daripada percubaan sebelumnya';

  @override
  String practiceStepProgress(String step, String total) {
    return 'Langkah $step daripada $total';
  }

  @override
  String get practicePlanTitle => 'Rancang bulan anda';

  @override
  String get practiceShopTitle => 'Penuhi keperluan asas';

  @override
  String get practiceYouthShopTitle => 'Berbelanja dengan elaun anda';

  @override
  String get practiceSpendingTitle => 'Semak perbelanjaan';

  @override
  String get practiceQuestsTitle => 'Pilih misi';

  @override
  String get practiceAssetsTitle => 'Semak aset anda';

  @override
  String get practiceEndTitle => 'Tamatkan bulan latihan anda';

  @override
  String get practiceProjectedBalance => 'Anggaran baki sebelum peristiwa';

  @override
  String get practiceNeedsTitle => 'Masih diperlukan';

  @override
  String practiceGoToTab(String tab) {
    return 'Pergi ke $tab';
  }

  @override
  String get glossaryTitle => 'Glosari Kewangan';

  @override
  String get glossaryIntro => 'Fahami istilah sebelum pilihan seterusnya.';

  @override
  String get glossarySearch => 'Cari istilah atau singkatan';

  @override
  String get glossaryEmpty =>
      'Tiada istilah sepadan. Cuba PTPTN, KWSP atau simpanan.';

  @override
  String get glossaryMeaning => 'Maksudnya';

  @override
  String get glossaryGame => 'Dalam Ringgit Savvy';

  @override
  String get glossaryClose => 'Tutup';

  @override
  String get glossaryClear => 'Padam carian';

  @override
  String get glossaryExplain => 'Terangkan istilah ini';

  @override
  String get glossaryPtptnTitle => 'PTPTN';

  @override
  String get glossaryPtptnMeaning =>
      'Perbadanan Tabung Pendidikan Tinggi Nasional menyediakan pinjaman pendidikan untuk pelajar pengajian tinggi yang layak.';

  @override
  String get glossaryPtptnGame =>
      'Pembiayaan yang diluluskan menampung baki yuran sehingga had program dan menambah hutang pendidikan. Bayaran balik diringkaskan dan tanpa faedah dalam permainan ini.';

  @override
  String get glossaryEpfTitle => 'KWSP / EPF';

  @override
  String get glossaryEpfMeaning =>
      'Kumpulan Wang Simpanan Pekerja (Employees Provident Fund) mengurus simpanan persaraan. Ahli yang layak boleh menggunakan sebahagian simpanan untuk pendidikan.';

  @override
  String get glossaryEpfGame =>
      'Pengeluaran pendidikan yang diluluskan membantu membayar yuran menggunakan simpanan pendidikan KWSP dan mengurangkan baki tersebut.';

  @override
  String get glossaryTierTitle => 'B40 / M40 / T20';

  @override
  String get glossaryTierMeaning =>
      'Kumpulan pendapatan isi rumah: 40% terbawah, 40% pertengahan dan 20% teratas. Ini merujuk kepada pendapatan isi rumah, bukan jawatan.';

  @override
  String get glossaryTierGame =>
      'Kumpulan permulaan membantu menentukan keperluan dan sumber isi rumah. Semak Perbelanjaan untuk sasaran keperluan asas.';

  @override
  String get glossaryScholarshipTitle => 'Biasiswa';

  @override
  String get glossaryScholarshipMeaning =>
      'Pembiayaan pendidikan yang diberikan mengikut syarat penyedia. Ia berbeza daripada meminjam wang.';

  @override
  String get glossaryScholarshipGame =>
      'Biasiswa yang diluluskan menampung separuh yuran program dalam simulasi ini.';

  @override
  String get glossaryEmployerTitle => 'Tajaan / pembayaran balik majikan';

  @override
  String get glossaryEmployerMeaning =>
      'Majikan membantu membayar kos pendidikan. Untuk pembayaran balik, anda membayar dahulu dan menerima wang kemudian.';

  @override
  String get glossaryEmployerGame =>
      'Bantuan majikan yang diluluskan menampung sebahagian yuran belajar sambil bekerja. Pembayaran balik diterima bulan permainan berikutnya, jadi sediakan wang untuk bayaran awal.';

  @override
  String get glossaryInstalmentTitle => 'Ansuran';

  @override
  String get glossaryInstalmentMeaning =>
      'Bayaran berjadual yang membahagikan pembayaran balik sepanjang suatu tempoh.';

  @override
  String get glossaryInstalmentGame =>
      'Bayaran pinjaman dan aset yang dibiayai ialah komitmen berterusan. Semak bayaran bulanan sebelum menerima pembelian atau pinjaman.';

  @override
  String get glossaryInterestTitle => 'Kadar faedah / keuntungan';

  @override
  String get glossaryInterestMeaning =>
      'Caj pinjaman yang dinyatakan sebagai kadar. Kadar dan tempoh mempengaruhi jumlah bayaran balik.';

  @override
  String get glossaryInterestGame =>
      'Tawaran pinjaman peribadi menunjukkan kadar faedah/keuntungan rata tahunan. Bandingkan jumlah bayaran balik serta ansuran bulanan.';

  @override
  String get glossaryBufferTitle => 'Dana kecemasan';

  @override
  String get glossaryBufferMeaning =>
      'Wang yang disimpan untuk perbelanjaan tidak dijangka.';

  @override
  String get glossaryBufferGame =>
      'Simpan baki selepas keperluan asas dan bayaran balik untuk peristiwa mengejut. Contoh: simpanan RM200 memberi ruang untuk perbelanjaan tidak dijangka RM100.';

  @override
  String get glossaryBudgetTitle => 'Skor Bajet';

  @override
  String get glossaryBudgetMeaning =>
      'Ukuran permainan bagi pengurusan bajet bulanan, daripada 0 hingga 100.';

  @override
  String get glossaryBudgetGame =>
      'Penuhi sasaran keperluan asas dahulu. Berbelanja dalam pendapatan, menyimpan dan menyelesaikan misi boleh menambah bonus. Skor ini berasingan daripada kesejahteraan. Bawah 18 tahun, lihat markah elaun di Misi.';

  @override
  String get glossaryWellbeingTitle => 'Kesejahteraan isi rumah';

  @override
  String get glossaryWellbeingMeaning =>
      'Kesihatan, Tekanan dan Kegembiraan menggambarkan keadaan isi rumah. Kesihatan dan Kegembiraan lebih tinggi serta Tekanan lebih rendah adalah lebih baik.';

  @override
  String get glossaryWellbeingGame =>
      'Keperluan asas, tekanan kewangan dan pilihan senario mempengaruhi meter ini. Semak ringkasan akhir bulan untuk memahami perubahan.';

  @override
  String get dashCareer => 'Kerjaya';

  @override
  String get dashBills => 'Bil';

  @override
  String get dashHistory => 'Sejarah';

  @override
  String get dashNet => 'Baki bersih bulanan sebelum peristiwa';

  @override
  String get dashNext => 'Bulan ini';

  @override
  String get dashLeft => 'Masih diperlukan';

  @override
  String get dashClear => 'Keperluan asas dipenuhi';

  @override
  String get dashQuest => 'Lihat misi anda';

  @override
  String get dashDue => 'Bil utiliti tertunggak';

  @override
  String get dashLevel => 'Tahap';

  @override
  String get dashFinance => 'Pelan bulanan';

  @override
  String get dashNetHelp =>
      'Baki bank ialah wang anda sekarang. Baki bersih bulanan menganggarkan lebihan atau kekurangan selepas pendapatan, pembelian, bil dan bayaran balik, sebelum peristiwa mengejut.';

  @override
  String get dashScoreHelp =>
      'Penuhi keperluan asas, berbelanja mengikut pendapatan dan selesaikan misi untuk meningkatkan skor pada akhir bulan.';

  @override
  String get levelTier => 'Kumpulan isi rumah';

  @override
  String levelNext(String xp, String level) {
    return '$xp XP lagi ke tahap $level';
  }

  @override
  String get levelStrong => 'Bulan berturut-turut dengan skor 80 ke atas';

  @override
  String get levelLow => 'Bulan berturut-turut dengan skor bawah 35';

  @override
  String get shortfallTitle => 'Kekurangan wang bulanan';

  @override
  String get shortfallMeaning =>
      'Jumlah perbelanjaan yang melebihi pendapatan anda dalam sebulan.';

  @override
  String get shortfallGame =>
      'Jika pendapatan RM 2,000 dan perbelanjaan RM 2,150, anda kekurangan RM 150. Anda perlu menggunakan RM 150 daripada baki atau simpanan.';

  @override
  String get deficitTitle => 'Defisit';

  @override
  String get deficitMeaning =>
      'Defisit berlaku apabila perbelanjaan melebihi pendapatan. Kekurangan wang ialah jumlah perbezaannya.';

  @override
  String get deficitGame =>
      'Baki bersih bulanan −RM 150 bermaksud defisit. Jika baki awal RM 500, anda masih ada RM 350. Defisit tidak semestinya menyebabkan muflis.';

  @override
  String get dashWorkHelp =>
      'Bandingkan gaji dan beban kerja sebelum menerima syif. Belajar sambil bekerja atau membuat dua kerja menambah Stres pada akhir bulan.';

  @override
  String get dashStudyHelp =>
      'Semak yuran dan pembiayaan sebelum mendaftar. Pinjaman PTPTN masih perlu dibayar jika anda menarik diri.';

  @override
  String get coachSkip => 'Langkau langkah';

  @override
  String get coachShow => 'Tunjukkan';

  @override
  String get coachPlan =>
      'Tekan baki bank, bandingkan dengan unjuran baki bersih bulanan dan tutup pelan. Simpan sedikit untuk kecemasan.';

  @override
  String get coachBillTitle => 'Jelaskan bil anda';

  @override
  String get coachBill =>
      'Buka Bil, bayar baki tertunggak dan tekan Teruskan. Unjuran sudah merangkumi bil ini.';

  @override
  String get coachStore =>
      'Buka Seri Pagi untuk membeli barang dapur. Utamakan makanan dan kesihatan untuk menjaga Skor Bajet dan Kesihatan.';

  @override
  String get coachTeen =>
      'Buka Seri Pagi. Keluarga anda membayar bil, jadi tentukan jumlah elaun yang ingin disimpan.';

  @override
  String get coachCompare =>
      'Bandingkan harga dua barang. Tekan barang yang anda mampu beli dan tambah ke bakul.';

  @override
  String get coachBasket =>
      'Semak bakul anda. Lihat unjuran baki dan keperluan yang belum dipenuhi, kemudian ubah kuantiti atau bayar.';

  @override
  String get coachPurchases =>
      'Buka pembelian bulan ini. Semak perbelanjaan dan cuba bayaran balik jika mahu. Kembali ke sini selepas selesai.';

  @override
  String get coachWellbeing =>
      'Tekan meter. Buka panduan skor untuk melihat kaitan antara Kesihatan, Stres dan Kegembiraan. Tutup panel untuk meneruskan.';

  @override
  String get coachQuest =>
      'Tekan misi membeli-belah yang ditunjukkan dan selesaikannya untuk XP. Cuba jawapan lain jika tersilap.';

  @override
  String get coachAsset =>
      'Buka aset yang ditunjukkan. Semak kos bulanannya sebelum menentukan kemampuan anda. Tutup butiran untuk meneruskan.';

  @override
  String get coachEnd =>
      'Anda masih boleh membeli-belah atau melaras perbelanjaan. Tamatkan bulan, bandingkan pilihan peristiwa dan cuba lagi untuk melihat perubahan skor.';

  @override
  String get coachPaid => 'Bil dijelaskan';

  @override
  String get coachSpent => 'Pembelian setakat ini';

  @override
  String get coachEarned => 'Misi selesai';

  @override
  String get coachNeeds => 'Masih diperlukan';

  @override
  String get coachHint =>
      'Latihan sahaja. Isi rumah yang disimpan tidak berubah.';

  @override
  String get dashBillZero => 'Tiada bil utiliti';

  @override
  String get guideJob =>
      'Buka profil kerjaya untuk menyemak kemajuan kenaikan pangkat. Untuk bertukar kerja, pilih pekerjaan dan jawab soalan temu duga.';

  @override
  String get guideShifts =>
      'Semak tawaran kerja sambilan dan gaji bulanan. Berhenti kerja sambilan jika Stres tambahan melebihi manfaat pendapatan.';

  @override
  String get guideStudy =>
      'Pilih kelayakan dan institusi. Ijazah sarjana memerlukan ijazah pertama yang lengkap.';

  @override
  String get guideStudyCost =>
      'Bandingkan yuran bulanan dengan unjuran anda. Semak jumlah pembiayaan yang diluluskan sebelum mengesahkan.';

  @override
  String get guideQuote =>
      'Buka tawaran yang layak dan masukkan jumlah. Ubah tempoh untuk membandingkan bayaran bulanan dan jumlah faedah.';

  @override
  String get guideLoan =>
      'Semak bulan bayaran pertama dan baki bajet. Anda boleh menutup sebut harga tanpa membuat pinjaman.';

  @override
  String get guideAsset =>
      'Semak sama ada anda menyewa, memiliki sepenuhnya atau masih membayar ansuran. Bayaran bulanan mengurangkan baki untuk keperluan lain.';

  @override
  String get guideSale =>
      'Sebelum menjual atau menamatkan sewaan, semak pilihan rumah dan pengangkutan. Menukar rumah boleh mengubah bil utiliti.';

  @override
  String get monthlyGoals => 'Misi Bulanan';

  @override
  String get badgeCollection => 'Pencapaian';

  @override
  String get badgeHelp =>
      'Setiap lencana hanya boleh diperoleh sekali bagi setiap isi rumah. Simpanan mengambil kira lebihan selepas keperluan asas dan menolak defisit. Wang permulaan dan pinjaman tidak dikira.';

  @override
  String get badgeEarned => 'Dibuka pada bulan';

  @override
  String get badgeProgress => 'Dalam proses';

  @override
  String get badgeLater => 'Tersedia mulai umur 18 tahun';

  @override
  String get badgeNew => 'Pencapaian baharu';

  @override
  String get questTiming =>
      'Perbandingan harga beras atau makan tengah hari memberi XP serta-merta. XP misi lain diberi pada akhir bulan.';

  @override
  String get questLoanA => 'RM50 × 24';

  @override
  String get questLoanB => 'RM75 × 15';

  @override
  String get questPractice => 'Cuba cabaran ini';

  @override
  String get questPracticeInfo =>
      'Latihan sahaja. Tiada wang akan dibelanjakan.';

  @override
  String get questSwapQ =>
      'Bakul anda mengandungi 5 kg beras berharga RM28. Pilihan mana mengekalkan sekurang-kurangnya 5 kg dengan kos lebih rendah?';

  @override
  String get questSwapWhy =>
      'Pek 5 kg menjimatkan RM5 dengan kuantiti yang sama.';

  @override
  String get questStudyQ =>
      'Yuran ialah RM500. Pelan mana meninggalkan baki bayaran yang lebih kecil bulan ini?';

  @override
  String get questStudyA => 'Geran RM200 + bantuan keluarga RM150';

  @override
  String get questStudyB => 'Biasiswa RM300';

  @override
  String get questStudyWhy =>
      'Bantuan gabungan meninggalkan baki RM150. Biasiswa sahaja meninggalkan baki RM200.';

  @override
  String get questLoanQ =>
      'Dua tawaran memberi jumlah yang sama. Yang mana lebih murah secara keseluruhan?';

  @override
  String get questLoanWhy =>
      'RM50 × 24 ialah RM1,200. RM75 × 15 ialah RM1,125, menjimatkan RM75.';

  @override
  String get questCostNote => 'Simpanan bulanan sebelum peristiwa';

  @override
  String get questDue => 'Ganjaran pada akhir bulan';

  @override
  String get questAgeHint => 'Had perbelanjaan membeli-belah';

  @override
  String get questPaid => 'XP diberikan';

  @override
  String get questBenefit => 'Semak pilihan anda dan cuba lagi.';

  @override
  String get missionSave10 => 'Penyimpan konsisten';

  @override
  String get missionSave10Help =>
      'Penuhi keperluan asas dan simpan sekurang-kurangnya 10% pendapatan selepas peristiwa.';

  @override
  String get missionPayBills => 'Bil terurus';

  @override
  String get missionPayBillsHelp =>
      'Jelaskan keseluruhan bil utiliti rumah semasa.';

  @override
  String get missionInterview => 'Kembali mencari kerja';

  @override
  String get missionInterviewHelp =>
      'Lengkapkan temu duga kerja dari Utama. Kedua-dua keputusan diterima.';

  @override
  String get missionCalmMonth => 'Ruang untuk bertenang';

  @override
  String get missionCalmMonthHelp =>
      'Penuhi keperluan asas, berbelanja mengikut pendapatan dan kurangkan Stres pada akhir bulan.';

  @override
  String get missionEmergency => 'Sedia menghadapi kejutan';

  @override
  String get missionEmergencyHelp =>
      'Penuhi keperluan asas dan pastikan baki bersih bulanan tidak negatif selepas peristiwa.';

  @override
  String get missionBasketSwap => 'Bakul lebih murah';

  @override
  String get missionBasketSwapHelp =>
      'Tukar barang dalam bakul latihan untuk mengurangkan kos tanpa mengurangkan kuantiti.';

  @override
  String get missionFunding => 'Biayai pengajian';

  @override
  String get missionFundingHelp =>
      'Bandingkan dua pelan pembiayaan pengajian dan cari kekurangan yang lebih kecil.';

  @override
  String get missionRepayments => 'Teliti jumlah bayaran';

  @override
  String get missionRepaymentsHelp =>
      'Bandingkan jumlah bayaran balik bagi dua tawaran tanpa mengambil pinjaman.';

  @override
  String get missionSchoolLunchHelp =>
      'Beli bahan bekal atau pek snek sekolah dan simpan sehingga akhir bulan.';

  @override
  String get missionSchoolReadyHelp =>
      'Pilih satu barang sekolah bulan ini. Alat tulis, kasut atau beg sekolah diterima.';

  @override
  String get missionDayOutHelp =>
      'Buka dua pilihan hiburan berbeza untuk membandingkan kos bersiar-siar.';

  @override
  String get missionFaresHelp =>
      'Semak dua tambang berbeza daripada pilihan bas, tren dan e-panggilan.';

  @override
  String get missionCarePrices => 'Semak kos kesihatan';

  @override
  String get missionCarePricesHelp =>
      'Buka dua barang penjagaan kesihatan untuk membandingkan kos.';

  @override
  String get missionSubscriptions => 'Semak kos berulang';

  @override
  String get missionSubscriptionsHelp =>
      'Semak dua harga langganan berbeza di Kedai.';

  @override
  String get missionTechPrices => 'Teknologi mengikut bajet';

  @override
  String get missionTechPricesHelp =>
      'Semak harga tiga barang teknologi berbeza.';

  @override
  String get missionMealCost => 'Makan di rumah atau pesan';

  @override
  String get missionMealCostHelp =>
      'Buka satu pilihan makanan dan satu pilihan penghantaran untuk membandingkan kos.';

  @override
  String get missionReviewPlan => 'Kenali bajet anda';

  @override
  String get missionReviewPlanHelp =>
      'Tekan baki bank di Utama dan semak pelan bulanan.';

  @override
  String get missionStudyCheck => 'Semak kos pendidikan';

  @override
  String get missionStudyCheckHelp =>
      'Buka Pendidikan di Utama untuk menyemak yuran dan pembiayaan.';

  @override
  String get medalFirstThousand => 'Seribu Pertama';

  @override
  String get medalFirstThousandHelp =>
      'Kumpul simpanan RM1,000 daripada bulan yang selesai.';

  @override
  String get medalTenThousand => 'Lima angka';

  @override
  String get medalTenThousandHelp =>
      'Kumpul simpanan RM10,000 daripada bulan yang selesai.';

  @override
  String get medalDebtFree => 'Bebas Hutang';

  @override
  String get medalDebtFreeHelp =>
      'Langsaikan baki pinjaman, ansuran atau PTPTN terakhir.';

  @override
  String get medalGraduate => 'Graduan';

  @override
  String get medalGraduateHelp =>
      'Tamatkan program pengajian tinggi semasa bermain.';

  @override
  String get medalPromotion => 'Mendaki Tangga Kerjaya';

  @override
  String get medalPromotionHelp => 'Terima kenaikan pangkat.';

  @override
  String get medalBalanced => 'Hidup Seimbang';

  @override
  String get medalBalancedHelp =>
      'Akhiri tiga bulan berturut-turut dengan Kesihatan dan Kegembiraan sekurang-kurangnya 60 dan Stres tidak melebihi 40.';

  @override
  String get medalRecovery => 'Bangkit Semula';

  @override
  String get medalRecoveryHelp =>
      'Dapatkan kerja semasa mencari pekerjaan selepas kehilangan kerja.';

  @override
  String get medalReserve => 'Sedia Menghadapi Kecemasan';

  @override
  String get medalReserveHelp =>
      'Kumpul simpanan untuk tiga bulan keperluan asas isi rumah semasa.';

  @override
  String get missionDebt => 'Semak bayaran balik';

  @override
  String get missionDebtHelp =>
      'Buka Pinjaman peribadi di Bank Seri Makmur dalam Kedai untuk menyemak bayaran balik hutang anda.';

  @override
  String get townWorkshop => 'Bengkel pembaikan';

  @override
  String get townThrift => 'Kedai barangan terpakai';

  @override
  String get townFun => 'Pusat hiburan';

  @override
  String get townDirectory => 'Semua kedai';

  @override
  String get townBenefits => 'Kesan belanja pada hujung bulan';

  @override
  String get townLimit =>
      'Setiap jenis barang dikira sekali sebulan. Belanja boleh mengubah setiap meter sehingga 4 mata.';

  @override
  String get townPrior => 'Peristiwa lalu';

  @override
  String get townNext => 'Bulan depan';

  @override
  String get townLater => 'Bulan ini';

  @override
  String get townSolved =>
      'Urusan komputer riba selesai di Kedai. Tiada caj lawatan.';

  @override
  String get townFixed => 'Komputer riba yang dibaiki boleh digunakan semula.';

  @override
  String get townBattery =>
      'Bateri komputer riba terpakai anda perlu diservis.';

  @override
  String get townWarranty =>
      'Komputer riba baharu anda disertakan bantuan persediaan.';

  @override
  String get townDelay =>
      'Lawatan juruteknik dijadualkan. Baiki atau beli komputer riba terpakai di Kedai untuk mengelakkan caj dan gangguan.';

  @override
  String get townFridge =>
      'Peti sejuk yang berfungsi memudahkan perancangan makanan.';

  @override
  String get townTrip =>
      'Perlu satu lagi perjalanan untuk mengambil barang dapur yang disimpan.';

  @override
  String get townLaptop => 'Komputer riba rosak';

  @override
  String get townStudy =>
      'Komputer riba anda tidak boleh dicas ketika ada tugasan. Bagaimana anda akan meneruskan pembelajaran?';

  @override
  String get townWork =>
      'Komputer riba anda tidak boleh dicas pada minggu yang sibuk. Apa tindakan anda?';

  @override
  String get townPort => 'Baiki port pengecasan';

  @override
  String get townService =>
      'Bengkel membaiki komputer riba anda dalam dua hari.';

  @override
  String get townBuyUsed => 'Beli komputer riba terpakai';

  @override
  String get townUsed =>
      'Anda menyambung kerja hari ini dengan komputer riba terpakai.';

  @override
  String get townBuyNew => 'Beli yang baharu dengan waranti';

  @override
  String get townBought =>
      'Anda memilih komputer riba baharu dengan khidmat sokongan.';

  @override
  String get townBorrow => 'Pinjam komputer riba dan tangguhkan pembaikan';

  @override
  String get townBorrowed =>
      'Anda meminjam komputer riba untuk bulan ini. Pergi ke bengkel atau kedai barangan terpakai bulan depan untuk mengelakkan caj lawatan.';

  @override
  String get townCredit => 'Keperluan dapur dipenuhi';

  @override
  String get townAlternative => 'Bandingkan pilihan komputer riba';

  @override
  String get townKept => 'Sudah dikira bulan ini';

  @override
  String get townSingle => '1 unit';

  @override
  String get townAdd => 'Tambah ke bakul';

  @override
  String get townVisit => '1 sesi';

  @override
  String get townTime => '1 jam';

  @override
  String get townInstantNoodles => 'Mi segera';

  @override
  String get townInstantNoodlesInfo =>
      'Lima hidangan ringkas apabila bajet terhad.';

  @override
  String get townPremiumRice => 'Beras wangi premium';

  @override
  String get townPremiumRiceInfo =>
      'Beras beraroma. Memenuhi keperluan yang sama seperti beras 5 kg lain.';

  @override
  String get townFrozenMeal => 'Nasi ayam sejuk beku';

  @override
  String get townFrozenMealInfo =>
      'Hidangan siap untuk waktu petang yang sibuk.';

  @override
  String get townFreshFruit => 'Bakul buah tempatan';

  @override
  String get townFreshFruitInfo => 'Pisang, mangga dan epal untuk dikongsi.';

  @override
  String get townTofu => 'Tauhu segar';

  @override
  String get townTofuInfo => 'Pilihan murah untuk masakan di rumah.';

  @override
  String get townRolledOats => 'Oat keping';

  @override
  String get townRolledOatsInfo => 'Sediakan beberapa sarapan di rumah.';

  @override
  String get townLaptopRepair => 'Baiki komputer riba';

  @override
  String get townLaptopRepairInfo =>
      'Baiki port pengecasan dan terus gunakan komputer riba anda.';

  @override
  String get townShoeRepair => 'Baiki kasut';

  @override
  String get townShoeRepairInfo =>
      'Baiki sepasang kasut lama untuk terus dipakai.';

  @override
  String get townUsedLaptop => 'Komputer riba terpakai';

  @override
  String get townUsedLaptopInfo =>
      'Komputer riba terpakai yang telah diuji untuk belajar atau bekerja.';

  @override
  String get townUsedBackpack => 'Beg galas terpakai';

  @override
  String get townUsedBackpackInfo =>
      'Beg bertampal yang kukuh. Dikira sebagai keperluan sekolah.';

  @override
  String get townKaraoke => 'Sesi karaoke';

  @override
  String get townKaraokeInfo => 'Menyanyi bersama rakan selama sejam.';

  @override
  String get townRollerSkating => 'Luncur roda';

  @override
  String get townRollerSkatingInfo =>
      'Sejam di gelanggang termasuk sewa kasut roda.';

  @override
  String get townStudyDelay =>
      'Akses komputer yang terhad mengganggu pelajaran. Baiki atau beli komputer riba terpakai di Kedai untuk mengelakkan caj lawatan dan tugasan tertunggak.';

  @override
  String get townAvoid =>
      'Simpan pembelian ini hingga hujung bulan untuk mengelakkan caj lawatan dan gangguan.';

  @override
  String get townCalled =>
      'Caj lawatan dikenakan kerana komputer riba masih perlu dibaiki.';

  @override
  String get shelfCompare => 'Bandingkan';

  @override
  String get shelfVersus => 'Bandingkan pilihan';

  @override
  String get shelfOther => 'Bandingkan dengan';

  @override
  String get shelfLowest => 'Harga terendah';

  @override
  String shelfLess(String item, String amount) {
    return '$item lebih murah sebanyak $amount.';
  }

  @override
  String get shelfSame => 'Harga kedua-dua pilihan sama.';

  @override
  String get shelfNet => 'Baki bersih bulanan jika tambah satu';

  @override
  String shelfSwap(String item, String amount) {
    return 'Tukar kepada $item dan jimat $amount';
  }

  @override
  String get shelfRice =>
      'Ketiga-tiga pek 5 kg memenuhi keperluan dapur yang sama.';

  @override
  String shelfAdded(String item) {
    return '$item ditambah ke dalam bakul';
  }

  @override
  String get shelfDetails => 'Butiran';

  @override
  String get shelfHousing => 'Sewa bulanan';

  @override
  String get shelfUpfront => 'Harga penuh';

  @override
  String get shelfWellbeing => 'Mata tambahan pada hujung bulan';

  @override
  String get shelfNoChange => 'Tiada perubahan';

  @override
  String get homeLight => 'Pencahayaan suasana';

  @override
  String get homeClock => 'Ikut waktu peranti';

  @override
  String get homeDay => 'Siang';

  @override
  String get homeDusk => 'Senja';

  @override
  String get homeNight => 'Malam';

  @override
  String get homeUnsettled => 'Tiada kediaman tetap';

  @override
  String get homeFamily => 'Rumah keluarga';

  @override
  String get moodSteady => 'Stabil';

  @override
  String get moodCheerful => 'Ceria';

  @override
  String get moodWorried => 'Risau';

  @override
  String get moodTired => 'Letih';

  @override
  String get moodLow => 'Kurang ceria';

  @override
  String get moodDisappointed => 'Kecewa';

  @override
  String get moodExcited => 'Teruja';

  @override
  String get moodProud => 'Bangga';

  @override
  String get moodCelebrating => 'Gembira meraikan kejayaan';

  @override
  String get moodSteadyTip =>
      'Perhatikan kesan pilihan anda terhadap ketiga-tiga skor.';

  @override
  String get moodCheerfulTip =>
      'Kegembiraan yang tinggi atau keseimbangan ketiga-tiga skor menceriakan anda.';

  @override
  String get moodWorriedTip =>
      'Tekanan tinggi. Semak beban kerja dan perbelanjaan asas anda.';

  @override
  String get moodTiredTip =>
      'Kesihatan rendah. Semak kemampuan anda untuk membeli barangan dapur dan mendapatkan rawatan.';

  @override
  String get moodLowTip =>
      'Kegembiraan rendah. Cari aktiviti yang menyeronokkan dan mampu dibiayai.';

  @override
  String get moodGraduation => 'Anda telah tamat pengajian!';

  @override
  String get moodPromotion => 'Anda telah menerima kenaikan pangkat!';

  @override
  String get reviewWork => 'Kerja dan pendidikan';

  @override
  String get reviewMoney => 'Bajet bulan pertama';

  @override
  String get reviewStarting => 'Simpanan awal';

  @override
  String get reviewIncome => 'Pendapatan bulanan';

  @override
  String get reviewAvailable => 'Baki selepas keperluan asas';

  @override
  String get reviewShort => 'Kekurangan bulanan';

  @override
  String get reviewBefore =>
      'Anggaran sebelum belanja tambahan dan peristiwa hidup.';

  @override
  String get reviewBase =>
      'Anggaran mengikut harga asas. Kos sebenar mungkin berubah.';

  @override
  String get reviewAllowance => 'Elaun pelajar';

  @override
  String get reviewSalary => 'Gaji asas';

  @override
  String get reviewFees => 'Yuran pengajian';

  @override
  String get reviewWorkload => 'Beban kerja sebulan';

  @override
  String get reviewIncluded => 'Pendapatan bulanan termasuk gaji sambilan.';

  @override
  String get reviewStudy => 'Sedang belajar';

  @override
  String get reviewStudyProgress => 'Bulan selesai';

  @override
  String get reviewSupport => 'Biasiswa';

  @override
  String get reviewPTPTN => 'Baki PTPTN';

  @override
  String get reviewNext =>
      'Pilih untuk bekerja atau melanjutkan pelajaran apabila bermula. Pendapatan bergantung pada pilihan anda.';

  @override
  String get reviewSchool =>
      'Keluarga menanggung yuran sekolah, barangan dapur dan penjagaan kesihatan. Rancang perbelanjaan dan simpanan elaun anda.';

  @override
  String get reviewRange => 'Julat gaji bulanan';

  @override
  String get reviewOffer =>
      'Gaji dan simpanan sebenar akan ditetapkan apabila anda bermula.';

  @override
  String get reviewAgeStart => 'Titik permulaan anda';

  @override
  String get reviewHousing => 'Kediaman';

  @override
  String get reviewVehicle => 'Kenderaan';

  @override
  String get reviewYear => 'Tahun';

  @override
  String get reviewEdit => 'Tukar avatar';

  @override
  String get reviewNew => 'Pilih cara untuk bermula';

  @override
  String get reviewBegin => 'Memulakan isi rumah…';

  @override
  String get balanceMissing =>
      'Penuhi semua keperluan asas untuk mencapai 80. Kekurangan menambah sekurang-kurangnya 1 Tekanan sebelum pemulihan.';

  @override
  String get balanceShort =>
      'Defisit belanja biasa meningkatkan Tekanan. Semak kos tetap bulan depan sebelum membeli barangan tambahan.';

  @override
  String get balanceWarning =>
      'Tawaran kenaikan pangkat ditangguhkan sepanjang tempoh amaran kerja.';

  @override
  String get reviewNoCredential => 'Tiada rekod';

  @override
  String get reviewFailed =>
      'Gagal memulakan isi rumah. Pilihan anda masih ada. Cuba lagi.';

  @override
  String get avatarPick => 'Pilih avatar anda';

  @override
  String get avatarRandom => 'Pilih avatar secara rawak';

  @override
  String get avatarEdit => 'Tukar avatar';

  @override
  String get avatarSave => 'Simpan';

  @override
  String get avatarMalayM => 'Lelaki Melayu';

  @override
  String get avatarMalayF => 'Wanita Melayu';

  @override
  String get avatarChineseM => 'Lelaki Cina';

  @override
  String get avatarChineseF => 'Wanita Cina';

  @override
  String get avatarIndianM => 'Lelaki India';

  @override
  String get avatarIndianF => 'Wanita India';

  @override
  String get avatarIndigenousM => 'Lelaki peribumi Malaysia Timur';

  @override
  String get avatarIndigenousF => 'Wanita peribumi Malaysia Timur';

  @override
  String get dineInclusive => 'Termasuk caj';

  @override
  String get dineFast => 'Makanan segera';

  @override
  String get dineCasual => 'Restoran santai';

  @override
  String get dineMenu => 'Jumlah harga menu';

  @override
  String get dineService => 'Caj perkhidmatan (10%)';

  @override
  String get dineTax => 'Cukai perkhidmatan (6%)';

  @override
  String get dineNone => 'Tiada caj perkhidmatan atau SST';

  @override
  String get dineFinal => 'Jumlah perlu dibayar';

  @override
  String get dineCheck => 'Lihat resit';

  @override
  String get dineRates =>
      'Kedua-dua caj berdasarkan harga menu. Cukai perkhidmatan tidak meliputi caj perkhidmatan.';

  @override
  String get dineOnce =>
      'Setiap restoran mempengaruhi kesejahteraan sekali sebulan walaupun anda memesan berulang kali.';

  @override
  String get netPay => 'Gaji bersih';

  @override
  String get paySlip => 'Slip gaji bulanan';

  @override
  String get payIncome => 'Pendapatan bersih';

  @override
  String get payGross => 'Gaji kasar';

  @override
  String get payShift => 'Gaji sambilan';

  @override
  String get payEpf => 'KWSP pekerja';

  @override
  String get paySocso => 'PERKESO';

  @override
  String get payEis => 'SIP';

  @override
  String get payPcb => 'Anggaran cukai (PCB)';

  @override
  String get payTotal => 'Jumlah potongan';

  @override
  String get payEmployer => 'KWSP majikan';

  @override
  String get paySaved => 'Simpanan KWSP';

  @override
  String get payRetirement => 'Simpanan persaraan';

  @override
  String get payEducation => 'Baki pendidikan';

  @override
  String get payCredit => 'Caruman bulan ini';

  @override
  String get payRelief => 'Anggaran pendapatan bercukai tahunan';

  @override
  String get payMore => 'Bagaimana ini dikira?';

  @override
  String get payNote =>
      'Anggaran permainan untuk pemastautin Malaysia mengikut kadar cukai 2025. Gaji semasa daripada semua pekerjaan diunjurkan untuk 12 bulan. Selepas pelepasan individu, KWSP dan keselamatan sosial, kadar progresif dan rebat individu digunakan. Cukai dibahagi 12. Elaun dikecualikan. Potongan sebenar mungkin berbeza.';

  @override
  String get payFundNote =>
      'Baki daripada bulan sebelumnya. Pada akhir bulan, kedua-dua caruman KWSP dikreditkan sekali. Dalam permainan ini, 3% gaji masuk ke simpanan pendidikan dan selebihnya ke persaraan. Caruman majikan tidak mengurangkan gaji anda.';

  @override
  String get payOffer => 'Anggaran julat gaji bersih';

  @override
  String get payAfter => 'Selepas potongan';

  @override
  String get payAllowance => 'Tiada potongan gaji ke atas elaun anda.';

  @override
  String get payChange => 'Perubahan gaji bersih';

  @override
  String get payForecast => 'Anggaran pendapatan bersih';

  @override
  String get payDeduct => 'Potongan gaji';

  @override
  String get payStudy => 'Elaun dan gaji bersih';

  @override
  String get dishRotiCanai => 'Roti canai';

  @override
  String get dishRotiCanaiDetails => 'Roti rangup bersama semangkuk kuah dal.';

  @override
  String get dishMeeGoreng => 'Mi goreng';

  @override
  String get dishMeeGorengDetails => 'Mi goreng bersama telur mata.';

  @override
  String get dishTehTarik => 'Teh tarik';

  @override
  String get dishTehTarikDetails => 'Teh susu yang ditarik hingga berbuih.';

  @override
  String get dishChickenCombo => 'Kombo ayam goreng';

  @override
  String get dishChickenComboDetails =>
      'Ayam goreng rangup, kentang goreng dan minuman.';

  @override
  String get dishChickenBurger => 'Burger ayam';

  @override
  String get dishChickenBurgerDetails =>
      'Ayam rangup, tomato dan salad dalam roti bakar.';

  @override
  String get dishChickenWrap => 'Balutan ayam panggang';

  @override
  String get dishChickenWrapDetails =>
      'Ayam panggang dan sayur segar dalam tortilla.';

  @override
  String get dishFries => 'Kentang goreng';

  @override
  String get dishFriesDetails => 'Sebungkus kentang goreng rangup.';

  @override
  String get dishSoda => 'Minuman berkarbonat';

  @override
  String get dishSodaDetails => 'Minuman berkarbonat dengan ais.';

  @override
  String get dishFamilyBucket => 'Set ayam keluarga';

  @override
  String get dishFamilyBucketDetails =>
      'Satu baldi ayam goreng untuk dikongsi.';

  @override
  String get dishChickenChop => 'Ayam panggang sos lada hitam';

  @override
  String get dishChickenChopDetails =>
      'Ayam panggang dengan sos lada hitam dan salad.';

  @override
  String get dishFishChips => 'Ikan dan kentang goreng';

  @override
  String get dishFishChipsDetails =>
      'Ikan celup tepung, kentang goreng dan hirisan lemon.';

  @override
  String get dishNasiKerabu => 'Nasi kerabu';

  @override
  String get dishNasiKerabuDetails =>
      'Nasi bunga telang dengan ayam, ulam dan keropok.';

  @override
  String get dishGrilledSalmon => 'Salmon panggang';

  @override
  String get dishGrilledSalmonDetails =>
      'Salmon panggang dengan brokoli dan sayur panggang.';

  @override
  String get dishMushroomPasta => 'Karbonara cendawan';

  @override
  String get dishMushroomPastaDetails => 'Spageti dengan sos cendawan berkrim.';

  @override
  String get dishLavaCake => 'Kek lava coklat';

  @override
  String get dishLavaCakeDetails =>
      'Kek coklat suam dengan coklat cair di tengah.';

  @override
  String get dishLemonTea => 'Teh lemon ais';

  @override
  String get dishLemonTeaDetails =>
      'Teh hitam berais dengan hirisan lemon segar.';

  @override
  String get expressRates => 'Harga termasuk 6% cukai perkhidmatan (SST).';

  @override
  String get seriRates =>
      'Harga termasuk 10% caj perkhidmatan dan 6% cukai perkhidmatan (SST).';

  @override
  String get coverTitle => 'Insurans';

  @override
  String get coverBills => 'Premium insurans';

  @override
  String get coverOff => 'Tiada perlindungan dipilih';

  @override
  String get coverMedical => 'Perlindungan perubatan';

  @override
  String get coverVehicle => 'Perlindungan kenderaan';

  @override
  String get coverRenewal =>
      'Diperbaharui setiap bulan walaupun tiada tuntutan.';

  @override
  String get coverDetails => 'Butiran dan contoh';

  @override
  String get coverClinicEvent => 'Lawatan klinik tidak dijangka';

  @override
  String get coverCarEvent => 'Kerosakan kereta';

  @override
  String get coverMonthlyCost => 'Kos bulanan';

  @override
  String get coverStart =>
      'Pilih sebelum tamat bulan. Pelan diperbaharui setiap bulan sehingga anda mengubahnya. Premium tetap dibayar walaupun tiada kejadian.';

  @override
  String get coverHealthOnly =>
      'Hanya lawatan klinik yang tidak dijangka dilindungi. Pembelian di kedai dan penjagaan kesihatan rutin dikecualikan.';

  @override
  String get coverVehicleOnly =>
      'Meliputi kejadian kerosakan kereta bagi kedua-dua pilihan pembaikan. Ansuran dan kos pengangkutan lain dikecualikan. Tamat apabila kereta terakhir dijual.';

  @override
  String get coverNeedCar => 'Tersedia apabila isi rumah anda memiliki kereta.';

  @override
  String coverRate(String rate, String limit) {
    return 'Membayar $rate% sehingga $limit setiap kejadian';
  }

  @override
  String coverExample(String bill, String share) {
    return 'Jika bil ialah $bill, anda bayar $share serta premium.';
  }

  @override
  String get coverForecast => 'Baki bersih bulanan sebelum peristiwa';

  @override
  String get coverConfirm => 'Simpan pilihan';

  @override
  String get coverGame =>
      'Ringgit Savvy menetapkan premium, peratus perlindungan dan had bayaran untuk simulasi ini. Angka ini tidak diperoleh daripada syarikat insurans.';

  @override
  String get coverBill => 'Bil asal';

  @override
  String get coverPaid => 'Bayaran insurans';

  @override
  String get coverShare => 'Bahagian anda';

  @override
  String get coverNone =>
      'Tiada bil yang dilindungi bulan ini. Premium masih dikenakan.';

  @override
  String get coverUninsured =>
      'Anda membayar bil penuh. Bandingkan perlindungan pilihan dalam Aset untuk bulan seterusnya.';

  @override
  String coverBefore(String bill, String paid) {
    return 'Bil $bill · Insurans membayar $paid';
  }

  @override
  String coverChoice(String amount) {
    return 'Anda bayar $amount';
  }

  @override
  String get coachWages => 'Semak pendapatan bersih';

  @override
  String get coachSlip =>
      'Tekan slip gaji di bawah baki bank. Bandingkan gaji kasar dengan pendapatan bersih, kemudian tutup slip. Gunakan jumlah bersih untuk bajet.';

  @override
  String get coachCoverTitle => 'Berbaloikah perlindungan ini?';

  @override
  String get coachCover =>
      'Buka Insurans dan cuba perlindungan perubatan. Lihat perubahan baki bersih bulanan. Simpan pilihan atau tutup untuk teruskan.';

  @override
  String get questMenuTitle => 'Bandingkan bil restoran';

  @override
  String get questMenuHint =>
      'Buka satu hidangan di dua restoran berbeza. Bandingkan harga akhir termasuk caj.';

  @override
  String get questWagesTitle => 'Baca slip gaji anda';

  @override
  String get questWagesHint =>
      'Buka slip gaji di Utama untuk menyemak jumlah gaji yang boleh dibelanjakan.';

  @override
  String get questCoverTitle => 'Berapakah kos rawatan klinik?';

  @override
  String get questCoverHint =>
      'Berlatih menjumlahkan premium dan bahagian bil perubatan anda.';

  @override
  String get questCoverQ =>
      'Lawatan klinik berharga RM200. Pelan anda membayar 80% dan berharga RM30 sebulan. Berapakah perbelanjaan bulan ini termasuk premium?';

  @override
  String get questCoverWhy =>
      'Pelan membayar RM160. Anda bayar RM40 untuk rawatan dan RM30 untuk premium. Jika tiada kejadian pun, anda masih bayar RM30.';

  @override
  String get recapDining => 'Caj restoran dalam perbelanjaan';

  @override
  String get coverCompare => 'Dengan pilihan ini';

  @override
  String get coverNoPlan => 'Tanpa perlindungan';

  @override
  String get coverSpend => 'Selepas pembelian, pinjaman dan premium';

  @override
  String get glossSstTitle => 'SST / Cukai perkhidmatan';

  @override
  String get glossSstMeaning =>
      'Cukai perkhidmatan ialah cukai atas perkhidmatan tertentu. Caj perkhidmatan restoran ialah fi berasingan.';

  @override
  String get glossSstGame =>
      'Ayam Express mengenakan cukai 6%. Dapur Seri turut mengenakan caj 10%. Kedua-duanya berdasarkan harga menu. Bandingkan harga akhir pada setiap kad.';

  @override
  String get glossPcbTitle => 'PCB / Potongan Cukai Bulanan';

  @override
  String get glossPcbMeaning =>
      'Majikan memotong anggaran cukai pendapatan daripada gaji setiap bulan.';

  @override
  String get glossPcbGame =>
      'Permainan menggabungkan gaji pekerjaan untuk anggaran ini dan mengecualikan elaun. Buka slip gaji di Utama untuk melihat pengiraan.';

  @override
  String get glossSocsoTitle => 'PERKESO / SOCSO';

  @override
  String get glossSocsoMeaning =>
      'Caruman keselamatan sosial membantu melindungi pekerja daripada bencana pekerjaan dan keilatan.';

  @override
  String get glossSocsoGame =>
      'Slip gaji menunjukkan caruman pekerja. Perlindungan klinik pilihan di Aset adalah berasingan.';

  @override
  String get glossEisTitle => 'SIP / Sistem Insurans Pekerjaan';

  @override
  String get glossEisMeaning =>
      'Insurans pekerjaan membantu pekerja yang layak apabila kehilangan pekerjaan.';

  @override
  String get glossEisGame =>
      'Slip gaji merangkumi caruman ini. Kehilangan pekerjaan dalam permainan tidak memberikan bayaran SIP.';

  @override
  String get glossInsuranceTitle => 'Insurans dan premium';

  @override
  String get glossInsuranceMeaning =>
      'Premium ialah harga perlindungan. Polisi membayar sebahagian bil yang layak sehingga had tertentu. Anda membayar bakinya.';

  @override
  String get glossInsuranceGame =>
      'Bandingkan premium bulanan dengan bahagian bil luar jangka dalam Aset. Perlindungan diperbaharui sehingga anda mengubahnya. Tiada bayaran jika tiada bil. Ringgit Savvy menggunakan kadar insurans rekaan untuk latihan belanjawan.';

  @override
  String get workMonth => 'Bulan';

  @override
  String get workLoadLabel => 'Beban kerja';

  @override
  String get workLimit => 'Dua komitmen sedang aktif.';

  @override
  String get workStudyLimit => 'Lepaskan kerja sambilan sebelum belajar.';

  @override
  String get cloudSaveConflict =>
      'Simpanan yang lebih baharu wujud. Muat semula untuk menggunakan versi awan. Perubahan yang belum disegerakkan akan hilang.';

  @override
  String get accountChangedLoading => 'Akaun bertukar semasa data dimuatkan.';

  @override
  String get historyUnavailable => 'Sejarah tidak tersedia.';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Terma & Syarat';

  @override
  String get settingsTermsAndConditions => 'Terma & Syarat';

  @override
  String get termsIntro =>
      'CRYPT ialah aplikasi peringkat awal untuk menghubungkan orang secara langsung untuk perbualan. Anda bertanggungjawab untuk menggunakan aplikasi dengan sewajarnya dan untuk memastikan kelayakan akaun anda selamat.';

  @override
  String get termsConnectivity =>
      'CRYPT menggunakan perkhidmatan dalam talian untuk membantu peranti menemui dan mewujudkan sambungan. Ketersediaan dan tingkah laku sambungan mungkin berubah apabila aplikasi berkembang. Tolong jangan bergantung pada CRYPT sebagai satu-satunya cara komunikasi anda.';

  @override
  String get termsAgreement =>
      'Dengan meneruskan, anda mengesahkan bahawa anda telah membaca dan bersetuju untuk menggunakan CRYPT di bawah syarat ini.';

  @override
  String get agreeTerms => 'Saya bersetuju menerima Terma & Syarat';

  @override
  String get agreeAndContinue => 'Setuju dan teruskan';

  @override
  String get beforeYouStart => 'Sebelum Anda Mula';

  @override
  String get connected => 'Bersambung';

  @override
  String get connectFirstThenChat => 'Sambung dahulu, kemudian sembang';

  @override
  String get betaIntro =>
      'CRYPT ialah versi beta awal, jadi pengalaman mungkin bertambah baik dalam versi masa hadapan.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT berfungsi seperti walkie-talkie: kedua-dua orang perlu berada dalam talian dan membuka CRYPT pada masa yang sama untuk mewujudkan sambungan.';

  @override
  String get howToUseCrypt =>
      'Cara menggunakan CRYPT:\n1. Imbas kod QR CRYPT orang lain.\n2. Kedua-dua orang memerlukan CRYPT terbuka dan dalam talian.\n3. Tunggu sementara CRYPT mewujudkan sambungan P2P.\n4. Tunggu keadaan “Menyambung...” hilang dan sambungan diwujudkan.\n5. Setelah disambungkan, anda boleh mula berbual.';

  @override
  String get messageStorageExplanation =>
      'Mesej anda direka bentuk untuk bergerak terus antara peranti yang disambungkan. CRYPT tidak menyimpan mesej sembang anda pada pelayan kami. Pelayan pada masa ini membantu dengan sambungan dan isyarat, dan sejarah sembang tidak disimpan pada pelayan. Jika orang lain berada di luar talian, sambungan P2P semasa tidak boleh diwujudkan.';

  @override
  String get settingsAndSupportExplanation =>
      'Lawati Tetapan untuk menyesuaikan pengalaman CRYPT anda. Lebih banyak pilihan penyesuaian akan datang tidak lama lagi.\n\nMahu menyokong CRYPT? Anda boleh mendapatkan pilihan derma dalam Tetapan.';

  @override
  String get saving => 'Menyimpan...';

  @override
  String get continueToCrypt => 'Teruskan ke CRYPT';

  @override
  String get showSplashScreen => 'Tunjukkan skrin percikan';

  @override
  String get retry => 'Cuba semula';

  @override
  String get connectionFailed => 'Sambungan gagal';

  @override
  String get connectionFailedDetails =>
      'Sambungan gagal. Kedua-dua peranti mesti dalam talian dengan CRYPT terbuka untuk menyambung.';

  @override
  String get gallery => 'Galeri';

  @override
  String get alignQrCode => 'SELARKAN KOD QR';

  @override
  String get scanFromGallery => 'IMBAS DARI GALERI';

  @override
  String get couldNotScanImage => 'Tidak dapat mengimbas imej.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Tidak dapat berkongsi kod QR: $error';
  }

  @override
  String newContact(String username) {
    return 'Kenalan baharu: $username';
  }

  @override
  String get publicEncryptionKeyMissing => 'Kunci penyulitan awam anda tiada.';

  @override
  String get contactEncryptionKeyMissing => 'Kunci penyulitan kenalan tiada.';

  @override
  String get localEncryptionKeyMissing => 'Kunci penyulitan tempatan tiada.';

  @override
  String get noQrCodeFound => 'Tiada kod QR ditemui dalam imej ini.';

  @override
  String get shareQrCode => 'Kongsi Kod QR';

  @override
  String get welcome => 'Selamat datang';

  @override
  String get login => 'Log Masuk';

  @override
  String get signup => 'Daftar';

  @override
  String get settings => 'tetapan';

  @override
  String get chats => 'Sembang';

  @override
  String get typeMessage => 'Taip mesej...';

  @override
  String get send => 'Hantar';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Menyambung...';

  @override
  String get connectingP2p => 'Menyambung ke P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P belum siap.';

  @override
  String get searchLanguage => 'Cari bahasa...';

  @override
  String get language => 'Bahasa';

  @override
  String get forceEscapeSignOutTitle => 'PAKSA KELUAR?';

  @override
  String get forceEscapeSignOutContent =>
      'AMARAN: Semua data peranti akan dipadamkan.';

  @override
  String get cancel => 'Batal';

  @override
  String get wipeDevice => 'LAPKAN PERANTI';

  @override
  String get accountDestructionAlertTitle => 'PEMADAM AKAUN';

  @override
  String get accountDestructionWarning =>
      'AMARAN: Data peranti dan mesej jauh akan dipadamkan.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITIKAL: Kod yang salah mengunci sistem. Gunakan Kata Laluan Akaun anda atau Escape Kecemasan.';

  @override
  String verificationSecurityKey(String code) {
    return 'Kunci Keselamatan: $code';
  }

  @override
  String get copyDigitsHint => 'Salin 5 digit';

  @override
  String get codeMismatchNotice =>
      'Kod tidak sepadan. Masukkan Kata Laluan Utama anda atau tunggu 10 minit.';

  @override
  String get accountPasswordLabel => 'Kata Laluan Akaun';

  @override
  String get deleteEverythingPermanently => 'PADAM SEMUA';

  @override
  String get escapeAndPurgeDeviceData => 'Melarikan Diri & Padam Data';

  @override
  String get addContact => 'Tambah Kenalan';

  @override
  String get addContactConfirmation => 'Tambahkan kenalan ini?';

  @override
  String get noMessagesYet => 'Tiada mesej lagi';

  @override
  String get addNewContact => 'Kenalan Baru';

  @override
  String get usernameLabel => 'Nama pengguna';

  @override
  String get nicknameOptionalLabel => 'Nama panggilan (Pilihan)';

  @override
  String get add => 'Tambah';

  @override
  String get usernameCannotBeEmpty => 'Nama pengguna diperlukan';

  @override
  String contactAlreadyExists(String name) {
    return 'Kenalan \'$name\' sudah wujud.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Pengguna \'$name\' tidak ditemui. Rahsia yang dikongsi tidak tersedia.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Menambah $name!';
  }

  @override
  String get contacts => 'Kenalan';

  @override
  String get noContactsYet => 'Tiada kenalan lagi';

  @override
  String get securityLockoutActive => 'Kunci Keselamatan';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Terlalu banyak percubaan. Dikunci selama $minutes min.';
  }

  @override
  String get acknowledge => 'Akui';

  @override
  String get accessBlocked => 'Akses Disekat';

  @override
  String accessSuspended(int minutes) {
    return '5 perlawanan gagal. Digantung selama $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Buka kunci: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Percubaan yang tinggal: $count';
  }

  @override
  String get secureKeyPasscode => 'Kod Laluan Keselamatan';

  @override
  String get warningHardwareLockout =>
      'AMARAN: Kegagalan seterusnya mengunci keselamatan.';

  @override
  String get abort => 'batalkan';

  @override
  String get authenticate => 'Sahkan';

  @override
  String get searchPipelinesHint => 'Cari sambungan selamat...';

  @override
  String get zeroPipelinesDiscovered => 'Tiada sambungan ditemui.';

  @override
  String get processingDecryption => 'Menyahsulit...';

  @override
  String get decrypting => 'Menyahsulit...';

  @override
  String get decryptionError => '[Ralat Penyahsulitan]';

  @override
  String get cryptContainerSecure => 'BEKAS CRYPT SELAMAT';

  @override
  String get connectAnAccount => 'Sambungkan Akaun';

  @override
  String get username => 'Nama pengguna';

  @override
  String get password => 'Kata laluan';

  @override
  String get enterMasterSecurityPassword => 'Masukkan Kata Laluan Utama anda';

  @override
  String get pleaseFillAllFields => 'Isi semua medan';

  @override
  String get wrongUsernameOrPassword =>
      'Nama pengguna atau kata laluan yang salah';

  @override
  String loginError(String error) {
    return 'Ralat log masuk: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Tiada akaun? daftar';

  @override
  String get myIdentity => 'Identiti Saya';

  @override
  String get scanToAddMe => 'Imbas untuk menambah saya';

  @override
  String get shareProfileLink => 'Kongsi Profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Tambah saya di CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Imbas QR';

  @override
  String get invalidCryptQrFormat => 'Kod QR CRYPT tidak sah.';

  @override
  String get userScanned => 'Pengguna Diimbas!';

  @override
  String addingUser(String username) {
    return 'Menambah $username...';
  }

  @override
  String get defaultUser => 'pengguna';

  @override
  String get createAccount => 'Buat Akaun';

  @override
  String get keepPasswordSecureHint =>
      'Pastikan ia selamat. Kata laluan tidak boleh ditukar.';

  @override
  String get pleaseFillInAllFields => 'Isi semua medan';

  @override
  String get usernameExceedsLimit => 'Nama pengguna maks: 20 aksara';

  @override
  String get invalidUsernameCharacters =>
      'Gunakan huruf, nombor, _ atau - sahaja.';

  @override
  String get weakPasswordNotice =>
      'Gunakan 8+ aksara, 1 nombor, 1 huruf besar.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Tidak dapat menjana nama pengguna yang unik.';

  @override
  String get accountCreated => 'Akaun Dibuat';

  @override
  String yourUsernameIs(String username) {
    return 'nama pengguna anda:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Nama pengguna \'$chosen\' diambil.\n\nnama pengguna anda:\n\n$assigned\n\nSimpan untuk log masuk.';
  }

  @override
  String get continueText => 'teruskan';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Pembuatan identiti gagal: $error';
  }

  @override
  String get welcomeToCrypt => 'Selamat datang ke CRYPT';

  @override
  String get signupDescription =>
      'Cipta nama pengguna dan kata laluan untuk menjana kunci P2P.';

  @override
  String get chooseAUsername => 'Pilih nama pengguna';

  @override
  String get usernameHelperText =>
      'Jangan guna nama sebenar. Akhiran ditambah jika diambil.';

  @override
  String get masterAuthenticationRequired => 'Pengesahan Induk';

  @override
  String get verify => 'Sahkan';

  @override
  String get darkThemeMode => 'Tema Gelap';

  @override
  String get secureConversations => 'Perbualan Selamat';

  @override
  String get noActiveConversations =>
      'Tiada sembang aktif. Mulakan satu untuk mendayakan kunci.';

  @override
  String get logout => 'Log keluar';

  @override
  String get wipeDeviceAndEscape => 'LAPKAN PERANTI';

  @override
  String get falsePassword => 'Kata Laluan Salah';

  @override
  String accessSuspendedTimer(String time) {
    return 'Akses digantung. Cuba lagi dalam $time.';
  }

  @override
  String get selectSecureLockMethod => 'Pilih Kaedah Kunci';

  @override
  String get selectSecureLockDescription =>
      'Kunci dengan Cap Jari atau PIN 4 Digit?';

  @override
  String get fourDigitPin => 'PIN 4-Digit';

  @override
  String get fingerprintUnlock => 'Cap jari 🔓';

  @override
  String get supportSoloDeveloper => 'Pembangun Sokongan';

  @override
  String get supportIntro =>
      'Hei! 👋 Saya seorang pembangun solo bekerja keras pada CRYPT. Saya tidak mempunyai bajet atau pembiayaan korporat. Saya bergantung sepenuhnya pada kejujuran dan empati anda untuk terus menambah baik apl dan menjamin TIADA IKLAN SELAMANYA.';

  @override
  String get chooseSupportAmount => 'Pilih Harga Anda (Slaid untuk menyokong):';

  @override
  String get poorGang => 'Saya miskin geng 🥀✌️';

  @override
  String get launchOfferMinimum => 'Tawaran Pelancaran Minimum 🚀';

  @override
  String get buyMeCoffee => 'Belikan Saya Kopi ☕';

  @override
  String get superSupporter => 'Super Supporter 🔥';

  @override
  String get feature => 'Ciri';

  @override
  String get freeTier => 'Peringkat Percuma';

  @override
  String get premium => 'Premium';

  @override
  String get chatLocks => 'Kunci Sembang';

  @override
  String get maxOneRoom => 'Max 1 Bilik';

  @override
  String get unlimited => 'Tidak terhad';

  @override
  String get biometrics => 'Biometrik';

  @override
  String get disabled => '🚫 Kurang Upaya';

  @override
  String supportWithSats(String amount) {
    return 'Sokongan dengan $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ Tawaran pembayaran BOLT12 • Ketik untuk menyalin';

  @override
  String get boltOfferCopied => 'Tawaran pembayaran BOLT12 disalin';

  @override
  String get tapToCopyBoltOffer =>
      'Ketik untuk menyalin tawaran pembayaran BOLT12';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Arahan Mudah untuk Membuka Kunci:';

  @override
  String unlockInstructions(String username) {
    return '1. Bayar menggunakan Phoenix Wallet pada Android (minimum 7,500 untuk membuka kunci — lebih banyak sentiasa dihargai).\n2. Ambil tangkapan skrin skrin pengesahan transaksi anda yang berjaya.\n3. E-mel tangkapan skrin itu ke jounaidnadirmed@gmail.com dan beritahu saya nama pengguna akaun unik anda: \'$username\' supaya saya tahu siapa yang membayar.\n4. Taipkan apa sahaja dalam kotak di bawah untuk menyimpan permintaan anda pada peranti ini:';
  }

  @override
  String get supportRequestHint =>
      'Taip nama atau maklumat transaksi anda di sini...';

  @override
  String get maybeLater => 'Mungkin Nanti';

  @override
  String get submitProof => 'Serahkan Bukti';

  @override
  String get couldNotOpenWallet =>
      'Dompet tidak dapat dibuka. Salin kod di bawah.';

  @override
  String get proofSubmittedSnackbar =>
      'Bukti diserahkan. Semakan manual: 24–48 jam (hujung minggu tidak termasuk).';

  @override
  String get loadingChats => 'Memuatkan sembang...';

  @override
  String get noChatsYetTitle => 'Tiada sembang lagi';

  @override
  String get noChatsYetHint =>
      'Sembang bermula apabila anda mengimbas kod QR CRYPT orang lain. Buka halaman identiti anda untuk berkongsi halaman anda supaya mereka boleh mengimbasnya.';

  @override
  String get scanQrToStartChat => 'Imbas kod QR';

  @override
  String get noChatsMatchSearch =>
      'Tiada sembang yang sepadan dengan carian anda';

  @override
  String get noChatsMatchSearchHint =>
      'Cuba nama lain atau kosongkan carian untuk melihat setiap sembang.';

  @override
  String get requestSentTitle => 'Permintaan dihantar';

  @override
  String requestSentBody(String username) {
    return 'Permintaan anda pergi ke $username. Sila tunggu sementara mereka menerimanya.';
  }

  @override
  String get requestSentKeepOpen =>
      'Sembang dibuka sebaik sahaja mereka menerima. Pastikan CRYPT terbuka pada peranti ini supaya anda tidak terlepasnya.';

  @override
  String get requestSentGotIt => 'faham';

  @override
  String get scanCouldNotReadCode =>
      'Kod itu tidak dapat dibaca. Imbas kod QR CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'Kod itu tiada identiti orang itu. Imbas kod dari halaman identiti mereka.';

  @override
  String get scanOwnIdentityMissing =>
      'Kunci penyulitan anda sendiri tiada. Log keluar dan masuk semula, kemudian imbas semula.';

  @override
  String get noLightningWalletFound =>
      'Tiada dompet Lightning ditemui. Pasang satu, atau salin alamat dan tampalkannya ke dalam dompet.';

  @override
  String get settingsSectionAppearance => 'Penampilan';

  @override
  String get settingsSectionPrivacy => 'Privasi dan keselamatan';

  @override
  String get settingsSectionPremium => 'Premium';

  @override
  String get settingsSectionHelp => 'Bantuan dan undang-undang';

  @override
  String get settingsSectionAdministration => 'Pentadbiran';

  @override
  String get settingsSectionAccount => 'Akaun';

  @override
  String get settingsProtectTitle =>
      'Lindungi tetapan dengan kata laluan induk';

  @override
  String get settingsProtectSubtitle =>
      'Memerlukan kata laluan untuk mengakses tetapan';

  @override
  String get chatLockSetPinSubtitle =>
      'Ketik untuk menetapkan PIN anda sendiri untuk sembang ini';

  @override
  String get premiumTileTitle => 'Dapatkan Premium Sepanjang Hayat';

  @override
  String get premiumActiveSubtitle => 'Premium dihidupkan untuk akaun anda';

  @override
  String get premiumPendingSubtitle =>
      'Menunggu pentadbir menyemak tangkapan skrin anda';

  @override
  String get premiumHowItWorks => 'Cara premium berfungsi';

  @override
  String get reportProblemTitle => 'Laporkan masalah';

  @override
  String get reportProblemSubtitle => 'Pepijat, penyalahgunaan atau spam';

  @override
  String get adminAccessTitle => 'Akses pentadbir';

  @override
  String get adminAccessSubtitle =>
      'Masukkan kod pentadbir anda untuk membuka panel';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — kod sendiri, sembang ini sahaja';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount sekali dengan dompet Lightning anda, kemudian hantar tangkapan skrin';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Tangkapan skrin anda sudah masuk. Pentadbir menyemaknya dan premium dihidupkan untuk akaun anda dalam $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Bayar $amount dengan $method atau $wallet.\n2. Tangkap skrin pengesahan pembayaran.\n3. Hantarkannya daripada Hantar bukti pembayaran.\n4. Premium dihidupkan dan kekal sepanjang hayat.\n\nCRYPT dibina oleh pembangun solo, dan ini adalah tawaran keseluruhan: satu pembayaran, tanpa langganan.';
  }

  @override
  String get reportIntro =>
      'Beritahu kami apa yang berlaku. Jika anda melaporkan orang lain, tambahkan nama pengguna mereka supaya kami boleh bertindak mengikut akaun yang betul.';

  @override
  String get reportSent => 'Laporan dihantar. terima kasih.';

  @override
  String get reportSendFailed => 'Tidak dapat menghantar laporan.';

  @override
  String get reportTypeLabel => 'Jenis laporan';

  @override
  String get reportCategoryBug => 'pepijat';

  @override
  String get reportCategoryAbuse => 'Penderaan';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Lain-lain';

  @override
  String get reportUsernameLabel => 'Nama pengguna mereka (pilihan)';

  @override
  String get reportUsernameHint => 'cth. seseorang_anda_ingin_laporkan';

  @override
  String get reportDetailsLabel => 'Apa yang berlaku?';

  @override
  String get reportScreenshotsLabel => 'Tangkapan skrin';

  @override
  String get reportAddScreenshot => 'Tambah tangkapan skrin';

  @override
  String get reportSendButton => 'Hantar laporan';

  @override
  String get reportPrivacyNote =>
      'Laporan disemak oleh pentadbir. Tangkapan skrin disimpan secara tertutup dan hanya boleh dilihat oleh penyederhana.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount sekali, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Tiada langganan dan tiada apa yang perlu diperbaharui. Bayar dengan $method, hantar tangkapan skrin pengesahan dan premium dihidupkan dalam $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT dibina oleh pembangun solo. Premium adalah yang memastikan ia bebas iklan dan diselenggara secara aktif.';

  @override
  String get premiumStepPay => 'Bayar dengan dompet anda';

  @override
  String get premiumLightningAddressLabel => 'Alamat kilat';

  @override
  String get premiumOpenWallet => 'Buka dompet';

  @override
  String get premiumCopyAddress => 'Salin alamat';

  @override
  String get premiumWorksWith =>
      'Berfungsi dengan Phoenix dan mana-mana dompet Lightning yang lain.';

  @override
  String get premiumStepScreenshot => 'Hantar tangkapan skrin anda';

  @override
  String get premiumScreenshotHint =>
      'Ambil tangkapan skrin pengesahan pembayaran dalam dompet Lightning anda dan lampirkan di bawah.';

  @override
  String get premiumAttachScreenshot => 'Lampirkan tangkapan skrin';

  @override
  String get premiumReplaceScreenshot => 'Gantikan tangkapan skrin';

  @override
  String get premiumStepAmount => 'Sahkan jumlahnya';

  @override
  String get premiumAmountLabel => 'Amaun yang anda bayar (USD)';

  @override
  String get premiumNoteLabel => 'Nota (pilihan)';

  @override
  String get premiumSendProof => 'Hantarkan bukti saya';

  @override
  String get premiumAddressCopied => 'Alamat kilat disalin.';

  @override
  String get premiumAttachConfirmation =>
      'Lampirkan tangkapan skrin pengesahan pembayaran anda.';

  @override
  String get premiumSendProofFailed =>
      'Tidak dapat menghantar bukti pembayaran.';

  @override
  String premiumAmountHelper(String amount) {
    return '$amount minimum.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Pengaktifan mengambil $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Bukti diterima. Premium dihidupkan dalam $window.';
  }

  @override
  String get premiumTableFeature => 'Ciri';

  @override
  String get premiumTableFree => 'Percuma';

  @override
  String get premiumTablePremium => 'Premium';

  @override
  String get premiumTableEncrypted =>
      'Pemesejan rakan ke rakan yang disulitkan';

  @override
  String get premiumTableMessagesStay => 'Mesej kekal pada peranti anda';

  @override
  String get premiumTableChatLocks => 'Sembang dikunci dengan PIN anda sendiri';

  @override
  String get premiumTableFingerprint => 'Buka kunci dengan cap jari atau muka';

  @override
  String get premiumTablePrice => 'harga';

  @override
  String get premiumTableAccess => 'Akses';

  @override
  String get premiumTableIncluded => 'Termasuk';

  @override
  String get premiumTableOneChat => '1 sembang';

  @override
  String get premiumTableUnlimited => 'Tidak terhad';

  @override
  String get premiumTableNotIncluded => 'Tidak termasuk';

  @override
  String get premiumTableFreeValue => 'Percuma';

  @override
  String get premiumTableWhileFree => 'Walaupun aplikasinya percuma';

  @override
  String get premiumTableLifetime => 'seumur hidup';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Satu bayaran sebanyak $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Satu bayaran $amount dan premium adalah milik anda seumur hidup. Tiada langganan dan tiada apa yang perlu diperbaharui.';
  }

  @override
  String get settingsSaveFailed =>
      'Tidak dapat menyimpan tetapan itu. Cuba lagi.';

  @override
  String get settingsLockFailed =>
      'Tidak dapat mengunci sembang ini. Cuba lagi.';

  @override
  String get settingsUnlockFailed =>
      'Tidak dapat membuka kunci sembang ini. Cuba lagi.';

  @override
  String pinSetTitle(String chat) {
    return 'Tetapkan PIN untuk $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Sahkan PIN untuk $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'PIN ini membuka $chat sahaja. Setiap sembang mempunyai PIN sendiri, yang anda pilih. Tiada kod tunggal untuk apl itu.';
  }

  @override
  String get pinMismatch => 'PIN tidak sepadan. Kunci tidak didayakan.';

  @override
  String get biometricNotSetUp =>
      'Tiada cap jari atau buka kunci muka disediakan pada peranti ini.';

  @override
  String get biometricVerifyFailed =>
      'Tidak dapat mengesahkan bahawa anda adalah anda pada peranti ini.';

  @override
  String get lightningAddressCopied =>
      'Alamat kilat disalin. Tampalkan ke dalam dompet untuk membayar.';

  @override
  String get accountSuspended => 'Akaun digantung';

  @override
  String get premiumLifetimeAccess => 'Akses Premium Sepanjang Hayat';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Bayar $amount dari $method ke alamat Lightning di atas.';
  }

  @override
  String get premiumActivationStep2 =>
      'Ambil tangkapan skrin pengesahan pembayaran dan hantar sebagai bukti pembayaran anda.';

  @override
  String get pinFourDigits => 'Masukkan tepat 4 digit.';

  @override
  String get scanOwnCode =>
      'Itu adalah kod anda sendiri. Imbas kod CRYPT orang lain untuk memulakan sembang dengan mereka.';

  @override
  String get couldNotGenerateQrImage => 'Tidak dapat menjana imej QR';

  @override
  String get conversationUpdateFailed =>
      'Kemas kini perbualan gagal. Cuba lagi.';

  @override
  String get conversationCreationFailed =>
      'Pembuatan perbualan gagal. Cuba lagi.';

  @override
  String get accountSuspendedByAdmin =>
      'Akaun ini telah digantung oleh pentadbir.';

  @override
  String get conversationRequestFailedTitle => 'tidak dapat menyambung';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Akaun anda tiada nama pengguna. Log keluar dan masuk semula, kemudian cuba lagi.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Kunci penyulitan anda sendiri tiada. Log keluar dan masuk semula, kemudian cuba lagi.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Kod itu tidak sepadan dengan sambungan ini. Imbas kod dari halaman identiti mereka sekali lagi.';

  @override
  String get conversationRequestFailedSignaling =>
      'Tidak dapat menghubungi pelayan untuk menerima permintaan ini. Semak sambungan anda dan cuba lagi.';

  @override
  String get premiumYourLightningWallet => 'dompet Lightning anda';

  @override
  String get premiumActivationWindow =>
      '24-48 jam (tidak termasuk hujung minggu)';

  @override
  String get premiumLockLimitMessage =>
      'Akaun percuma anda sudah mengunci satu sembang. Premium mengunci setiap sembang yang anda ada dan membenarkan setiap sembang dibuka dengan cap jari atau muka anda dan bukannya PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Bayar $amount dengan dompet anda';
  }

  @override
  String get premiumTapToCopyAddress => 'Ketik untuk menyalin alamat Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Buka kunci cap jari ialah ciri premium. Walau apa pun, kod yang anda tetapkan adalah milik sembang yang satu ini sahaja.';

  @override
  String get thisChat => 'sembang ini';

  @override
  String get directP2pEncrypted => 'P2P langsung · disulitkan hujung ke hujung';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'P2P langsung · berhenti pada langkah $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'P2P langsung · langkah $step daripada $total';
  }

  @override
  String get handshakeStepIdentity => 'identiti';

  @override
  String get handshakeStepPeer => 'Rakan sebaya';

  @override
  String get handshakeStepOffer => 'Tawaran';

  @override
  String get handshakeStepAnswer => 'Jawab';

  @override
  String get handshakeStepIce => 'ais';

  @override
  String get handshakeStepSecure => 'selamat';

  @override
  String get traceIdentityReady => 'identiti sedia';

  @override
  String get tracePeerReady => 'sambungan rakan sebaya sedia';

  @override
  String get traceChannelOpen => 'SALURAN DATA DIBUKA';

  @override
  String traceOfferSent(String username) {
    return 'tawaran dihantar kepada $username';
  }

  @override
  String get traceHandshakeFailed => 'jabat tangan gagal, membina semula';

  @override
  String get traceOfferReceived => 'tawaran diterima';

  @override
  String get traceAnswerSent => 'jawapan dihantar';

  @override
  String get traceAnswerApplying => 'jawapan diterima dan digunakan';

  @override
  String get traceAnswerApplied => 'jawapan digunakan';

  @override
  String get traceCandidateReceived => 'calon diterima';

  @override
  String get reportValidationTooShort =>
      'Sila terangkan masalah dalam sekurang-kurangnya 10 aksara.';

  @override
  String get reportValidationTooLong =>
      'Sila simpan huraian di bawah 4000 aksara.';

  @override
  String get reportValidationInvalidUsername =>
      'Nama pengguna itu mengandungi aksara yang tidak dibenarkan.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Anda boleh melampirkan paling banyak 4 tangkapan skrin.';

  @override
  String get reportValidationEmpty => 'Tiada apa-apa untuk dilaporkan.';

  @override
  String get proofValidationEmpty => 'Tiada apa-apa untuk diserahkan.';

  @override
  String get proofValidationAmountMissing => 'Masukkan jumlah yang anda bayar.';

  @override
  String get proofValidationAmountBelowMin => 'Bayaran minimum ialah \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Jumlah itu terlalu besar.';

  @override
  String get proofValidationAmountInvalid =>
      'Jumlah itu bukan nombor yang sah.';

  @override
  String get proofValidationMethodMissing => 'Pilih cara anda membayar.';

  @override
  String get proofValidationReferenceMissing =>
      'Masukkan rujukan transaksi daripada resit anda.';

  @override
  String get proofValidationReferenceTooLong => 'Rujukan itu terlalu panjang.';

  @override
  String get proofValidationNoteTooLong =>
      'Sila simpan nota di bawah 500 aksara.';

  @override
  String get chatLockBiometricFailed =>
      'Sembang ini dikunci dengan cap jari atau buka kunci muka anda dan semakan itu tidak lulus. Matikan kunci dalam Tetapan jika anda perlu masuk tanpanya.';

  @override
  String get addContactByUsernameHint => 'Enter username';

  @override
  String get contactNotFound => 'User not found.';

  @override
  String get photoMessage => 'Photo';

  @override
  String get fileMessage => 'File';

  @override
  String get camera => 'Camera';

  @override
  String get voiceMessage => 'Voice message';

  @override
  String get recording => 'Recording...';

  @override
  String get stopRecording => 'Stop and send';

  @override
  String get photoSendFailed => 'Could not send the photo.';

  @override
  String get micPermissionDenied => 'Microphone permission was refused.';

  @override
  String get voiceRecordingFailed => 'Could not record the voice message.';

  @override
  String get voiceTooShort => 'Voice message is too short.';

  @override
  String get voicePlaybackFailed => 'Could not play this voice message.';

  @override
  String get reply => 'Reply';

  @override
  String get react => 'React';

  @override
  String get copy => 'Copy';

  @override
  String get delete => 'Delete';

  @override
  String get copiedToClipboard => 'Copied to clipboard.';

  @override
  String get replyingTo => 'Replying to';

  @override
  String get replyUnavailable => 'Original message unavailable';

  @override
  String get searchMessagesHint => 'Search in chat';

  @override
  String get noMessagesMatchSearch => 'No messages match your search';

  @override
  String get disappearingMessages => 'Disappearing messages';

  @override
  String get disappearingOff => 'Off';

  @override
  String get disappearing30s => '30 seconds';

  @override
  String get disappearing5m => '5 minutes';

  @override
  String get disappearing1h => '1 hour';

  @override
  String get disappearing1d => '1 day';

  @override
  String get disappearing7d => '7 days';

  @override
  String get voiceCall => 'Voice call';

  @override
  String get videoCall => 'Video call';

  @override
  String get callInProgress => 'A call is already active.';

  @override
  String get callFailed => 'Could not start the call.';

  @override
  String get callNoAnswer => 'No answer.';

  @override
  String get callDeclined => 'Call declined.';

  @override
  String get mediaTooLarge =>
      'File is too large. Use a smaller photo or a shorter voice message.';

  @override
  String get settingsSectionNetwork => 'Calls and connection';

  @override
  String get turnServerTitle => 'Use a TURN relay';

  @override
  String get turnServerSubtitle =>
      'Helps calls connect on mobile data and strict Wi-Fi. Off by default.';

  @override
  String get turnServerDetailsTitle => 'TURN server';

  @override
  String get turnServerNotConfigured => 'Not configured';

  @override
  String get turnServerDialogTitle => 'TURN server';

  @override
  String get turnServerExplanation =>
      'A TURN server relays call audio and video when two phones cannot connect directly. Use your own relay. The free STUN servers stay active either way.';

  @override
  String get turnServerUrlsLabel => 'Server address';

  @override
  String get turnServerUrlsHint => 'turn:your-server.example:3478';

  @override
  String get turnServerUsernameLabel => 'Username (optional)';

  @override
  String get turnServerPasswordLabel => 'Password (optional)';

  @override
  String get turnServerInvalidUrl =>
      'Enter a valid TURN address that starts with turn: or turns:.';

  @override
  String get signalingServerTitle => 'Signaling server';

  @override
  String get signalingServerDefaultNote => 'Default server';

  @override
  String get signalingServerDialogTitle => 'Signaling server';

  @override
  String get signalingServerExplanation =>
      'The signaling server passes connection setup messages between phones. Change it only if you run your own server.';

  @override
  String get signalingServerUrlLabel => 'WebSocket address';

  @override
  String get signalingServerUrlHint => 'wss://your-server.example/ws';

  @override
  String get signalingServerInvalidUrl =>
      'Enter a valid WebSocket address that starts with ws:// or wss://.';

  @override
  String get resetToDefault => 'Reset to default';

  @override
  String get saveSettings => 'Save';

  @override
  String get safetyNumberTitle => 'Safety number';

  @override
  String get safetyNumberExplanation =>
      'Compare this number with the other person in person or over a trusted channel. If it matches, nobody is in the middle of your chat. If it does not match, do not trust this chat.';

  @override
  String get safetyNumberVerifiedBadge => 'Verified contact';

  @override
  String get safetyNumberUnverifiedBadge => 'Not verified';

  @override
  String get safetyNumberMarkVerified => 'Mark as verified';

  @override
  String get safetyNumberMarkUnverified => 'Remove verification';

  @override
  String get safetyNumberUnavailable => 'Could not build the safety number.';

  @override
  String get callSettingsSaved => 'Call settings saved.';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Syarat & Ketentuan';

  @override
  String get settingsTermsAndConditions => 'Syarat & Ketentuan';

  @override
  String get termsIntro =>
      'CRYPT adalah aplikasi tahap awal untuk menghubungkan orang secara langsung untuk melakukan percakapan. Anda bertanggung jawab untuk menggunakan aplikasi dengan benar dan menjaga keamanan kredensial akun Anda.';

  @override
  String get termsConnectivity =>
      'CRYPT menggunakan layanan online untuk membantu perangkat menemukan dan membuat koneksi. Ketersediaan dan perilaku koneksi dapat berubah seiring berkembangnya aplikasi. Harap jangan mengandalkan CRYPT sebagai satu-satunya alat komunikasi Anda.';

  @override
  String get termsAgreement =>
      'Dengan melanjutkan, Anda mengonfirmasi bahwa Anda telah membaca dan setuju untuk menggunakan CRYPT berdasarkan ketentuan ini.';

  @override
  String get agreeTerms => 'Saya menyetujui Syarat & Ketentuan';

  @override
  String get agreeAndContinue => 'Setuju dan lanjutkan';

  @override
  String get beforeYouStart => 'Sebelum Anda Mulai';

  @override
  String get connected => 'Terhubung';

  @override
  String get connectFirstThenChat => 'Hubungkan dulu, lalu ngobrol';

  @override
  String get betaIntro =>
      'CRYPT adalah versi beta awal, sehingga pengalamannya mungkin meningkat di versi mendatang.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT bekerja seperti walkie-talkie: kedua orang harus online dan membuka CRYPT pada saat yang sama untuk membuat koneksi.';

  @override
  String get howToUseCrypt =>
      'Cara menggunakan CRYPT:\n1. Pindai kode QR CRYPT orang lain.\n2. Kedua orang tersebut membutuhkan CRYPT secara terbuka dan online.\n3. Tunggu sementara CRYPT membuat koneksi P2P.\n4. Tunggu hingga status \"Menghubungkan...\" menghilang dan koneksi terjalin.\n5. Setelah terhubung, Anda dapat mulai mengobrol.';

  @override
  String get messageStorageExplanation =>
      'Pesan Anda dirancang untuk dikirim langsung antar perangkat yang terhubung. CRYPT tidak menyimpan pesan obrolan Anda di server kami. Server saat ini membantu koneksi dan sinyal, dan riwayat obrolan tidak disimpan di server. Jika orang lain sedang offline, koneksi P2P saat ini tidak dapat dibuat.';

  @override
  String get settingsAndSupportExplanation =>
      'Kunjungi Pengaturan untuk menyesuaikan pengalaman CRYPT Anda. Opsi penyesuaian lainnya akan segera hadir.\n\nIngin mendukung CRYPT? Anda dapat menemukan opsi donasi di Pengaturan.';

  @override
  String get saving => 'Penghematan...';

  @override
  String get continueToCrypt => 'Lanjutkan ke CRYPT';

  @override
  String get showSplashScreen => 'Tampilkan layar splash';

  @override
  String get retry => 'Mencoba kembali';

  @override
  String get connectionFailed => 'Koneksi gagal';

  @override
  String get connectionFailedDetails =>
      'Koneksi gagal. Kedua perangkat harus online dengan CRYPT terbuka untuk terhubung.';

  @override
  String get gallery => 'Galeri';

  @override
  String get alignQrCode => 'SESUAIKAN KODE QR';

  @override
  String get scanFromGallery => 'PINDAI DARI GALERI';

  @override
  String get couldNotScanImage => 'Tidak dapat memindai gambar.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Tidak dapat membagikan kode QR: $error';
  }

  @override
  String newContact(String username) {
    return 'Kontak baru: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Kunci enkripsi publik Anda tidak ada.';

  @override
  String get contactEncryptionKeyMissing => 'Kunci enkripsi kontak tidak ada.';

  @override
  String get localEncryptionKeyMissing => 'Kunci enkripsi lokal tidak ada.';

  @override
  String get noQrCodeFound =>
      'Tidak ada kode QR yang ditemukan pada gambar ini.';

  @override
  String get shareQrCode => 'Bagikan Kode QR';

  @override
  String get welcome => 'Selamat Datang';

  @override
  String get login => 'Masuk';

  @override
  String get signup => 'Daftar';

  @override
  String get settings => 'Pengaturan';

  @override
  String get chats => 'Obrolan';

  @override
  String get typeMessage => 'Ketik pesan...';

  @override
  String get send => 'Kirim';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Menghubungkan...';

  @override
  String get connectingP2p => 'Menghubungkan ke P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P belum siap.';

  @override
  String get searchLanguage => 'Cari bahasa...';

  @override
  String get language => 'Bahasa';

  @override
  String get forceEscapeSignOutTitle => 'KELUAR DARURAT?';

  @override
  String get forceEscapeSignOutContent =>
      'PERINGATAN: Semua data di perangkat ini akan dihapus.';

  @override
  String get cancel => 'Batal';

  @override
  String get wipeDevice => 'HAPUS PERANGKAT';

  @override
  String get accountDestructionAlertTitle => 'PERINGATAN PENGHAPUSAN AKUN';

  @override
  String get accountDestructionWarning =>
      'PERINGATAN: Semua data di perangkat dan pesan jarak jauh akan dihapus.';

  @override
  String get accountDestructionCriticalNotice =>
      'PENTING: Kode yang salah akan mengunci sistem. Gunakan kata sandi master atau keluar darurat.';

  @override
  String verificationSecurityKey(String code) {
    return 'Kunci keamanan verifikasi: $code';
  }

  @override
  String get copyDigitsHint => 'Salin 5 angka di atas';

  @override
  String get codeMismatchNotice =>
      'Kode salah. Masukkan kata sandi master untuk mengabaikan, atau tunggu 10 menit.';

  @override
  String get accountPasswordLabel => 'Kata sandi akun';

  @override
  String get deleteEverythingPermanently => 'HAPUS SEMUANYA PERMANEN';

  @override
  String get escapeAndPurgeDeviceData => 'Keluar dan hapus data perangkat';

  @override
  String get addContact => 'Tambah kontak';

  @override
  String get addContactConfirmation => 'Tambah kontak ini?';

  @override
  String get noMessagesYet => 'Belum ada pesan';

  @override
  String get addNewContact => 'Kontak baru';

  @override
  String get usernameLabel => 'Nama pengguna';

  @override
  String get nicknameOptionalLabel => 'Nama panggilan (opsional)';

  @override
  String get add => 'Tambah';

  @override
  String get usernameCannotBeEmpty => 'Nama pengguna wajib diisi';

  @override
  String contactAlreadyExists(String name) {
    return '\'$name\' sudah ada.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return '\'$name\' tidak ditemukan. Rahasia bersama tidak dapat dibuat.';
  }

  @override
  String successfullyAddedContact(String name) {
    return '$name berhasil ditambahkan!';
  }

  @override
  String get contacts => 'Kontak';

  @override
  String get noContactsYet => 'Belum ada kontak';

  @override
  String get securityLockoutActive => 'Kunci keamanan aktif';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Terlalu banyak percobaan tidak valid. Dikunci selama $minutes menit.';
  }

  @override
  String get acknowledge => 'Mengerti';

  @override
  String get accessBlocked => 'Akses diblokir';

  @override
  String accessSuspended(int minutes) {
    return '5 percobaan verifikasi salah. Akses ditangguhkan selama $minutes menit.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Buka kunci node aman: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Sisa percobaan verifikasi: $count.';
  }

  @override
  String get secureKeyPasscode => 'Kode keamanan';

  @override
  String get warningHardwareLockout =>
      'PERINGATAN: Kesalahan sistem berikutnya akan memicu penguncian keamanan perangkat keras.';

  @override
  String get abort => 'Batal';

  @override
  String get authenticate => 'Autentikasi';

  @override
  String get searchPipelinesHint => 'Cari koneksi aman yang aktif...';

  @override
  String get zeroPipelinesDiscovered =>
      'Tidak ada koneksi yang cocok ditemukan.';

  @override
  String get processingDecryption => 'Memproses dekripsi...';

  @override
  String get decrypting => 'Mendekripsi...';

  @override
  String get decryptionError => '[Kesalahan dekripsi]';

  @override
  String get cryptContainerSecure => 'WADAH CRYPT AMAN';

  @override
  String get connectAnAccount => 'Hubungkan akun';

  @override
  String get username => 'Nama pengguna';

  @override
  String get password => 'Kata sandi';

  @override
  String get enterMasterSecurityPassword =>
      'Masukkan kata sandi keamanan master';

  @override
  String get pleaseFillAllFields => 'Silakan isi semua kolom';

  @override
  String get wrongUsernameOrPassword => 'Nama pengguna atau kata sandi salah';

  @override
  String loginError(String error) {
    return 'Kesalahan masuk: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Belum punya akun? Daftar';

  @override
  String get myIdentity => 'Identitas saya';

  @override
  String get scanToAddMe => 'Pindai untuk menambahkan saya';

  @override
  String get shareProfileLink => 'Bagikan tautan profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Tambahkan saya di CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Pindai QR';

  @override
  String get invalidCryptQrFormat => 'Format QR CRYPT tidak valid.';

  @override
  String get userScanned => 'Pengguna dipindai!';

  @override
  String addingUser(String username) {
    return 'Menambahkan $username...';
  }

  @override
  String get defaultUser => 'Pengguna';

  @override
  String get createAccount => 'Buat akun';

  @override
  String get keepPasswordSecureHint =>
      'Simpan dengan aman. Kata sandi tidak dapat diubah.';

  @override
  String get pleaseFillInAllFields => 'Silakan isi semua kolom';

  @override
  String get usernameExceedsLimit =>
      'Nama pengguna tidak boleh lebih dari 20 karakter';

  @override
  String get invalidUsernameCharacters =>
      'Nama pengguna hanya boleh berisi huruf, angka, _ atau -.';

  @override
  String get weakPasswordNotice =>
      'Kata sandi harus memiliki 8+ karakter, 1 angka, dan 1 huruf besar.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Nama pengguna unik tidak dapat dibuat.';

  @override
  String get accountCreated => 'Akun dibuat';

  @override
  String yourUsernameIs(String username) {
    return 'Nama pengguna Anda:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return '\'$chosen\' sudah digunakan.\n\nNama pengguna Anda:\n\n$assigned\n\nIngat nama ini. Anda membutuhkannya untuk login.';
  }

  @override
  String get continueText => 'Lanjutkan';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Gagal membuat identitas aman: $error';
  }

  @override
  String get welcomeToCrypt => 'Selamat datang di CRYPT';

  @override
  String get signupDescription =>
      'Masukkan nama pengguna dan kata sandi untuk membuat kunci enkripsi P2P.';

  @override
  String get chooseAUsername => 'Pilih nama pengguna';

  @override
  String get usernameHelperText =>
      'Jangan gunakan nama asli. Jika nama sudah digunakan, kami akan menambahkan sufiks unik.';

  @override
  String get masterAuthenticationRequired => 'Autentikasi master diperlukan';

  @override
  String get verify => 'Verifikasi';

  @override
  String get darkThemeMode => 'Mode gelap';

  @override
  String get secureConversations => 'Percakapan aman';

  @override
  String get noActiveConversations =>
      'Tidak ada percakapan aktif. Mulai percakapan untuk menggunakan kunci keamanan khusus.';

  @override
  String get logout => 'Keluar';

  @override
  String get wipeDeviceAndEscape => 'HAPUS PERANGKAT & KELUAR';

  @override
  String get falsePassword => 'Kata sandi palsu';

  @override
  String accessSuspendedTimer(String time) {
    return 'Akses ditangguhkan demi keamanan. Coba lagi dalam $time.';
  }

  @override
  String get selectSecureLockMethod => 'Pilih metode kunci';

  @override
  String get selectSecureLockDescription =>
      'Kunci ruang percakapan dengan sidik jari perangkat atau PIN 4 digit?';

  @override
  String get fourDigitPin => 'PIN 4 digit';

  @override
  String get fingerprintUnlock => 'Sidik jari 🔓';

  @override
  String get supportSoloDeveloper => 'Dukung pengembang solo';

  @override
  String get supportIntro =>
      'Hai! 👋 Saya seorang pengembang tunggal yang bekerja keras di CRYPT. Saya tidak memiliki anggaran atau pendanaan perusahaan. Saya sepenuhnya mengandalkan kejujuran dan empati Anda untuk terus meningkatkan aplikasi dan menjamin TANPA IKLAN SELAMANYA.';

  @override
  String get chooseSupportAmount => 'Pilih Harga Anda (Geser untuk mendukung):';

  @override
  String get poorGang => 'Aku miskin geng 🥀✌️';

  @override
  String get launchOfferMinimum => 'Luncurkan Penawaran Minimum 🚀';

  @override
  String get buyMeCoffee => 'Belikan Aku Kopi ☕';

  @override
  String get superSupporter => 'Pendukung Super 🔥';

  @override
  String get feature => 'Fitur';

  @override
  String get freeTier => 'Tingkat Gratis';

  @override
  String get premium => 'Premi';

  @override
  String get chatLocks => 'Kunci Obrolan';

  @override
  String get maxOneRoom => 'Maks 1 Kamar';

  @override
  String get unlimited => 'Tak terbatas';

  @override
  String get biometrics => 'Biometrik';

  @override
  String get disabled => 'dengan disabilitas';

  @override
  String supportWithSats(String amount) {
    return 'Dukungan dengan $amount sats (Phoenix)';
  }

  @override
  String get boltOffer =>
      '⚡ Penawaran pembayaran BOLT12 • Ketuk untuk menyalin';

  @override
  String get boltOfferCopied => 'Penawaran pembayaran BOLT12 disalin';

  @override
  String get tapToCopyBoltOffer =>
      'Ketuk untuk menyalin penawaran pembayaran BOLT12';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Petunjuk Sederhana untuk Membuka Kunci:';

  @override
  String unlockInstructions(String username) {
    return '1. Bayar menggunakan Phoenix Wallet di Android (minimum 7.500 untuk membuka kunci — lebih banyak selalu dihargai).\n2. Ambil screenshot layar konfirmasi transaksi Anda yang berhasil.\n3. Kirimkan tangkapan layar tersebut melalui email ke jounaidnadirmed@gmail.com dan beri tahu saya nama pengguna unik akun Anda: \'$username\' agar saya tahu siapa yang membayar.\n4. Ketik apa saja pada kotak di bawah ini untuk menyimpan permintaan Anda di perangkat ini:';
  }

  @override
  String get supportRequestHint =>
      'Ketik nama atau info transaksi Anda di sini...';

  @override
  String get maybeLater => 'Mungkin nanti';

  @override
  String get submitProof => 'Kirim bukti';

  @override
  String get couldNotOpenWallet =>
      'Dompet tidak dapat dibuka otomatis. Salin kode teks di bawah sebagai gantinya.';

  @override
  String get proofSubmittedSnackbar =>
      'Bukti terkirim! Peninjauan manual memerlukan 24–48 jam, tidak termasuk akhir pekan. Anda tetap dapat menggunakan aplikasi seperti biasa.';

  @override
  String get loadingChats => 'Memuat obrolan...';

  @override
  String get noChatsYetTitle => 'Belum ada obrolan';

  @override
  String get noChatsYetHint =>
      'Obrolan dimulai saat Anda memindai kode QR CRYPT orang lain. Buka halaman identitas Anda untuk membagikan milik Anda sehingga mereka dapat memindainya.';

  @override
  String get scanQrToStartChat => 'Pindai kode QR';

  @override
  String get noChatsMatchSearch =>
      'Tidak ada obrolan yang cocok dengan pencarian Anda';

  @override
  String get noChatsMatchSearchHint =>
      'Coba nama lain, atau hapus pencarian untuk melihat setiap obrolan.';

  @override
  String get requestSentTitle => 'Permintaan terkirim';

  @override
  String requestSentBody(String username) {
    return 'Permintaan Anda diterima $username. Harap tunggu sementara mereka menerimanya.';
  }

  @override
  String get requestSentKeepOpen =>
      'Obrolan terbuka segera setelah mereka menerimanya. Biarkan CRYPT tetap terbuka pada perangkat ini agar Anda tidak melewatkannya.';

  @override
  String get requestSentGotIt => 'Mengerti';

  @override
  String get scanCouldNotReadCode =>
      'Kode itu tidak dapat dibaca. Pindai kode QR CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'Kode itu tidak berisi identitas orang tersebut. Pindai kode dari halaman identitas mereka.';

  @override
  String get scanOwnIdentityMissing =>
      'Kunci enkripsi Anda sendiri tidak ada. Keluar dan masuk kembali, lalu pindai lagi.';

  @override
  String get noLightningWalletFound =>
      'Tidak ada dompet Lightning yang ditemukan. Instal satu, atau salin alamatnya dan tempelkan ke dompet.';

  @override
  String get settingsSectionAppearance => 'Penampilan';

  @override
  String get settingsSectionPrivacy => 'Privasi dan keamanan';

  @override
  String get settingsSectionPremium => 'Premi';

  @override
  String get settingsSectionHelp => 'Bantuan dan hukum';

  @override
  String get settingsSectionAdministration => 'Administrasi';

  @override
  String get settingsSectionAccount => 'Akun';

  @override
  String get settingsProtectTitle =>
      'Lindungi pengaturan dengan kata sandi utama';

  @override
  String get settingsProtectSubtitle =>
      'Memerlukan kata sandi untuk mengakses pengaturan';

  @override
  String get chatLockSetPinSubtitle =>
      'Ketuk untuk menyetel PIN Anda sendiri untuk obrolan ini';

  @override
  String get premiumTileTitle => 'Dapatkan Premium Seumur Hidup';

  @override
  String get premiumActiveSubtitle => 'Premium aktif untuk akun Anda';

  @override
  String get premiumPendingSubtitle =>
      'Menunggu admin meninjau tangkapan layar Anda';

  @override
  String get premiumHowItWorks => 'Cara kerja premium';

  @override
  String get reportProblemTitle => 'Laporkan masalah';

  @override
  String get reportProblemSubtitle => 'Bug, penyalahgunaan, atau spam';

  @override
  String get adminAccessTitle => 'Akses Admin';

  @override
  String get adminAccessSubtitle =>
      'Masukkan kode admin Anda untuk membuka panel';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — kode sendiri, hanya obrolan ini';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount sekali dengan dompet Lightning Anda, lalu kirim tangkapan layar';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Tangkapan layar Anda sudah masuk. Admin memeriksanya dan premium diaktifkan untuk akun Anda di dalamnya $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Bayar $amount dengan $method, atau $wallet.\n2. Screenshot konfirmasi pembayaran.\n3. Kirim dari Kirim bukti pembayaran.\n4. Premium menyala dan tetap menyala seumur hidup.\n\nCRYPT dibuat oleh pengembang tunggal, dan inilah keseluruhan penawarannya: satu pembayaran, tanpa berlangganan.';
  }

  @override
  String get reportIntro =>
      'Beritahu kami apa yang terjadi. Jika Anda melaporkan orang lain, tambahkan nama penggunanya agar kami dapat bertindak berdasarkan akun yang benar.';

  @override
  String get reportSent => 'Laporan terkirim. Terima kasih.';

  @override
  String get reportSendFailed => 'Tidak dapat mengirim laporan.';

  @override
  String get reportTypeLabel => 'Jenis laporan';

  @override
  String get reportCategoryBug => 'Serangga';

  @override
  String get reportCategoryAbuse => 'Penyalahgunaan';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Lainnya';

  @override
  String get reportUsernameLabel => 'Nama pengguna mereka (opsional)';

  @override
  String get reportUsernameHint => 'misalnya seseorang_kamu_ingin_melaporkan';

  @override
  String get reportDetailsLabel => 'Apa yang terjadi?';

  @override
  String get reportScreenshotsLabel => 'Tangkapan layar';

  @override
  String get reportAddScreenshot => 'Tambahkan tangkapan layar';

  @override
  String get reportSendButton => 'Kirim laporan';

  @override
  String get reportPrivacyNote =>
      'Laporan ditinjau oleh administrator. Tangkapan layar disimpan secara pribadi dan hanya dapat dilihat oleh moderator.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount sekali, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Tidak ada langganan dan tidak ada yang perlu diperbarui. Bayar dengan $method, kirim tangkapan layar konfirmasi, dan premium diaktifkan di dalamnya $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT dibangun oleh pengembang tunggal. Premium inilah yang membuatnya tetap bebas iklan dan dipelihara secara aktif.';

  @override
  String get premiumStepPay => 'Bayar dengan dompet Anda';

  @override
  String get premiumLightningAddressLabel => 'Alamat petir';

  @override
  String get premiumOpenWallet => 'Buka dompet';

  @override
  String get premiumCopyAddress => 'Salin alamat';

  @override
  String get premiumWorksWith =>
      'Bekerja dengan Phoenix dan dompet Lightning lainnya.';

  @override
  String get premiumStepScreenshot => 'Kirim tangkapan layar Anda';

  @override
  String get premiumScreenshotHint =>
      'Ambil tangkapan layar konfirmasi pembayaran di dompet Lightning Anda dan lampirkan di bawah.';

  @override
  String get premiumAttachScreenshot => 'Lampirkan tangkapan layar';

  @override
  String get premiumReplaceScreenshot => 'Ganti tangkapan layar';

  @override
  String get premiumStepAmount => 'Konfirmasikan jumlahnya';

  @override
  String get premiumAmountLabel => 'Jumlah yang Anda bayarkan (USD)';

  @override
  String get premiumNoteLabel => 'Catatan (opsional)';

  @override
  String get premiumSendProof => 'Kirimkan bukti saya';

  @override
  String get premiumAddressCopied => 'Alamat Lightning disalin.';

  @override
  String get premiumAttachConfirmation =>
      'Lampirkan tangkapan layar konfirmasi pembayaran Anda.';

  @override
  String get premiumSendProofFailed =>
      'Tidak dapat mengirimkan bukti pembayaran.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Minimal $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktivasi diperlukan $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Bukti diterima. Premium diaktifkan di dalam $window.';
  }

  @override
  String get premiumTableFeature => 'Fitur';

  @override
  String get premiumTableFree => 'Gratis';

  @override
  String get premiumTablePremium => 'Premi';

  @override
  String get premiumTableEncrypted => 'Pesan peer-to-peer terenkripsi';

  @override
  String get premiumTableMessagesStay => 'Pesan tetap ada di perangkat Anda';

  @override
  String get premiumTableChatLocks => 'Obrolan dikunci dengan PIN Anda sendiri';

  @override
  String get premiumTableFingerprint =>
      'Buka kunci dengan sidik jari atau wajah';

  @override
  String get premiumTablePrice => 'Harga';

  @override
  String get premiumTableAccess => 'Akses';

  @override
  String get premiumTableIncluded => 'Termasuk';

  @override
  String get premiumTableOneChat => '1 obrolan';

  @override
  String get premiumTableUnlimited => 'Tidak terbatas';

  @override
  String get premiumTableNotIncluded => 'Tidak termasuk';

  @override
  String get premiumTableFreeValue => 'Gratis';

  @override
  String get premiumTableWhileFree => 'Meskipun aplikasi ini gratis';

  @override
  String get premiumTableLifetime => 'Seumur hidup';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Satu pembayaran sebesar $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Satu pembayaran sebesar $amount dan premium menjadi milik Anda seumur hidup. Tidak ada langganan dan tidak ada yang perlu diperbarui.';
  }

  @override
  String get settingsSaveFailed =>
      'Tidak dapat menyimpan setelan itu. Coba lagi.';

  @override
  String get settingsLockFailed =>
      'Tidak dapat mengunci obrolan ini. Coba lagi.';

  @override
  String get settingsUnlockFailed =>
      'Tidak dapat membuka kunci obrolan ini. Coba lagi.';

  @override
  String pinSetTitle(String chat) {
    return 'Tetapkan PIN untuk $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Konfirmasikan PIN untuk $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'PIN ini terbuka $chat hanya. Setiap obrolan memiliki PIN sendiri, yang Anda pilih. Tidak ada kode tunggal untuk aplikasi ini.';
  }

  @override
  String get pinMismatch => 'PIN tidak cocok. Kunci tidak diaktifkan.';

  @override
  String get biometricNotSetUp =>
      'Tidak ada sidik jari atau face unlock yang diatur pada perangkat ini.';

  @override
  String get biometricVerifyFailed =>
      'Tidak dapat memverifikasi bahwa ini memang Anda di perangkat ini.';

  @override
  String get lightningAddressCopied =>
      'Alamat Lightning disalin. Tempelkan ke dompet untuk membayar.';

  @override
  String get accountSuspended => 'Akun ditangguhkan';

  @override
  String get premiumLifetimeAccess => 'Akses Premium Seumur Hidup';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Membayar $amount dari $method ke alamat Lightning di atas.';
  }

  @override
  String get premiumActivationStep2 =>
      'Ambil screenshot konfirmasi pembayaran dan kirimkan sebagai bukti pembayaran Anda.';

  @override
  String get pinFourDigits => 'Masukkan tepat 4 digit.';

  @override
  String get scanOwnCode =>
      'Itu adalah kode Anda sendiri. Pindai kode CRYPT orang lain untuk memulai obrolan dengan mereka.';

  @override
  String get couldNotGenerateQrImage => 'Tidak dapat membuat gambar QR';

  @override
  String get conversationUpdateFailed =>
      'Pembaruan percakapan gagal. Coba lagi.';

  @override
  String get conversationCreationFailed =>
      'Pembuatan percakapan gagal. Coba lagi.';

  @override
  String get accountSuspendedByAdmin =>
      'Akun ini telah ditangguhkan oleh administrator.';

  @override
  String get conversationRequestFailedTitle => 'Tidak dapat terhubung';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Akun Anda tidak memiliki nama pengguna. Keluar lalu masuk lagi, kemudian coba lagi.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Kunci enkripsi Anda sendiri tidak ada. Keluar lalu masuk lagi, kemudian coba lagi.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Kode itu tidak cocok dengan koneksi ini. Pindai ulang kode dari halaman identitas mereka.';

  @override
  String get conversationRequestFailedSignaling =>
      'Tidak dapat menghubungi server untuk menerima permintaan ini. Periksa koneksi Anda dan coba lagi.';

  @override
  String get premiumYourLightningWallet => 'dompet Lightning Anda';

  @override
  String get premiumActivationWindow =>
      '24-48 jam (tidak termasuk akhir pekan)';

  @override
  String get premiumLockLimitMessage =>
      'Akun gratis Anda sudah mengunci satu obrolan. Premium mengunci setiap obrolan yang Anda lakukan, dan memungkinkan setiap obrolan dibuka dengan sidik jari atau wajah Anda, bukan PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Bayar $amount dengan dompet Anda';
  }

  @override
  String get premiumTapToCopyAddress => 'Ketuk untuk menyalin alamat Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Buka kunci sidik jari adalah fitur premium. Apa pun yang terjadi, kode yang Anda tetapkan hanya milik satu obrolan ini.';

  @override
  String get thisChat => 'obrolan ini';

  @override
  String get directP2pEncrypted => 'P2P langsung · terenkripsi ujung ke ujung';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'P2P Langsung · berhenti pada langkah $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'P2P Langsung · langkah $step dari $total';
  }

  @override
  String get handshakeStepIdentity => 'Identitas';

  @override
  String get handshakeStepPeer => 'Rekan';

  @override
  String get handshakeStepOffer => 'Penawaran';

  @override
  String get handshakeStepAnswer => 'Jawaban';

  @override
  String get handshakeStepIce => 'ES';

  @override
  String get handshakeStepSecure => 'Aman';

  @override
  String get traceIdentityReady => 'identitas sudah siap';

  @override
  String get tracePeerReady => 'koneksi rekan siap';

  @override
  String get traceChannelOpen => 'SALURAN DATA TERBUKA';

  @override
  String traceOfferSent(String username) {
    return 'penawaran dikirim ke $username';
  }

  @override
  String get traceHandshakeFailed => 'jabat tangan gagal, membangun kembali';

  @override
  String get traceOfferReceived => 'penawaran diterima';

  @override
  String get traceAnswerSent => 'jawaban terkirim';

  @override
  String get traceAnswerApplying => 'jawaban diterima dan diterapkan';

  @override
  String get traceAnswerApplied => 'jawaban diterapkan';

  @override
  String get traceCandidateReceived => 'kandidat diterima';

  @override
  String get reportValidationTooShort =>
      'Harap jelaskan masalahnya setidaknya dalam 10 karakter.';

  @override
  String get reportValidationTooLong =>
      'Harap simpan deskripsi di bawah 4000 karakter.';

  @override
  String get reportValidationInvalidUsername =>
      'Nama pengguna tersebut mengandung karakter yang tidak diperbolehkan.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Anda dapat melampirkan maksimal 4 tangkapan layar.';

  @override
  String get reportValidationEmpty => 'Tidak ada yang perlu dilaporkan.';

  @override
  String get proofValidationEmpty => 'Tidak ada yang perlu diserahkan.';

  @override
  String get proofValidationAmountMissing =>
      'Masukkan jumlah yang Anda bayarkan.';

  @override
  String get proofValidationAmountBelowMin =>
      'Pembayaran minimum adalah \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Jumlah tersebut terlalu besar.';

  @override
  String get proofValidationAmountInvalid =>
      'Jumlah tersebut bukanlah angka yang valid.';

  @override
  String get proofValidationMethodMissing => 'Pilih cara Anda membayar.';

  @override
  String get proofValidationReferenceMissing =>
      'Masukkan referensi transaksi dari tanda terima Anda.';

  @override
  String get proofValidationReferenceTooLong =>
      'Referensi itu terlalu panjang.';

  @override
  String get proofValidationNoteTooLong =>
      'Harap simpan catatan di bawah 500 karakter.';

  @override
  String get chatLockBiometricFailed =>
      'Obrolan ini dikunci dengan sidik jari atau face unlock Anda, dan pemeriksaan tersebut tidak lolos. Matikan kunci di Pengaturan jika Anda perlu masuk tanpa kunci tersebut.';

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

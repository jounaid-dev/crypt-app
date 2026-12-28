// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get appName => 'ΚΡΥΠΤΑ';

  @override
  String get termsAndConditions => 'Όροι & Προϋποθέσεις';

  @override
  String get settingsTermsAndConditions => 'Όροι & Προϋποθέσεις';

  @override
  String get termsIntro =>
      'Το CRYPT είναι μια εφαρμογή πρώιμου σταδίου για απευθείας σύνδεση ατόμων για συνομιλίες. Είστε υπεύθυνοι για τη σωστή χρήση της εφαρμογής και για τη διατήρηση της ασφάλειας των διαπιστευτηρίων του λογαριασμού σας.';

  @override
  String get termsConnectivity =>
      'Το CRYPT χρησιμοποιεί διαδικτυακές υπηρεσίες για να βοηθήσει τις συσκευές να ανακαλύψουν και να δημιουργήσουν συνδέσεις. Η διαθεσιμότητα και η συμπεριφορά σύνδεσης ενδέχεται να αλλάξουν καθώς αναπτύσσεται η εφαρμογή. Μην βασίζεστε στο CRYPT ως το μοναδικό μέσο επικοινωνίας σας.';

  @override
  String get termsAgreement =>
      'Συνεχίζοντας, επιβεβαιώνετε ότι έχετε διαβάσει και συμφωνείτε να χρησιμοποιήσετε το CRYPT σύμφωνα με αυτούς τους όρους.';

  @override
  String get agreeTerms => 'Συμφωνώ με τους Όρους & Προϋποθέσεις';

  @override
  String get agreeAndContinue => 'Συμφωνήστε και συνεχίστε';

  @override
  String get beforeYouStart => 'Πριν ξεκινήσετε';

  @override
  String get connected => 'Συνδεδεμένος';

  @override
  String get connectFirstThenChat => 'Συνδεθείτε πρώτα και μετά συνομιλήστε';

  @override
  String get betaIntro =>
      'Το CRYPT είναι μια πρώιμη έκδοση beta, επομένως η εμπειρία μπορεί να βελτιωθεί σε μελλοντικές εκδόσεις.';

  @override
  String get walkieTalkieExplanation =>
      'Το CRYPT λειτουργεί σαν walkie-talkie: και τα δύο άτομα πρέπει να είναι συνδεδεμένα στο διαδίκτυο και να έχουν ανοιχτό το CRYPT ταυτόχρονα για να δημιουργήσουν τη σύνδεση.';

  @override
  String get howToUseCrypt =>
      'Πώς να χρησιμοποιήσετε το CRYPT:\n1. Σαρώστε τον κωδικό CRYPT QR του άλλου ατόμου.\n2. Και οι δύο άνθρωποι χρειάζονται CRYPT ανοιχτό και διαδικτυακό.\n3. Περιμένετε μέχρι το CRYPT να δημιουργήσει τη σύνδεση P2P.\n4. Περιμένετε να εξαφανιστεί η κατάσταση \"Σύνδεση...\" και να δημιουργηθεί η σύνδεση.\n5. Μόλις συνδεθείτε, μπορείτε να ξεκινήσετε τη συνομιλία.';

  @override
  String get messageStorageExplanation =>
      'Τα μηνύματά σας έχουν σχεδιαστεί για να ταξιδεύουν απευθείας μεταξύ συνδεδεμένων συσκευών. Το CRYPT δεν αποθηκεύει τα μηνύματά σας συνομιλίας στους διακομιστές μας. Ο διακομιστής βοηθά αυτήν τη στιγμή με τη σύνδεση και τη σηματοδότηση και το ιστορικό συνομιλιών δεν αποθηκεύεται στον διακομιστή. Εάν το άλλο άτομο είναι εκτός σύνδεσης, δεν μπορεί να δημιουργηθεί η τρέχουσα σύνδεση P2P.';

  @override
  String get settingsAndSupportExplanation =>
      'Επισκεφτείτε τις Ρυθμίσεις για να προσαρμόσετε την εμπειρία σας στο CRYPT. Περισσότερες επιλογές προσαρμογής έρχονται σύντομα.\n\nΘέλετε να υποστηρίξετε το CRYPT; Μπορείτε να βρείτε την επιλογή δωρεάς στις Ρυθμίσεις.';

  @override
  String get saving => 'Αποθήκευση...';

  @override
  String get continueToCrypt => 'Συνέχεια στο CRYPT';

  @override
  String get showSplashScreen => 'Εμφάνιση εκκίνησης οθόνης';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get connectionFailed => 'Η σύνδεση απέτυχε';

  @override
  String get connectionFailedDetails =>
      'Η σύνδεση απέτυχε. Και οι δύο συσκευές πρέπει να είναι συνδεδεμένες με το CRYPT ανοιχτό για σύνδεση.';

  @override
  String get gallery => 'Γκαλερί';

  @override
  String get alignQrCode => 'ΕΝΙΣΧΥΣΗ QR CODE';

  @override
  String get scanFromGallery => 'ΣΑΡΩΣΗ ΑΠΟ ΤΗΝ GALLERY';

  @override
  String get couldNotScanImage => 'Δεν ήταν δυνατή η σάρωση της εικόνας.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Δεν ήταν δυνατή η κοινή χρήση του κωδικού QR: $error';
  }

  @override
  String newContact(String username) {
    return 'Νέα επαφή: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Το δημόσιο κλειδί κρυπτογράφησης λείπει.';

  @override
  String get contactEncryptionKeyMissing =>
      'Λείπει το κλειδί κρυπτογράφησης επαφής.';

  @override
  String get localEncryptionKeyMissing =>
      'Λείπει το τοπικό κλειδί κρυπτογράφησης.';

  @override
  String get noQrCodeFound => 'Δεν βρέθηκε κωδικός QR σε αυτήν την εικόνα.';

  @override
  String get shareQrCode => 'Μοιραστείτε τον κωδικό QR';

  @override
  String get welcome => 'Καλώς ήρθατε';

  @override
  String get login => 'Συνδεθείτε';

  @override
  String get signup => 'Εγγραφείτε';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get chats => 'Συνομιλίες';

  @override
  String get typeMessage => 'Πληκτρολογήστε ένα μήνυμα...';

  @override
  String get send => 'Αποστολή';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Σύνδεση...';

  @override
  String get connectingP2p => 'Σύνδεση σε P2P...';

  @override
  String get p2pConnectionNotReady => 'Το P2P δεν είναι έτοιμο.';

  @override
  String get searchLanguage => 'Αναζήτηση γλώσσας...';

  @override
  String get language => 'Γλώσσα';

  @override
  String get forceEscapeSignOutTitle => 'ΑΝΑΓΚΑΣΜΕΝΗ ΕΞΟΔΟΣ;';

  @override
  String get forceEscapeSignOutContent =>
      'ΠΡΟΕΙΔΟΠΟΙΗΣΗ: Όλα τα δεδομένα της συσκευής θα διαγραφούν.';

  @override
  String get cancel => 'Ακύρωση';

  @override
  String get wipeDevice => 'ΣΚΟΥΡΓΙΣΤΕ ΣΥΣΚΕΥΗ';

  @override
  String get accountDestructionAlertTitle => 'ΔΙΑΓΡΑΦΗ ΛΟΓΑΡΙΑΣΜΟΥ';

  @override
  String get accountDestructionWarning =>
      'ΠΡΟΕΙΔΟΠΟΙΗΣΗ: Τα δεδομένα της συσκευής και τα απομακρυσμένα μηνύματα θα διαγραφούν.';

  @override
  String get accountDestructionCriticalNotice =>
      'ΚΡΙΣΙΜΟ: Λάθος κωδικοί κλειδώνουν το σύστημα. Χρησιμοποιήστε τον κωδικό πρόσβασης του λογαριασμού σας ή το Emergency Escape.';

  @override
  String verificationSecurityKey(String code) {
    return 'Κλειδί ασφαλείας: $code';
  }

  @override
  String get copyDigitsHint => 'Αντιγράψτε τα 5 ψηφία';

  @override
  String get codeMismatchNotice =>
      'Αναντιστοιχία κωδικών. Εισαγάγετε τον Κύριο κωδικό σας ή περιμένετε 10 λεπτά.';

  @override
  String get accountPasswordLabel => 'Κωδικός Λογαριασμού';

  @override
  String get deleteEverythingPermanently => 'ΔΙΑΓΡΑΨΤΕ ΤΑ ΠΑΝΤΑ';

  @override
  String get escapeAndPurgeDeviceData => 'Διαφυγή & Διαγραφή δεδομένων';

  @override
  String get addContact => 'Προσθήκη επαφής';

  @override
  String get addContactConfirmation => 'Προσθήκη αυτής της επαφής;';

  @override
  String get noMessagesYet => 'Δεν υπάρχουν ακόμα μηνύματα';

  @override
  String get addNewContact => 'Νέα επαφή';

  @override
  String get usernameLabel => 'Όνομα χρήστη';

  @override
  String get nicknameOptionalLabel => 'Ψευδώνυμο (Προαιρετικό)';

  @override
  String get add => 'Προσθήκη';

  @override
  String get usernameCannotBeEmpty => 'Απαιτείται όνομα χρήστη';

  @override
  String contactAlreadyExists(String name) {
    return 'Η επαφή \"$name\" υπάρχει ήδη.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Ο χρήστης \'$name\' δεν βρέθηκε. Το κοινόχρηστο μυστικό δεν είναι διαθέσιμο.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Προστέθηκε $name!';
  }

  @override
  String get contacts => 'Επαφές';

  @override
  String get noContactsYet => 'Δεν υπάρχουν επαφές ακόμα';

  @override
  String get securityLockoutActive => 'Κλείδωμα ασφαλείας';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Πάρα πολλές προσπάθειες. Κλειδωμένο για $minutes λεπτά.';
  }

  @override
  String get acknowledge => 'Αναγνωρίστε';

  @override
  String get accessBlocked => 'Αποκλείστηκε η πρόσβαση';

  @override
  String accessSuspended(int minutes) {
    return '5 αποτυχημένοι αγώνες. Σε αναστολή για $minutes λεπτά.';
  }

  @override
  String get ok => 'ΟΚ';

  @override
  String unlockSecureNode(String username) {
    return 'Ξεκλείδωμα: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Απομένουν προσπάθειες: $count';
  }

  @override
  String get secureKeyPasscode => 'Κωδικός Ασφαλείας';

  @override
  String get warningHardwareLockout =>
      'ΠΡΟΕΙΔΟΠΟΙΗΣΗ: Η επόμενη αποτυχία κλειδώνει την ασφάλεια.';

  @override
  String get abort => 'Ακύρωση';

  @override
  String get authenticate => 'Έλεγχος ταυτότητας';

  @override
  String get searchPipelinesHint => 'Αναζήτηση ασφαλών συνδέσεων...';

  @override
  String get zeroPipelinesDiscovered => 'Δεν βρέθηκαν συνδέσεις.';

  @override
  String get processingDecryption => 'Αποκρυπτογράφηση...';

  @override
  String get decrypting => 'Αποκρυπτογράφηση...';

  @override
  String get decryptionError => '[Σφάλμα αποκρυπτογράφησης]';

  @override
  String get cryptContainerSecure => 'ΔΟΧΕΙΟ CRYPT SECURE';

  @override
  String get connectAnAccount => 'Σύνδεση λογαριασμού';

  @override
  String get username => 'Όνομα χρήστη';

  @override
  String get password => 'Κωδικός πρόσβασης';

  @override
  String get enterMasterSecurityPassword => 'Εισαγάγετε τον Κύριο κωδικό σας';

  @override
  String get pleaseFillAllFields => 'Συμπληρώστε όλα τα πεδία';

  @override
  String get wrongUsernameOrPassword =>
      'Λάθος όνομα χρήστη ή κωδικός πρόσβασης';

  @override
  String loginError(String error) {
    return 'Σφάλμα σύνδεσης: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Δεν υπάρχει λογαριασμός; Εγγραφείτε';

  @override
  String get myIdentity => 'Η Ταυτότητά μου';

  @override
  String get scanToAddMe => 'Σάρωση για προσθήκη';

  @override
  String get shareProfileLink => 'Κοινή χρήση προφίλ';

  @override
  String addMeOnCrypt(String link) {
    return 'Προσθέστε με στο CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Σάρωση QR';

  @override
  String get invalidCryptQrFormat => 'Μη έγκυρος κωδικός CRYPT QR.';

  @override
  String get userScanned => 'Σάρωση χρήστη!';

  @override
  String addingUser(String username) {
    return 'Προσθήκη $username...';
  }

  @override
  String get defaultUser => 'Χρήστης';

  @override
  String get createAccount => 'Δημιουργία λογαριασμού';

  @override
  String get keepPasswordSecureHint =>
      'Κρατήστε το ασφαλές. Ο κωδικός πρόσβασης δεν μπορεί να αλλάξει.';

  @override
  String get pleaseFillInAllFields => 'Συμπληρώστε όλα τα πεδία';

  @override
  String get usernameExceedsLimit => 'Όνομα χρήστη μέγιστο: 20 χαρακτήρες';

  @override
  String get invalidUsernameCharacters =>
      'Χρησιμοποιήστε μόνο γράμματα, αριθμούς, _ ή -.';

  @override
  String get weakPasswordNotice =>
      'Χρησιμοποιήστε 8+ χαρακτήρες, 1 αριθμό, 1 κεφαλαίο.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Δεν ήταν δυνατή η δημιουργία ενός μοναδικού ονόματος χρήστη.';

  @override
  String get accountCreated => 'Λογαριασμός Δημιουργήθηκε';

  @override
  String yourUsernameIs(String username) {
    return 'Το όνομα χρήστη σας:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Το όνομα χρήστη \'$chosen\' έχει ληφθεί.\n\nΤο όνομα χρήστη σας:\n\n$assigned\n\nΚρατήστε το για σύνδεση.';
  }

  @override
  String get continueText => 'Συνέχεια';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Η δημιουργία ταυτότητας απέτυχε: $error';
  }

  @override
  String get welcomeToCrypt => 'Καλώς ήρθατε στο CRYPT';

  @override
  String get signupDescription =>
      'Δημιουργήστε ένα όνομα χρήστη και έναν κωδικό πρόσβασης για τη δημιουργία κλειδιών P2P.';

  @override
  String get chooseAUsername => 'Επιλέξτε ένα όνομα χρήστη';

  @override
  String get usernameHelperText =>
      'Μην χρησιμοποιείτε το πραγματικό σας όνομα. Ένα επίθημα προστίθεται αν ληφθεί.';

  @override
  String get masterAuthenticationRequired => 'Κύριος έλεγχος ταυτότητας';

  @override
  String get verify => 'Επαλήθευση';

  @override
  String get darkThemeMode => 'Σκοτεινό θέμα';

  @override
  String get secureConversations => 'Ασφαλείς συνομιλίες';

  @override
  String get noActiveConversations =>
      'Δεν υπάρχουν ενεργές συνομιλίες. Ξεκινήστε ένα για να ενεργοποιήσετε τις κλειδαριές.';

  @override
  String get logout => 'Αποσύνδεση';

  @override
  String get wipeDeviceAndEscape => 'ΣΚΟΥΡΓΙΣΤΕ ΣΥΣΚΕΥΗ';

  @override
  String get falsePassword => 'Λάθος κωδικός';

  @override
  String accessSuspendedTimer(String time) {
    return 'Η πρόσβαση έχει ανασταλεί. Δοκιμάστε ξανά σε $time.';
  }

  @override
  String get selectSecureLockMethod => 'Επιλέξτε Μέθοδος κλειδώματος';

  @override
  String get selectSecureLockDescription =>
      'Κλείδωμα με δακτυλικό αποτύπωμα ή 4ψήφιο PIN;';

  @override
  String get fourDigitPin => '4-ψήφιο PIN';

  @override
  String get fingerprintUnlock => 'Δακτυλικό αποτύπωμα 🔓';

  @override
  String get supportSoloDeveloper => 'Υποστήριξη προγραμματιστή';

  @override
  String get supportIntro =>
      'Γεια σου! 👋 Είμαι σόλο προγραμματιστής που δουλεύω σκληρά στο CRYPT. Δεν έχω προϋπολογισμό ή εταιρική χρηματοδότηση. Βασίζομαι εξ ολοκλήρου στην ειλικρίνεια και την ενσυναίσθησή σας για να συνεχίσω να βελτιώνω την εφαρμογή και να εγγυηθώ ΚΑΜΙΑ ΔΙΑΦΗΜΙΣΕΙΣ ΓΙΑ ΠΑΝΤΑ.';

  @override
  String get chooseSupportAmount =>
      'Επιλέξτε την τιμή σας (Διαφάνεια για υποστήριξη):';

  @override
  String get poorGang => 'Είμαι φτωχή συμμορία 🥀✌️';

  @override
  String get launchOfferMinimum => 'Ελάχιστη προσφορά εκκίνησης 🚀';

  @override
  String get buyMeCoffee => 'Αγόρασέ μου έναν καφέ ☕';

  @override
  String get superSupporter => 'Super Υποστηρικτής 🔥';

  @override
  String get feature => 'Χαρακτηριστικό';

  @override
  String get freeTier => 'Δωρεάν Επίπεδο';

  @override
  String get premium => 'Ασφάλιστρο';

  @override
  String get chatLocks => 'Κλειδαριές συνομιλίας';

  @override
  String get maxOneRoom => 'Μέγιστο 1 δωμάτιο';

  @override
  String get unlimited => 'Απεριόριστο';

  @override
  String get biometrics => 'Βιομετρία';

  @override
  String get disabled => '🚫 ΑμεΑ';

  @override
  String supportWithSats(String amount) {
    return 'Υποστήριξη με $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ Προσφορά πληρωμής BOLT12 • Πατήστε για αντιγραφή';

  @override
  String get boltOfferCopied => 'Η προσφορά πληρωμής BOLT12 αντιγράφηκε';

  @override
  String get tapToCopyBoltOffer =>
      'Πατήστε για να αντιγράψετε την προσφορά πληρωμής BOLT12';

  @override
  String get simpleInstructionsToUnlock => '📬 Απλές οδηγίες για ξεκλείδωμα:';

  @override
  String unlockInstructions(String username) {
    return '1. Πληρώστε χρησιμοποιώντας το Πορτοφόλι Phoenix στο Android (ελάχιστο 7.500 για ξεκλείδωμα — εκτιμάται πάντα περισσότερο).\n2. Τραβήξτε ένα στιγμιότυπο οθόνης της οθόνης επιβεβαίωσης της επιτυχημένης συναλλαγής σας.\n3. Στείλτε αυτό το στιγμιότυπο οθόνης στο jounaidnadirmed@gmail.com και πείτε μου το μοναδικό όνομα χρήστη του λογαριασμού σας: \'$username\' για να ξέρω ποιος πλήρωσε.\n4. Πληκτρολογήστε οτιδήποτε στο παρακάτω πλαίσιο για να αποθηκεύσετε το αίτημά σας σε αυτήν τη συσκευή:';
  }

  @override
  String get supportRequestHint =>
      'Πληκτρολογήστε το όνομά σας ή τις πληροφορίες συναλλαγής εδώ...';

  @override
  String get maybeLater => 'Ίσως Αργότερα';

  @override
  String get submitProof => 'Υποβολή Απόδειξης';

  @override
  String get couldNotOpenWallet =>
      'Το πορτοφόλι δεν ήταν δυνατό να ανοίξει. Αντιγράψτε τον παρακάτω κωδικό.';

  @override
  String get proofSubmittedSnackbar =>
      'Υποβλήθηκε απόδειξη. Μη αυτόματος έλεγχος: 24–48 ώρες (εξαιρούνται τα Σαββατοκύριακα).';

  @override
  String get loadingChats => 'Φόρτωση συνομιλιών...';

  @override
  String get noChatsYetTitle => 'Δεν υπάρχουν συνομιλίες ακόμα';

  @override
  String get noChatsYetHint =>
      'Μια συνομιλία ξεκινά όταν σαρώνετε τον κωδικό CRYPT QR του άλλου ατόμου. Ανοίξτε τη σελίδα ταυτότητάς σας για να μοιραστείτε τη δική σας ώστε να τη σαρώσει.';

  @override
  String get scanQrToStartChat => 'Σαρώστε έναν κωδικό QR';

  @override
  String get noChatsMatchSearch =>
      'Καμία συνομιλία δεν αντιστοιχεί στην αναζήτησή σας';

  @override
  String get noChatsMatchSearchHint =>
      'Δοκιμάστε ένα διαφορετικό όνομα ή διαγράψτε την αναζήτηση για να δείτε κάθε συνομιλία.';

  @override
  String get requestSentTitle => 'Το αίτημα στάλθηκε';

  @override
  String requestSentBody(String username) {
    return 'Το αίτημά σας πήγε στο $username. Περιμένετε μέχρι να το αποδεχτούν.';
  }

  @override
  String get requestSentKeepOpen =>
      'Η συνομιλία ανοίγει μόλις αποδεχτούν. Κρατήστε το CRYPT ανοιχτό σε αυτήν τη συσκευή για να μην το χάσετε.';

  @override
  String get requestSentGotIt => 'Κατάλαβα';

  @override
  String get scanCouldNotReadCode =>
      'Δεν ήταν δυνατή η ανάγνωση αυτού του κωδικού. Σαρώστε έναν κωδικό QR CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'Από αυτόν τον κωδικό λείπει η ταυτότητα του ατόμου. Σαρώστε τον κωδικό από τη σελίδα ταυτότητάς τους.';

  @override
  String get scanOwnIdentityMissing =>
      'Λείπει το δικό σας κλειδί κρυπτογράφησης. Αποσυνδεθείτε και συνδεθείτε ξανά και, στη συνέχεια, σαρώστε ξανά.';

  @override
  String get noLightningWalletFound =>
      'Δεν βρέθηκε πορτοφόλι Lightning. Εγκαταστήστε ένα ή αντιγράψτε τη διεύθυνση και επικολλήστε την σε ένα πορτοφόλι.';

  @override
  String get settingsSectionAppearance => 'Εμφάνιση';

  @override
  String get settingsSectionPrivacy => 'Απόρρητο και ασφάλεια';

  @override
  String get settingsSectionPremium => 'Ασφάλιστρο';

  @override
  String get settingsSectionHelp => 'Βοήθεια και νομική';

  @override
  String get settingsSectionAdministration => 'Διοίκηση';

  @override
  String get settingsSectionAccount => 'Λογαριασμός';

  @override
  String get settingsProtectTitle =>
      'Προστατέψτε τις ρυθμίσεις με τον κύριο κωδικό πρόσβασης';

  @override
  String get settingsProtectSubtitle =>
      'Απαιτείται κωδικός πρόσβασης για πρόσβαση στις ρυθμίσεις';

  @override
  String get chatLockSetPinSubtitle =>
      'Πατήστε για να ορίσετε το δικό σας PIN για αυτήν τη συνομιλία';

  @override
  String get premiumTileTitle => 'Αποκτήστε το Lifetime Premium';

  @override
  String get premiumActiveSubtitle =>
      'Το Premium είναι ενεργοποιημένο για τον λογαριασμό σας';

  @override
  String get premiumPendingSubtitle =>
      'Αναμονή για έναν διαχειριστή να ελέγξει το στιγμιότυπο οθόνης σας';

  @override
  String get premiumHowItWorks => 'Πώς λειτουργεί το premium';

  @override
  String get reportProblemTitle => 'Αναφέρετε ένα πρόβλημα';

  @override
  String get reportProblemSubtitle =>
      'Σφάλματα, κατάχρηση ή ανεπιθύμητη αλληλογραφία';

  @override
  String get adminAccessTitle => 'Πρόσβαση διαχειριστή';

  @override
  String get adminAccessSubtitle =>
      'Εισαγάγετε τον κωδικό διαχειριστή σας για να ανοίξετε τον πίνακα';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — δικός σας κωδικός, μόνο αυτή η συνομιλία';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount μία φορά με το πορτοφόλι Lightning και, στη συνέχεια, στείλτε ένα στιγμιότυπο οθόνης';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Το στιγμιότυπο οθόνης σας είναι μέσα. Ένας διαχειριστής το ελέγχει και το premium ενεργοποιείται για τον λογαριασμό σας εντός $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Πληρώστε $amount με $method ή $wallet.\n2. Στιγμιότυπο οθόνης της επιβεβαίωσης πληρωμής.\n3. Στείλτε το από Υποβολή απόδειξης πληρωμής.\n4. Το Premium ενεργοποιείται και παραμένει αναμμένο για όλη τη ζωή.\n\nΤο CRYPT έχει κατασκευαστεί από έναν σόλο προγραμματιστή και αυτή είναι η όλη προσφορά: μία πληρωμή, χωρίς συνδρομή.';
  }

  @override
  String get reportIntro =>
      'Πες μας τι έγινε. Εάν αναφέρετε ένα άλλο άτομο, προσθέστε το όνομα χρήστη του, ώστε να μπορέσουμε να ενεργήσουμε στον σωστό λογαριασμό.';

  @override
  String get reportSent => 'Η αναφορά στάλθηκε. Σας ευχαριστώ.';

  @override
  String get reportSendFailed => 'Δεν ήταν δυνατή η αποστολή της αναφοράς.';

  @override
  String get reportTypeLabel => 'Τύπος αναφοράς';

  @override
  String get reportCategoryBug => 'Σφάλμα';

  @override
  String get reportCategoryAbuse => 'Κατάχρηση';

  @override
  String get reportCategorySpam => 'Ανεπιθύμητη αλληλογραφία';

  @override
  String get reportCategoryOther => 'Άλλο';

  @override
  String get reportUsernameLabel => 'Το όνομα χρήστη τους (προαιρετικό)';

  @override
  String get reportUsernameHint => 'π.χ. κάποιος_που_θέλεις_αναφέρθηκε';

  @override
  String get reportDetailsLabel => 'Τι έγινε;';

  @override
  String get reportScreenshotsLabel => 'Στιγμιότυπα οθόνης';

  @override
  String get reportAddScreenshot => 'Προσθήκη στιγμιότυπου οθόνης';

  @override
  String get reportSendButton => 'Αποστολή αναφοράς';

  @override
  String get reportPrivacyNote =>
      'Οι αναφορές ελέγχονται από έναν διαχειριστή. Τα στιγμιότυπα οθόνης αποθηκεύονται ιδιωτικά και είναι ορατά μόνο στους επόπτες.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount μια φορά, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Χωρίς συνδρομή και τίποτα για ανανέωση. Πληρώστε με $method, στείλτε ένα στιγμιότυπο οθόνης της επιβεβαίωσης και το premium ενεργοποιείται εντός $window.';
  }

  @override
  String get premiumSoloNote =>
      'Το CRYPT κατασκευάζεται από έναν σόλο προγραμματιστή. Το Premium είναι αυτό που το διατηρεί χωρίς διαφημίσεις και διατηρείται ενεργά.';

  @override
  String get premiumStepPay => 'Πληρώστε με το πορτοφόλι σας';

  @override
  String get premiumLightningAddressLabel => 'Διεύθυνση Lightning';

  @override
  String get premiumOpenWallet => 'Ανοίξτε το πορτοφόλι';

  @override
  String get premiumCopyAddress => 'Αντιγραφή διεύθυνσης';

  @override
  String get premiumWorksWith =>
      'Λειτουργεί με το Phoenix και οποιοδήποτε άλλο πορτοφόλι Lightning.';

  @override
  String get premiumStepScreenshot => 'Στείλτε το στιγμιότυπο οθόνης σας';

  @override
  String get premiumScreenshotHint =>
      'Τραβήξτε ένα στιγμιότυπο οθόνης της επιβεβαίωσης πληρωμής στο πορτοφόλι Lightning και επισυνάψτε το παρακάτω.';

  @override
  String get premiumAttachScreenshot => 'Επισύναψη στιγμιότυπου οθόνης';

  @override
  String get premiumReplaceScreenshot => 'Αντικατάσταση στιγμιότυπου οθόνης';

  @override
  String get premiumStepAmount => 'Επιβεβαιώστε το ποσό';

  @override
  String get premiumAmountLabel => 'Ποσό που πληρώσατε (USD)';

  @override
  String get premiumNoteLabel => 'Σημείωση (προαιρετικό)';

  @override
  String get premiumSendProof => 'Στείλε μου την απόδειξη';

  @override
  String get premiumAddressCopied => 'Η διεύθυνση Lightning αντιγράφηκε.';

  @override
  String get premiumAttachConfirmation =>
      'Επισυνάψτε ένα στιγμιότυπο οθόνης της επιβεβαίωσης πληρωμής σας.';

  @override
  String get premiumSendProofFailed =>
      'Δεν ήταν δυνατή η αποστολή της απόδειξης πληρωμής.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Ελάχιστο $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Η ενεργοποίηση διαρκεί $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Η απόδειξη ελήφθη. Το Premium είναι ενεργοποιημένο εντός $window.';
  }

  @override
  String get premiumTableFeature => 'Χαρακτηριστικό';

  @override
  String get premiumTableFree => 'Δωρεάν';

  @override
  String get premiumTablePremium => 'Ασφάλιστρο';

  @override
  String get premiumTableEncrypted => 'Κρυπτογραφημένα μηνύματα peer-to-peer';

  @override
  String get premiumTableMessagesStay =>
      'Τα μηνύματα παραμένουν στις συσκευές σας';

  @override
  String get premiumTableChatLocks =>
      'Συζητήσεις κλειδωμένες με το δικό σας PIN';

  @override
  String get premiumTableFingerprint =>
      'Ξεκλείδωμα με δακτυλικό αποτύπωμα ή πρόσωπο';

  @override
  String get premiumTablePrice => 'Τιμή';

  @override
  String get premiumTableAccess => 'Πρόσβαση';

  @override
  String get premiumTableIncluded => 'Περιλαμβάνεται';

  @override
  String get premiumTableOneChat => '1 συνομιλία';

  @override
  String get premiumTableUnlimited => 'Απεριόριστο';

  @override
  String get premiumTableNotIncluded => 'Δεν περιλαμβάνεται';

  @override
  String get premiumTableFreeValue => 'Δωρεάν';

  @override
  String get premiumTableWhileFree => 'Ενώ η εφαρμογή είναι δωρεάν';

  @override
  String get premiumTableLifetime => 'Διάρκεια ζωής';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Μία πληρωμή $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Μία πληρωμή $amount και premium είναι δική σας εφ\' όρου ζωής. Δεν υπάρχει συνδρομή και τίποτα για ανανέωση.';
  }

  @override
  String get settingsSaveFailed =>
      'Δεν ήταν δυνατή η αποθήκευση αυτής της ρύθμισης. Προσπαθήστε ξανά.';

  @override
  String get settingsLockFailed =>
      'Δεν ήταν δυνατό να κλειδωθεί αυτή η συνομιλία. Προσπαθήστε ξανά.';

  @override
  String get settingsUnlockFailed =>
      'Δεν ήταν δυνατό το ξεκλείδωμα αυτής της συνομιλίας. Προσπαθήστε ξανά.';

  @override
  String pinSetTitle(String chat) {
    return 'Ορίστε ένα PIN για $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Επιβεβαιώστε το PIN για $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Αυτό το PIN ανοίγει μόνο $chat. Κάθε συνομιλία έχει το δικό της PIN, που επιλέγετε εσείς. Δεν υπάρχει ενιαίος κωδικός για την εφαρμογή.';
  }

  @override
  String get pinMismatch =>
      'Τα PIN δεν ταίριαζαν. Το κλείδωμα δεν είναι ενεργοποιημένο.';

  @override
  String get biometricNotSetUp =>
      'Δεν έχει ρυθμιστεί δακτυλικό αποτύπωμα ή ξεκλείδωμα προσώπου σε αυτήν τη συσκευή.';

  @override
  String get biometricVerifyFailed =>
      'Δεν ήταν δυνατή η επαλήθευση ότι είστε εσείς σε αυτήν τη συσκευή.';

  @override
  String get lightningAddressCopied =>
      'Η διεύθυνση Lightning αντιγράφηκε. Επικολλήστε το σε ένα πορτοφόλι για να πληρώσετε.';

  @override
  String get accountSuspended => 'Ο λογαριασμός έχει ανασταλεί';

  @override
  String get premiumLifetimeAccess => 'Δια βίου Premium Πρόσβαση';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Πληρώστε $amount από $method στη διεύθυνση Lightning παραπάνω.';
  }

  @override
  String get premiumActivationStep2 =>
      'Τραβήξτε ένα στιγμιότυπο οθόνης της επιβεβαίωσης πληρωμής και στείλτε το ως απόδειξη πληρωμής.';

  @override
  String get pinFourDigits => 'Εισαγάγετε ακριβώς 4 ψηφία.';

  @override
  String get scanOwnCode =>
      'Αυτός είναι ο δικός σας κωδικός. Σαρώστε τον κωδικό CRYPT κάποιου άλλου για να ξεκινήσετε μια συνομιλία μαζί του.';

  @override
  String get couldNotGenerateQrImage =>
      'Δεν ήταν δυνατή η δημιουργία εικόνας QR';

  @override
  String get conversationUpdateFailed =>
      'Η ενημέρωση της συνομιλίας απέτυχε. Προσπαθήστε ξανά.';

  @override
  String get conversationCreationFailed =>
      'Η δημιουργία συνομιλίας απέτυχε. Προσπαθήστε ξανά.';

  @override
  String get accountSuspendedByAdmin =>
      'Αυτός ο λογαριασμός έχει τεθεί σε αναστολή από έναν διαχειριστή.';

  @override
  String get conversationRequestFailedTitle => 'Δεν ήταν δυνατή η σύνδεση';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Ο λογαριασμός σας λείπει ένα όνομα χρήστη. Αποσυνδεθείτε και επιστρέψτε και δοκιμάστε ξανά.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Λείπει το δικό σας κλειδί κρυπτογράφησης. Αποσυνδεθείτε και επιστρέψτε και δοκιμάστε ξανά.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Αυτός ο κωδικός δεν ταιριάζει με αυτήν τη σύνδεση. Σαρώστε ξανά τον κωδικό από τη σελίδα ταυτότητάς τους.';

  @override
  String get conversationRequestFailedSignaling =>
      'Δεν ήταν δυνατή η επικοινωνία με τον διακομιστή για αποδοχή αυτού του αιτήματος. Ελέγξτε τη σύνδεσή σας και δοκιμάστε ξανά.';

  @override
  String get premiumYourLightningWallet => 'Lightning πορτοφόλι σας';

  @override
  String get premiumActivationWindow => '24-48 ώρες (εκτός Σαββατοκύριακου)';

  @override
  String get premiumLockLimitMessage =>
      'Ο δωρεάν λογαριασμός σας κλειδώνει ήδη μία συνομιλία. Το Premium κλειδώνει κάθε συνομιλία που έχετε και επιτρέπει σε καθεμία να ανοίγει με το δακτυλικό σας αποτύπωμα ή το πρόσωπό σας αντί για ένα PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Πληρώστε $amount με το πορτοφόλι σας';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Πατήστε για να αντιγράψετε τη διεύθυνση Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Το ξεκλείδωμα με δακτυλικό αποτύπωμα είναι μια κορυφαία λειτουργία. Είτε έτσι είτε αλλιώς, ο κωδικός που ορίζετε ανήκει μόνο σε αυτήν τη συνομιλία.';

  @override
  String get thisChat => 'αυτή η συνομιλία';

  @override
  String get directP2pEncrypted =>
      'Απευθείας P2P · κρυπτογραφημένο από άκρο σε άκρο';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Απευθείας P2P · σταμάτησε στο βήμα $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Απευθείας P2P · βήμα $step του $total';
  }

  @override
  String get handshakeStepIdentity => 'Ταυτότητα';

  @override
  String get handshakeStepPeer => 'Ομότιμος';

  @override
  String get handshakeStepOffer => 'Προσφορά';

  @override
  String get handshakeStepAnswer => 'Απάντηση';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => 'Ασφαλής';

  @override
  String get traceIdentityReady => 'Έτοιμη ταυτότητα';

  @override
  String get tracePeerReady => 'έτοιμη σύνδεση ομοτίμων';

  @override
  String get traceChannelOpen => 'ΑΝΟΙΧΤΟ ΚΑΝΑΛΙ ΔΕΔΟΜΕΝΩΝ';

  @override
  String traceOfferSent(String username) {
    return 'η προσφορά στάλθηκε στο $username';
  }

  @override
  String get traceHandshakeFailed => 'η χειραψία απέτυχε, ανακατασκευή';

  @override
  String get traceOfferReceived => 'ελήφθη προσφορά';

  @override
  String get traceAnswerSent => 'η απάντηση στάλθηκε';

  @override
  String get traceAnswerApplying => 'απάντηση που ελήφθη και εφαρμόζεται';

  @override
  String get traceAnswerApplied => 'εφαρμόστηκε απάντηση';

  @override
  String get traceCandidateReceived => 'υποψήφιος έλαβε';

  @override
  String get reportValidationTooShort =>
      'Περιγράψτε το πρόβλημα με τουλάχιστον 10 χαρακτήρες.';

  @override
  String get reportValidationTooLong =>
      'Κρατήστε την περιγραφή κάτω από 4000 χαρακτήρες.';

  @override
  String get reportValidationInvalidUsername =>
      'Αυτό το όνομα χρήστη περιέχει χαρακτήρες που δεν επιτρέπονται.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Μπορείτε να επισυνάψετε το πολύ 4 στιγμιότυπα οθόνης.';

  @override
  String get reportValidationEmpty => 'Δεν υπάρχει τίποτα για αναφορά.';

  @override
  String get proofValidationEmpty => 'Δεν υπάρχει τίποτα για υποβολή.';

  @override
  String get proofValidationAmountMissing =>
      'Εισαγάγετε το ποσό που πληρώσατε.';

  @override
  String get proofValidationAmountBelowMin =>
      'Η ελάχιστη πληρωμή είναι 5 \$ USD.';

  @override
  String get proofValidationAmountTooLarge => 'Αυτό το ποσό είναι πολύ μεγάλο.';

  @override
  String get proofValidationAmountInvalid =>
      'Αυτό το ποσό δεν είναι έγκυρος αριθμός.';

  @override
  String get proofValidationMethodMissing => 'Επιλέξτε πώς πληρώσατε.';

  @override
  String get proofValidationReferenceMissing =>
      'Εισαγάγετε την αναφορά συναλλαγής από την απόδειξή σας.';

  @override
  String get proofValidationReferenceTooLong =>
      'Αυτή η αναφορά είναι πολύ μεγάλη.';

  @override
  String get proofValidationNoteTooLong =>
      'Κρατήστε τη σημείωση κάτω από 500 χαρακτήρες.';

  @override
  String get chatLockBiometricFailed =>
      'Αυτή η συνομιλία είναι κλειδωμένη με το δακτυλικό σας αποτύπωμα ή το ξεκλείδωμα προσώπου και αυτός ο έλεγχος δεν πέρασε. Απενεργοποιήστε το κλείδωμα στις Ρυθμίσεις εάν πρέπει να μπείτε χωρίς αυτό.';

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

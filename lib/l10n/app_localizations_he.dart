// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appName => 'קריפט';

  @override
  String get termsAndConditions => 'תנאים והגבלות';

  @override
  String get settingsTermsAndConditions => 'תנאים והגבלות';

  @override
  String get termsIntro =>
      'CRYPT הוא יישום בשלב מוקדם לחיבור אנשים ישירות לשיחות. אתה אחראי לשימוש הולם באפליקציה ולשמירה על אבטחת אישורי החשבון שלך.';

  @override
  String get termsConnectivity =>
      'CRYPT משתמש בשירותים מקוונים כדי לעזור למכשירים לגלות וליצור חיבורים. הזמינות והתנהגות החיבור עשויים להשתנות ככל שהאפליקציה מתפתחת. נא לא להסתמך על CRYPT כאמצעי התקשורת היחיד שלך.';

  @override
  String get termsAgreement =>
      'על ידי המשך, אתה מאשר שקראת ומסכים להשתמש ב-CRYPT תחת תנאים אלה.';

  @override
  String get agreeTerms => 'אני מסכים לתנאים וההגבלות';

  @override
  String get agreeAndContinue => 'מסכים והמשך';

  @override
  String get beforeYouStart => 'לפני שתתחיל';

  @override
  String get connected => 'מחובר';

  @override
  String get connectFirstThenChat => 'התחבר קודם, ואז צ\'אט';

  @override
  String get betaIntro =>
      'CRYPT היא גרסת בטא מוקדמת, כך שהחוויה עשויה להשתפר בגרסאות עתידיות.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT עובד כמו מכשיר קשר: שני האנשים צריכים להיות מקוונים ו-CRYPT פתוח בו-זמנית כדי ליצור את החיבור.';

  @override
  String get howToUseCrypt =>
      'כיצד להשתמש ב- CRYPT:\n1. סרוק את קוד ה-CRYPT QR של האדם האחר.\n2. שני האנשים צריכים CRYPT פתוח ומקוון.\n3. המתן בזמן ש-CRYPT יוצר את חיבור ה-P2P.\n4. המתן עד שהמצב \"מתחבר...\" ייעלם והחיבור יתבצע.\n5. לאחר חיבור, אתה יכול להתחיל בצ\'אט.';

  @override
  String get messageStorageExplanation =>
      'ההודעות שלך נועדו לעבור ישירות בין מכשירים מחוברים. CRYPT אינו מאחסן את הודעות הצ\'אט שלך בשרתים שלנו. השרת עוזר כרגע בחיבור ובאותות, והיסטוריית הצ\'אט לא נשמרת בשרת. אם האדם השני נמצא במצב לא מקוון, לא ניתן ליצור את חיבור ה-P2P הנוכחי.';

  @override
  String get settingsAndSupportExplanation =>
      'בקר בהגדרות כדי להתאים אישית את חוויית CRYPT שלך. אפשרויות נוספות להתאמה אישית יגיעו בקרוב.\n\nרוצה לתמוך ב- CRYPT? אתה יכול למצוא את אפשרות התרומה בהגדרות.';

  @override
  String get saving => 'שומר...';

  @override
  String get continueToCrypt => 'המשך ל-CRYPT';

  @override
  String get showSplashScreen => 'הצג מסך פתיחה';

  @override
  String get retry => 'נסה שוב';

  @override
  String get connectionFailed => 'החיבור נכשל';

  @override
  String get connectionFailedDetails =>
      'החיבור נכשל. שני המכשירים חייבים להיות מקוונים עם CRYPT פתוח כדי להתחבר.';

  @override
  String get gallery => 'גלריה';

  @override
  String get alignQrCode => 'יישר קוד QR';

  @override
  String get scanFromGallery => 'סרוק מהגלריה';

  @override
  String get couldNotScanImage => 'לא ניתן לסרוק תמונה.';

  @override
  String couldNotShareQrCode(String error) {
    return 'לא ניתן היה לשתף קוד QR: $error';
  }

  @override
  String newContact(String username) {
    return 'איש קשר חדש: $username';
  }

  @override
  String get publicEncryptionKeyMissing => 'מפתח ההצפנה הציבורי שלך חסר.';

  @override
  String get contactEncryptionKeyMissing => 'מפתח הצפנת איש קשר חסר.';

  @override
  String get localEncryptionKeyMissing => 'מפתח הצפנה מקומי חסר.';

  @override
  String get noQrCodeFound => 'לא נמצא קוד QR בתמונה זו.';

  @override
  String get shareQrCode => 'שתף קוד QR';

  @override
  String get welcome => 'ברוך הבא';

  @override
  String get login => 'התחבר';

  @override
  String get signup => 'הירשם';

  @override
  String get settings => 'הגדרות';

  @override
  String get chats => 'צ\'אטים';

  @override
  String get typeMessage => 'הקלד הודעה...';

  @override
  String get send => 'שלח';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'מתחבר...';

  @override
  String get connectingP2p => 'מתחבר ל-P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P לא מוכן.';

  @override
  String get searchLanguage => 'שפת חיפוש...';

  @override
  String get language => 'שפה';

  @override
  String get forceEscapeSignOutTitle => 'לאלץ יציאה?';

  @override
  String get forceEscapeSignOutContent => 'אזהרה: כל נתוני המכשיר יימחקו.';

  @override
  String get cancel => 'בטל';

  @override
  String get wipeDevice => 'נגב את המכשיר';

  @override
  String get accountDestructionAlertTitle => 'מחיקת חשבון';

  @override
  String get accountDestructionWarning =>
      'אזהרה: נתוני המכשיר והודעות מרחוק יימחקו.';

  @override
  String get accountDestructionCriticalNotice =>
      'קריטי: קודים שגויים נועלים את המערכת. השתמש בסיסמת החשבון שלך או בחילוץ חירום.';

  @override
  String verificationSecurityKey(String code) {
    return 'מפתח אבטחה: $code';
  }

  @override
  String get copyDigitsHint => 'העתק את 5 הספרות';

  @override
  String get codeMismatchNotice =>
      'אי התאמה בקוד. הזן את סיסמת המאסטר שלך או המתן 10 דקות.';

  @override
  String get accountPasswordLabel => 'סיסמת חשבון';

  @override
  String get deleteEverythingPermanently => 'מחק הכל';

  @override
  String get escapeAndPurgeDeviceData => 'בריחה ומחק נתונים';

  @override
  String get addContact => 'הוסף איש קשר';

  @override
  String get addContactConfirmation => 'להוסיף איש קשר זה?';

  @override
  String get noMessagesYet => 'עדיין אין הודעות';

  @override
  String get addNewContact => 'איש קשר חדש';

  @override
  String get usernameLabel => 'שם משתמש';

  @override
  String get nicknameOptionalLabel => 'כינוי (אופציונלי)';

  @override
  String get add => 'הוסף';

  @override
  String get usernameCannotBeEmpty => 'נדרש שם משתמש';

  @override
  String contactAlreadyExists(String name) {
    return 'איש הקשר \'$name\' כבר קיים.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'המשתמש \'$name\' לא נמצא. סוד משותף אינו זמין.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'נוסף $name!';
  }

  @override
  String get contacts => 'אנשי קשר';

  @override
  String get noContactsYet => 'עדיין אין אנשי קשר';

  @override
  String get securityLockoutActive => 'נעילת אבטחה';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'יותר מדי ניסיונות. ננעל למשך $minutes דקות.';
  }

  @override
  String get acknowledge => 'תודו';

  @override
  String get accessBlocked => 'הגישה חסומה';

  @override
  String accessSuspended(int minutes) {
    return '5 משחקים כושלים. הושעה למשך $minutes דקות.';
  }

  @override
  String get ok => 'בסדר';

  @override
  String unlockSecureNode(String username) {
    return 'ביטול נעילה: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'ניסיונות שנותרו: $count';
  }

  @override
  String get secureKeyPasscode => 'קוד אבטחה';

  @override
  String get warningHardwareLockout => 'אזהרה: הכישלון הבא נועל את האבטחה.';

  @override
  String get abort => 'הפסק';

  @override
  String get authenticate => 'אימות';

  @override
  String get searchPipelinesHint => 'חפש חיבורים מאובטחים...';

  @override
  String get zeroPipelinesDiscovered => 'לא נמצאו קשרים.';

  @override
  String get processingDecryption => 'מפענח...';

  @override
  String get decrypting => 'מפענח...';

  @override
  String get decryptionError => '[שגיאת פענוח]';

  @override
  String get cryptContainerSecure => 'מיכל קריפט מאובטח';

  @override
  String get connectAnAccount => 'חבר חשבון';

  @override
  String get username => 'שם משתמש';

  @override
  String get password => 'סיסמה';

  @override
  String get enterMasterSecurityPassword => 'הזן את סיסמת המאסטר שלך';

  @override
  String get pleaseFillAllFields => 'מלא את כל השדות';

  @override
  String get wrongUsernameOrPassword => 'שם משתמש או סיסמה שגויים';

  @override
  String loginError(String error) {
    return 'שגיאת התחברות: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'אין חשבון? הירשם';

  @override
  String get myIdentity => 'הזהות שלי';

  @override
  String get scanToAddMe => 'סרוק כדי להוסיף אותי';

  @override
  String get shareProfileLink => 'שתף פרופיל';

  @override
  String addMeOnCrypt(String link) {
    return 'הוסף אותי ב-CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'סרוק QR';

  @override
  String get invalidCryptQrFormat => 'קוד QR CRYPT לא חוקי.';

  @override
  String get userScanned => 'המשתמש נסרק!';

  @override
  String addingUser(String username) {
    return 'מוסיף $username...';
  }

  @override
  String get defaultUser => 'משתמש';

  @override
  String get createAccount => 'צור חשבון';

  @override
  String get keepPasswordSecureHint =>
      'שמור על זה בטוח. לא ניתן לשנות את הסיסמה.';

  @override
  String get pleaseFillInAllFields => 'מלא את כל השדות';

  @override
  String get usernameExceedsLimit => 'שם משתמש מקסימום: 20 תווים';

  @override
  String get invalidUsernameCharacters => 'השתמש באותיות, מספרים, _ או - בלבד.';

  @override
  String get weakPasswordNotice =>
      'השתמש ב-8+ תווים, מספר אחד, 1 אותיות רישיות.';

  @override
  String get unableToGenerateUniqueUsername => 'לא ניתן ליצור שם משתמש ייחודי.';

  @override
  String get accountCreated => 'חשבון נוצר';

  @override
  String yourUsernameIs(String username) {
    return 'שם המשתמש שלך:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'שם המשתמש \'$chosen\' נלקח.\n\nשם המשתמש שלך:\n\n$assigned\n\nשמור אותו לכניסה.';
  }

  @override
  String get continueText => 'המשך';

  @override
  String failedToGenerateIdentity(String error) {
    return 'יצירת הזהות נכשלה: $error';
  }

  @override
  String get welcomeToCrypt => 'ברוכים הבאים ל-CRYPT';

  @override
  String get signupDescription => 'צור שם משתמש וסיסמה ליצירת מפתחות P2P.';

  @override
  String get chooseAUsername => 'בחר שם משתמש';

  @override
  String get usernameHelperText =>
      'אל תשתמש בשם האמיתי שלך. אם נלקח, מתווספת סיומת.';

  @override
  String get masterAuthenticationRequired => 'אימות מאסטר';

  @override
  String get verify => 'אמת';

  @override
  String get darkThemeMode => 'נושא אפל';

  @override
  String get secureConversations => 'שיחות מאובטחות';

  @override
  String get noActiveConversations =>
      'אין צ\'אטים פעילים. התחל אחד כדי להפעיל מנעולים.';

  @override
  String get logout => 'התנתק';

  @override
  String get wipeDeviceAndEscape => 'נגב את המכשיר';

  @override
  String get falsePassword => 'סיסמה שגויה';

  @override
  String accessSuspendedTimer(String time) {
    return 'הגישה הושעתה. נסה שוב ב-$time.';
  }

  @override
  String get selectSecureLockMethod => 'בחר שיטת נעילה';

  @override
  String get selectSecureLockDescription =>
      'לנעול באמצעות טביעת אצבע או PIN בן 4 ספרות?';

  @override
  String get fourDigitPin => 'PIN בן 4 ספרות';

  @override
  String get fingerprintUnlock => 'טביעת אצבע 🔓';

  @override
  String get supportSoloDeveloper => 'מפתח תמיכה';

  @override
  String get supportIntro =>
      'היי! 👋 אני מפתח סולו שעובד קשה על CRYPT. אין לי תקציב או מימון תאגידי. אני סומך לחלוטין על הכנות והאמפתיה שלך כדי להמשיך ולשפר את האפליקציה ולהבטיח ללא פרסומות לנצח.';

  @override
  String get chooseSupportAmount => 'בחר את המחיר שלך (החלק לתמיכה):';

  @override
  String get poorGang => 'אני חבורה מסכנה 🥀✌️';

  @override
  String get launchOfferMinimum => 'הצעת השקה מינימום 🚀';

  @override
  String get buyMeCoffee => 'קנה לי קפה ☕';

  @override
  String get superSupporter => 'סופר תומך 🔥';

  @override
  String get feature => 'תכונה';

  @override
  String get freeTier => 'דרג חינם';

  @override
  String get premium => 'פרימיום';

  @override
  String get chatLocks => 'מנעולי צ\'אט';

  @override
  String get maxOneRoom => 'מקסימום חדר אחד';

  @override
  String get unlimited => 'ללא הגבלה';

  @override
  String get biometrics => 'ביומטריה';

  @override
  String get disabled => '🚫 מושבת';

  @override
  String supportWithSats(String amount) {
    return 'תמיכה עם $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ BOLT12 הצעת תשלום • הקש כדי להעתיק';

  @override
  String get boltOfferCopied => 'הצעת תשלום BOLT12 הועתקה';

  @override
  String get tapToCopyBoltOffer => 'הקש כדי להעתיק את הצעת התשלום של BOLT12';

  @override
  String get simpleInstructionsToUnlock => '📬 הוראות פשוטות לביטול הנעילה:';

  @override
  String unlockInstructions(String username) {
    return '1. שלם באמצעות ארנק הפניקס באנדרואיד (מינימום 7,500 לפתיחת הנעילה - תמיד יתקבל בברכה).\n2. צלם צילום מסך של מסך אישור העסקה המוצלחת שלך.\n3. אימייל את צילום המסך הזה לכתובת jounaidnadirmed@gmail.com ותגיד לי את שם המשתמש הייחודי של החשבון שלך: \'$username\' כדי שאדע מי שילם.\n4. הקלד כל דבר בתיבה למטה כדי לשמור את הבקשה שלך במכשיר זה:';
  }

  @override
  String get supportRequestHint => 'הקלד את שמך או פרטי העסקה שלך כאן...';

  @override
  String get maybeLater => 'אולי מאוחר יותר';

  @override
  String get submitProof => 'שלח הוכחה';

  @override
  String get couldNotOpenWallet => 'הארנק לא הצליח לפתוח. העתק את הקוד למטה.';

  @override
  String get proofSubmittedSnackbar =>
      'הוכחה הוגשה. סקירה ידנית: 24–48 שעות (לא נכלל בסופי שבוע).';

  @override
  String get loadingChats => 'טוען צ\'אטים...';

  @override
  String get noChatsYetTitle => 'עדיין אין צ\'אטים';

  @override
  String get noChatsYetHint =>
      'צ\'אט מתחיל כאשר אתה סורק את קוד ה-CRYPT QR של האדם האחר. פתח את דף הזהות שלך כדי לשתף את שלך כדי שהם יוכלו לסרוק אותו.';

  @override
  String get scanQrToStartChat => 'סרוק קוד QR';

  @override
  String get noChatsMatchSearch => 'אין צ\'אטים שתואמים לחיפוש שלך';

  @override
  String get noChatsMatchSearchHint =>
      'נסה שם אחר, או נקה את החיפוש כדי לראות כל צ\'אט.';

  @override
  String get requestSentTitle => 'הבקשה נשלחה';

  @override
  String requestSentBody(String username) {
    return 'הבקשה שלך הועברה ל-$username. אנא המתן בזמן שהם מקבלים את זה.';
  }

  @override
  String get requestSentKeepOpen =>
      'הצ\'אט נפתח ברגע שהם מקבלים. השאר את CRYPT פתוח במכשיר הזה כדי שלא תחמיץ אותו.';

  @override
  String get requestSentGotIt => 'הבנתי';

  @override
  String get scanCouldNotReadCode =>
      'לא ניתן היה לקרוא את הקוד הזה. סרוק קוד QR CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'הקוד הזה חסר את זהותו של האדם. סרוק את הקוד מדף הזהות שלהם.';

  @override
  String get scanOwnIdentityMissing =>
      'מפתח ההצפנה שלך חסר. צא והיכנס שוב ואז סרוק שוב.';

  @override
  String get noLightningWalletFound =>
      'לא נמצא ארנק Lightning. התקן אחד, או העתק את הכתובת והדבק אותה בארנק.';

  @override
  String get settingsSectionAppearance => 'מראה';

  @override
  String get settingsSectionPrivacy => 'פרטיות ואבטחה';

  @override
  String get settingsSectionPremium => 'פרימיום';

  @override
  String get settingsSectionHelp => 'עזרה וחוקי';

  @override
  String get settingsSectionAdministration => 'מינהל';

  @override
  String get settingsSectionAccount => 'חשבון';

  @override
  String get settingsProtectTitle => 'הגן על הגדרות באמצעות סיסמת אב';

  @override
  String get settingsProtectSubtitle => 'דרוש סיסמה כדי לגשת להגדרות';

  @override
  String get chatLockSetPinSubtitle =>
      'הקש כדי להגדיר את ה-PIN שלך עבור הצ\'אט הזה';

  @override
  String get premiumTileTitle => 'קבל Lifetime Premium';

  @override
  String get premiumActiveSubtitle => 'Premium מופעל עבור החשבון שלך';

  @override
  String get premiumPendingSubtitle =>
      'ממתין למנהל מערכת שיבדוק את צילום המסך שלך';

  @override
  String get premiumHowItWorks => 'איך פרימיום עובד';

  @override
  String get reportProblemTitle => 'דווח על בעיה';

  @override
  String get reportProblemSubtitle => 'באגים, התעללות או ספאם';

  @override
  String get adminAccessTitle => 'גישת מנהל';

  @override
  String get adminAccessSubtitle => 'הזן את קוד הניהול שלך כדי לפתוח את הפאנל';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method - קוד משלו, הצ\'אט הזה בלבד';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount פעם אחת עם ארנק ה-Lightning שלך, ואז שלח צילום מסך';
  }

  @override
  String premiumPendingBody(String window) {
    return 'צילום המסך שלך נמצא. מנהל מערכת בודק את זה והפרימיום מופעל עבור החשבון שלך בתוך $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. שלם $amount עם $method, או $wallet.\n2. צילום מסך את אישור התשלום.\n3. שלח אותו משלח הוכחת תשלום.\n4. פרימיום נדלקת ונשארת לכל החיים.\n\nCRYPT נבנה על ידי מפתח סולו, וזוהי כל ההצעה: תשלום אחד, ללא מנוי.';
  }

  @override
  String get reportIntro =>
      'ספר לנו מה קרה. אם אתה מדווח על אדם אחר, הוסף את שם המשתמש שלו כדי שנוכל לפעול בחשבון הנכון.';

  @override
  String get reportSent => 'הדוח נשלח. תודה לך.';

  @override
  String get reportSendFailed => 'לא ניתן לשלוח את הדוח.';

  @override
  String get reportTypeLabel => 'סוג הדוח';

  @override
  String get reportCategoryBug => 'באג';

  @override
  String get reportCategoryAbuse => 'התעללות';

  @override
  String get reportCategorySpam => 'ספאם';

  @override
  String get reportCategoryOther => 'אחר';

  @override
  String get reportUsernameLabel => 'שם המשתמש שלהם (אופציונלי)';

  @override
  String get reportUsernameHint => 'למשל מישהו_אתה_רוצה_דיווח';

  @override
  String get reportDetailsLabel => 'מה קרה?';

  @override
  String get reportScreenshotsLabel => 'צילומי מסך';

  @override
  String get reportAddScreenshot => 'הוסף צילום מסך';

  @override
  String get reportSendButton => 'שלח דוח';

  @override
  String get reportPrivacyNote =>
      'דוחות נבדקים על ידי מנהל מערכת. צילומי מסך מאוחסנים באופן פרטי והם גלויים רק למנחים.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount פעם אחת, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'אין מנוי ואין מה לחדש. שלם עם $method, שלח צילום מסך של האישור והפרימיום מופעל בתוך $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT נבנה על ידי מפתח סולו. פרימיום הוא מה ששומר אותו ללא פרסומות ומתוחזק באופן פעיל.';

  @override
  String get premiumStepPay => 'שלם עם הארנק שלך';

  @override
  String get premiumLightningAddressLabel => 'כתובת ברק';

  @override
  String get premiumOpenWallet => 'ארנק פתוח';

  @override
  String get premiumCopyAddress => 'העתק כתובת';

  @override
  String get premiumWorksWith => 'עובד עם פיניקס וכל ארנק Lightning אחר.';

  @override
  String get premiumStepScreenshot => 'שלח את צילום המסך שלך';

  @override
  String get premiumScreenshotHint =>
      'צלם צילום מסך של אישור התשלום בארנק ה-Lightning שלך וצרף אותו למטה.';

  @override
  String get premiumAttachScreenshot => 'צרף צילום מסך';

  @override
  String get premiumReplaceScreenshot => 'החלף צילום מסך';

  @override
  String get premiumStepAmount => 'אשר את הסכום';

  @override
  String get premiumAmountLabel => 'סכום ששילמת (דולר ארה\"ב)';

  @override
  String get premiumNoteLabel => 'הערה (אופציונלי)';

  @override
  String get premiumSendProof => 'שלח את ההוכחה שלי';

  @override
  String get premiumAddressCopied => 'כתובת ברק הועתקה.';

  @override
  String get premiumAttachConfirmation => 'צרף צילום מסך של אישור התשלום שלך.';

  @override
  String get premiumSendProofFailed => 'לא ניתן לשלוח את הוכחת התשלום.';

  @override
  String premiumAmountHelper(String amount) {
    return 'מינימום $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'ההפעלה לוקחת $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'הוכחה התקבלה. פרימיום מופעל בתוך $window.';
  }

  @override
  String get premiumTableFeature => 'תכונה';

  @override
  String get premiumTableFree => 'חינם';

  @override
  String get premiumTablePremium => 'פרימיום';

  @override
  String get premiumTableEncrypted => 'הודעות עמית לעמית מוצפנות';

  @override
  String get premiumTableMessagesStay => 'ההודעות נשארות במכשירים שלך';

  @override
  String get premiumTableChatLocks => 'צ\'אטים נעולים באמצעות PIN משלך';

  @override
  String get premiumTableFingerprint =>
      'בטל את הנעילה באמצעות טביעת אצבע או פנים';

  @override
  String get premiumTablePrice => 'מחיר';

  @override
  String get premiumTableAccess => 'גישה';

  @override
  String get premiumTableIncluded => 'כלול';

  @override
  String get premiumTableOneChat => 'צ\'אט 1';

  @override
  String get premiumTableUnlimited => 'ללא הגבלה';

  @override
  String get premiumTableNotIncluded => 'לא כלול';

  @override
  String get premiumTableFreeValue => 'חינם';

  @override
  String get premiumTableWhileFree => 'בעוד האפליקציה חינמית';

  @override
  String get premiumTableLifetime => 'כל החיים';

  @override
  String premiumTableOnePayment(String amount) {
    return 'תשלום אחד של $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'תשלום אחד של $amount ופרמיה הוא שלך לכל החיים. אין מנוי ואין מה לחדש.';
  }

  @override
  String get settingsSaveFailed => 'לא ניתן לשמור את ההגדרה הזו. נסה שוב.';

  @override
  String get settingsLockFailed => 'לא ניתן היה לנעול את הצ\'אט הזה. נסה שוב.';

  @override
  String get settingsUnlockFailed =>
      'לא ניתן היה לבטל את נעילת הצ\'אט הזה. נסה שוב.';

  @override
  String pinSetTitle(String chat) {
    return 'הגדר PIN עבור $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'אשר את ה-PIN עבור $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'PIN זה נפתח $chat בלבד. לכל צ\'אט יש PIN משלו, שנבחר על ידך. אין קוד אחד לאפליקציה.';
  }

  @override
  String get pinMismatch => 'מספרי ה-PIN לא תאמו. הנעילה לא מופעלת.';

  @override
  String get biometricNotSetUp =>
      'לא הוגדרה טביעת אצבע או ביטול נעילת פנים במכשיר זה.';

  @override
  String get biometricVerifyFailed => 'לא ניתן היה לאמת שזה אתה במכשיר הזה.';

  @override
  String get lightningAddressCopied =>
      'כתובת ברק הועתקה. הדבק אותו בארנק כדי לשלם.';

  @override
  String get accountSuspended => 'החשבון הושעה';

  @override
  String get premiumLifetimeAccess => 'גישת פרימיום לכל החיים';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'שלם $amount מ-$method לכתובת Lightning למעלה.';
  }

  @override
  String get premiumActivationStep2 =>
      'צלם צילום מסך של אישור התשלום ושלח אותו כהוכחת התשלום שלך.';

  @override
  String get pinFourDigits => 'הזן בדיוק 4 ספרות.';

  @override
  String get scanOwnCode =>
      'זה הקוד שלך. סרוק את קוד ה-CRYPT של מישהו אחר כדי להתחיל איתו צ\'אט.';

  @override
  String get couldNotGenerateQrImage => 'לא ניתן ליצור תמונת QR';

  @override
  String get conversationUpdateFailed => 'עדכון השיחה נכשל. נסה שוב.';

  @override
  String get conversationCreationFailed => 'יצירת השיחה נכשלה. נסה שוב.';

  @override
  String get accountSuspendedByAdmin => 'חשבון זה הושעה על ידי מנהל מערכת.';

  @override
  String get conversationRequestFailedTitle => 'לא ניתן להתחבר';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'חסר שם משתמש בחשבון שלך. צא והיכנס שוב, ולאחר מכן נסה שוב.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'מפתח ההצפנה שלך חסר. צא והיכנס שוב, ולאחר מכן נסה שוב.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'הקוד הזה לא תואם לחיבור הזה. סרוק שוב את הקוד מדף הזהות שלהם.';

  @override
  String get conversationRequestFailedSignaling =>
      'לא ניתן היה להגיע לשרת כדי לקבל בקשה זו. בדוק את החיבור שלך ונסה שוב.';

  @override
  String get premiumYourLightningWallet => 'ארנק ה-Lightning שלך';

  @override
  String get premiumActivationWindow => '24-48 שעות (לא כולל סופי שבוע)';

  @override
  String get premiumLockLimitMessage =>
      'החשבון החינמי שלך כבר נועל צ\'אט אחד. פרימיום נועלת כל צ\'אט שיש לך, ומאפשרת לכל אחד מהם להיפתח עם טביעת האצבע או הפנים שלך במקום PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'שלם $amount עם הארנק שלך';
  }

  @override
  String get premiumTapToCopyAddress => 'הקש כדי להעתיק את כתובת ה-Lightning';

  @override
  String get fingerprintPremiumNote =>
      'ביטול נעילה בטביעת אצבע הוא תכונת פרימיום. כך או כך, הקוד שהגדרת שייך לצ\'אט האחד הזה בלבד.';

  @override
  String get thisChat => 'הצ\'אט הזה';

  @override
  String get directP2pEncrypted => 'P2P ישיר · מוצפן מקצה לקצה';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'P2P ישיר · נעצר בשלב $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'P2P ישיר · שלב $step של $total';
  }

  @override
  String get handshakeStepIdentity => 'זהות';

  @override
  String get handshakeStepPeer => 'עמית';

  @override
  String get handshakeStepOffer => 'הצעה';

  @override
  String get handshakeStepAnswer => 'ענה';

  @override
  String get handshakeStepIce => 'קרח';

  @override
  String get handshakeStepSecure => 'מאובטח';

  @override
  String get traceIdentityReady => 'זהות מוכנה';

  @override
  String get tracePeerReady => 'חיבור עמית מוכן';

  @override
  String get traceChannelOpen => 'ערוץ נתונים פתוח';

  @override
  String traceOfferSent(String username) {
    return 'ההצעה נשלחה ל-$username';
  }

  @override
  String get traceHandshakeFailed => 'לחיצת היד נכשלה, בונה מחדש';

  @override
  String get traceOfferReceived => 'הצעה שהתקבלה';

  @override
  String get traceAnswerSent => 'תשובה נשלחה';

  @override
  String get traceAnswerApplying => 'תשובה שהתקבלה ומוחלת';

  @override
  String get traceAnswerApplied => 'תשובה הושמה';

  @override
  String get traceCandidateReceived => 'המועמד קיבל';

  @override
  String get reportValidationTooShort => 'נא לתאר את הבעיה ב-10 תווים לפחות.';

  @override
  String get reportValidationTooLong => 'נא לשמור את התיאור מתחת ל-4000 תווים.';

  @override
  String get reportValidationInvalidUsername =>
      'שם המשתמש הזה מכיל תווים שאינם מותרים.';

  @override
  String get reportValidationTooManyScreenshots =>
      'ניתן לצרף לכל היותר 4 צילומי מסך.';

  @override
  String get reportValidationEmpty => 'אין מה לדווח.';

  @override
  String get proofValidationEmpty => 'אין מה להגיש.';

  @override
  String get proofValidationAmountMissing => 'הזן את הסכום ששילמת.';

  @override
  String get proofValidationAmountBelowMin => 'התשלום המינימלי הוא \$5 דולר.';

  @override
  String get proofValidationAmountTooLarge => 'הסכום הזה גדול מדי.';

  @override
  String get proofValidationAmountInvalid => 'סכום זה אינו מספר חוקי.';

  @override
  String get proofValidationMethodMissing => 'בחר כיצד שילמת.';

  @override
  String get proofValidationReferenceMissing =>
      'הזן את אסמכתא העסקה מהקבלה שלך.';

  @override
  String get proofValidationReferenceTooLong => 'ההתייחסות הזו ארוכה מדי.';

  @override
  String get proofValidationNoteTooLong =>
      'נא לשמור את ההערה מתחת ל-500 תווים.';

  @override
  String get chatLockBiometricFailed =>
      'הצ\'אט הזה נעול עם טביעת האצבע או ביטול נעילת הפנים שלך, והבדיקה הזו לא עברה. כבה את הנעילה בהגדרות אם אתה צריך להיכנס בלעדיו.';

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

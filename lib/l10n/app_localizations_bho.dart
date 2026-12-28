// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bhojpuri (`bho`).
class AppLocalizationsBho extends AppLocalizations {
  AppLocalizationsBho([String locale = 'bho']) : super(locale);

  @override
  String get appName => 'क्रिप्ट के बा';

  @override
  String get termsAndConditions => 'नियम आ शर्त के बारे में बतावल गइल बा';

  @override
  String get settingsTermsAndConditions =>
      'नियम आ शर्त के बारे में बतावल गइल बा';

  @override
  String get termsIntro =>
      'CRYPT एगो शुरुआती दौर के एप्लीकेशन हवे जेह में लोग के सीधे बातचीत खातिर जोड़ल जाला। एप्लिकेशन के उचित इस्तेमाल करे के आ अपना खाता के क्रेडेंशियल के सुरक्षित राखे के जिम्मेदारी रउरा पर बा.';

  @override
  String get termsConnectivity =>
      'CRYPT ऑनलाइन सेवा के इस्तेमाल डिवाइस सभ के कनेक्शन के खोज आ स्थापित करे में मदद करे खातिर करे ला। एप्लिकेशन के बिकास के साथ उपलब्धता आ कनेक्शन के व्यवहार में बदलाव हो सके ला। कृपया आपन संवाद के एकमात्र साधन के रूप में CRYPT पर भरोसा मत करीं।';

  @override
  String get termsAgreement =>
      'जारी रखला से रउआँ पुष्टि करत बानी कि रउआँ एह शर्तन के तहत CRYPT पढ़ले बानी आ एकर इस्तेमाल करे खातिर सहमत बानी।';

  @override
  String get agreeTerms => 'हम नियम आ शर्तन से सहमत बानी';

  @override
  String get agreeAndContinue => 'सहमत हो जाईं आ जारी राखीं';

  @override
  String get beforeYouStart => 'रउरा शुरू करे से पहिले';

  @override
  String get connected => 'जुड़ल बा';

  @override
  String get connectFirstThenChat => 'पहिले कनेक्ट हो जाईं, फेर गपशप करीं';

  @override
  String get betaIntro =>
      'CRYPT एगो शुरुआती बीटा संस्करण हवे, एह से भविष्य के संस्करण सभ में अनुभव में सुधार हो सके ला।';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT वॉकी-टॉकी निहन काम करेला: दुनो लोग के ऑनलाइन होखे के जरूरत बा अवुरी कनेक्शन स्थापित करे खाती एक संगे CRYPT खुलल होखे के जरूरत बा।';

  @override
  String get howToUseCrypt =>
      'CRYPT के इस्तेमाल कईसे कईल जाला:\n1. सामने वाला के CRYPT QR कोड स्कैन करीं।\n2. दुनो लोग के CRYPT खुला अवुरी ऑनलाइन के जरूरत बा।\n3. इंतजार करीं जबले CRYPT पी 2 पी कनेक्शन स्थापित ना करी।\n4. “कनेक्टिंग...” अवस्था के गायब होखे आ कनेक्शन स्थापित होखे के इंतजार करीं।\n5. एक बेर कनेक्ट होखला के बाद आप गपशप शुरू क सकतानी।';

  @override
  String get messageStorageExplanation =>
      'राउर संदेश सीधे जुड़ल डिवाइस के बीच जाए खातिर बनावल गइल बा। CRYPT राउर चैट संदेश हमनी के सर्वर पर स्टोर ना करेला। फिलहाल सर्वर कनेक्शन अवुरी सिग्नलिंग में मदद करेला अवुरी चैट के इतिहास सर्वर प संग्रहीत ना होखेला। अगर सामने वाला ऑफलाइन बा त वर्तमान पी 2 पी कनेक्शन स्थापित ना हो सकेला।';

  @override
  String get settingsAndSupportExplanation =>
      'आपन CRYPT अनुभव के अनुकूलित करे खातिर सेटिंग्स पर जाईं। जल्दिए अउरी कस्टमाइजेशन के विकल्प आवे वाला बा।\n\nCRYPT के समर्थन कइल चाहत बानी? सेटिंग्स में दान के विकल्प मिल सकेला।';

  @override
  String get saving => 'बचत हो रहल बा...';

  @override
  String get continueToCrypt => 'CRYPT पर जारी रहीं';

  @override
  String get showSplashScreen => 'स्पलैश स्क्रीन देखावे के बा';

  @override
  String get retry => 'दोबारा कोशिश करीं';

  @override
  String get connectionFailed => 'कनेक्शन फेल हो गइल';

  @override
  String get connectionFailedDetails =>
      'कनेक्शन फेल हो गइल. दुनो डिवाइस के ऑनलाइन होखे के चाही अवुरी कनेक्ट होखे खाती CRYPT खुलल होखे के चाही।';

  @override
  String get gallery => 'गैलरी में बा';

  @override
  String get alignQrCode => 'क्यूआर कोड के संरेखित करीं';

  @override
  String get scanFromGallery => 'गैलरी से स्कैन कइल जा सकेला';

  @override
  String get couldNotScanImage => 'छवि के स्कैन ना कर सकल.';

  @override
  String couldNotShareQrCode(String error) {
    return 'क्यूआर कोड साझा ना कइल जा सकल:$error';
  }

  @override
  String newContact(String username) {
    return 'नया संपर्क बा:$username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'राउर सार्वजनिक एन्क्रिप्शन कुंजी गायब बा।';

  @override
  String get contactEncryptionKeyMissing => 'संपर्क एन्क्रिप्शन कुंजी गायब बा।';

  @override
  String get localEncryptionKeyMissing => 'स्थानीय एन्क्रिप्शन कुंजी गायब बा।';

  @override
  String get noQrCodeFound => 'एह छवि में कवनो क्यूआर कोड ना मिलल.';

  @override
  String get shareQrCode => 'क्यूआर कोड शेयर करीं';

  @override
  String get welcome => 'स्वागत';

  @override
  String get login => 'लॉग इन करीं';

  @override
  String get signup => 'साइन अप करीं';

  @override
  String get settings => 'सेटिंग्स के बारे में बतावल गइल बा';

  @override
  String get chats => 'गपशप कइल जाला';

  @override
  String get typeMessage => 'एगो संदेश टाइप करीं...';

  @override
  String get send => 'भेजीं';

  @override
  String get p2p => 'पी 2 पी के बा';

  @override
  String get connecting => 'जोड़त बानी...';

  @override
  String get connectingP2p => 'पी 2 पी से जुड़ल बा...';

  @override
  String get p2pConnectionNotReady => 'पी 2 पी तइयार नइखे भइल.';

  @override
  String get searchLanguage => 'भाषा के खोज करीं...';

  @override
  String get language => 'भाखा';

  @override
  String get forceEscapeSignOutTitle => 'फोर्स साइन आउट हो गइल बा?';

  @override
  String get forceEscapeSignOutContent =>
      'चेतावनी: डिवाइस के सभ डेटा मिटा दिहल जाई।';

  @override
  String get cancel => 'मना कइ दीं';

  @override
  String get wipeDevice => 'पोंछे के डिवाइस के बा';

  @override
  String get accountDestructionAlertTitle => 'खाता हटावे के बा';

  @override
  String get accountDestructionWarning =>
      'चेतावनी: डिवाइस के डेटा आ रिमोट मैसेज मिटा दिहल जाई।';

  @override
  String get accountDestructionCriticalNotice =>
      'महत्वपूर्ण: गलत कोड सिस्टम के लॉक कर देला। अपना खाता के पासवर्ड भा आपातकालीन भागे के इस्तेमाल करीं.';

  @override
  String verificationSecurityKey(String code) {
    return 'सुरक्षा कुंजी: 1।$code';
  }

  @override
  String get copyDigitsHint => '5 अंक के कॉपी करीं';

  @override
  String get codeMismatchNotice =>
      'कोड के बेमेल बा। आपन मास्टर पासवर्ड डालीं भा 10 मिनट इंतजार करीं.';

  @override
  String get accountPasswordLabel => 'खाता के पासवर्ड के बा';

  @override
  String get deleteEverythingPermanently => 'सब कुछ हटा दीं';

  @override
  String get escapeAndPurgeDeviceData => 'भागल & डेटा मिटावे के बा';

  @override
  String get addContact => 'संपर्क जोड़ल जाव';

  @override
  String get addContactConfirmation => 'ई संपर्क जोड़ल जाव?';

  @override
  String get noMessagesYet => 'अबहीं ले कवनो संदेश नइखे आइल';

  @override
  String get addNewContact => 'नया संपर्क बा';

  @override
  String get usernameLabel => 'प्रयोगकर्ता के नाम बा';

  @override
  String get nicknameOptionalLabel => 'उपनाम (वैकल्पिक) के बा।';

  @override
  String get add => 'जोड़ल';

  @override
  String get usernameCannotBeEmpty => 'यूजरनेम के जरूरत बा';

  @override
  String contactAlreadyExists(String name) {
    return 'संपर्क \'$name\' पहिलहीं से मौजूद बा.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'प्रयोगकर्ता \' के बा।$name\' ना मिलल। साझा राज अनुपलब्ध बा।';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'जोड़ल गइल बा$name!';
  }

  @override
  String get contacts => 'संपर्क कइल जा सकेला';

  @override
  String get noContactsYet => 'अबहीं ले कवनो संपर्क नइखे भइल';

  @override
  String get securityLockoutActive => 'सुरक्षा लॉकआउट के बा';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'बहुते कोशिश कइल गइल. खातिर लॉक हो गइल बा$minutesमिनिट के बा।';
  }

  @override
  String get acknowledge => 'स्वीकार कईल';

  @override
  String get accessBlocked => 'पहुँच अवरुद्ध बा';

  @override
  String accessSuspended(int minutes) {
    return '5 गो फेल मैच भइल बा. खातिर निलंबित कर दिहल गइल$minutesमिनिट के बा।';
  }

  @override
  String get ok => 'ठीक बा';

  @override
  String unlockSecureNode(String username) {
    return 'अनलॉक करीं:$username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'कोशिश बाचल बा:$count';
  }

  @override
  String get secureKeyPasscode => 'सुरक्षा पासकोड के बा';

  @override
  String get warningHardwareLockout =>
      'चेतावनी: अगिला विफलता सुरक्षा के लॉक कर देला।';

  @override
  String get abort => 'गर्भपात कर दिहल जाव';

  @override
  String get authenticate => 'प्रमाणित कइल जाव';

  @override
  String get searchPipelinesHint => 'सुरक्षित कनेक्शन के खोज करीं...';

  @override
  String get zeroPipelinesDiscovered => 'कवनो कनेक्शन ना मिलल.';

  @override
  String get processingDecryption => 'डिक्रिप्ट कइल जा रहल बा...';

  @override
  String get decrypting => 'डिक्रिप्ट कइल जा रहल बा...';

  @override
  String get decryptionError => '[डिक्रिप्शन त्रुटि] बा।';

  @override
  String get cryptContainerSecure => 'क्रिप्ट कंटेनर सुरक्षित बा';

  @override
  String get connectAnAccount => 'खाता कनेक्ट करीं';

  @override
  String get username => 'प्रयोगकर्ता के नाम बा';

  @override
  String get password => 'पासवर्ड';

  @override
  String get enterMasterSecurityPassword => 'आपन मास्टर पासवर्ड दर्ज करीं';

  @override
  String get pleaseFillAllFields => 'सभ फील्ड भर लीं';

  @override
  String get wrongUsernameOrPassword => 'गलत यूजरनेम भा पासवर्ड बा';

  @override
  String loginError(String error) {
    return 'लॉगिन में त्रुटि भइल बा:$error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'कवनो हिसाब ना? साइन अप करीं';

  @override
  String get myIdentity => 'हमार पहचान बा';

  @override
  String get scanToAddMe => 'हमरा के जोड़े खातिर स्कैन करीं';

  @override
  String get shareProfileLink => 'प्रोफाइल शेयर करीं';

  @override
  String addMeOnCrypt(String link) {
    return 'हमरा के CRYPT पर जोड़ दीं!$link';
  }

  @override
  String get scanQr => 'स्कैन क्यूआर के बा';

  @override
  String get invalidCryptQrFormat => 'अमान्य CRYPT क्यूआर कोड बा।';

  @override
  String get userScanned => 'उपयोगकर्ता स्कैन हो गइल बा!';

  @override
  String addingUser(String username) {
    return 'जोड़त बानी$username...';
  }

  @override
  String get defaultUser => 'प्रयोगकर्ता के बा';

  @override
  String get createAccount => 'खाता बनावे के बा';

  @override
  String get keepPasswordSecureHint =>
      'एकरा के सुरक्षित राखीं। पासवर्ड ना बदलल जा सके.';

  @override
  String get pleaseFillInAllFields => 'सभ फील्ड भर लीं';

  @override
  String get usernameExceedsLimit => 'उपयोगकर्ता नाम अधिकतम: 20 अक्षर बा';

  @override
  String get invalidUsernameCharacters =>
      'अक्षर, संख्या, _ या - के ही प्रयोग करीं।';

  @override
  String get weakPasswordNotice =>
      '8+ अक्षर, 1 नंबर, 1 बड़का अक्षर के प्रयोग करीं।';

  @override
  String get unableToGenerateUniqueUsername =>
      'कवनो अनोखा यूजरनेम पैदा ना हो सकल.';

  @override
  String get accountCreated => 'खाता बन गइल बा';

  @override
  String yourUsernameIs(String username) {
    return 'राउर प्रयोगकर्ता नाम:$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'प्रयोगकर्ता के नाम \' .$chosen\' ले लिहल जाला।\n\nराउर प्रयोगकर्ता नाम:$assignedलॉगिन खातिर एकरा के रखे के बा।';
  }

  @override
  String get continueText => 'चालू रखीं';

  @override
  String failedToGenerateIdentity(String error) {
    return 'पहचान बनावल असफल हो गइल:$error';
  }

  @override
  String get welcomeToCrypt => 'CRYPT में राउर स्वागत बा';

  @override
  String get signupDescription =>
      'पी 2 पी की पैदा करे खातिर यूजरनेम आ पासवर्ड बनाईं।';

  @override
  String get chooseAUsername => 'कवनो यूजरनेम चुनीं';

  @override
  String get usernameHelperText =>
      'आपन असली नाम के इस्तेमाल मत करीं. अगर लिहल जाव त प्रत्यय जोड़ल जाला.';

  @override
  String get masterAuthenticationRequired =>
      'मास्टर प्रमाणीकरण के बारे में बतावल गइल बा';

  @override
  String get verify => 'सत्यापित करीं';

  @override
  String get darkThemeMode => 'डार्क थीम के बा';

  @override
  String get secureConversations => 'सुरक्षित बातचीत के बा';

  @override
  String get noActiveConversations =>
      'कवनो सक्रिय चैट ना होखे. ताला सक्षम करे खातिर एगो शुरू करीं।';

  @override
  String get logout => 'लॉगआउट हो गइल बा';

  @override
  String get wipeDeviceAndEscape => 'पोंछे के डिवाइस के बा';

  @override
  String get falsePassword => 'गलत पासवर्ड बा';

  @override
  String accessSuspendedTimer(String time) {
    return 'पहुँच निलंबित कर दिहल गइल. में फेरु से कोशिश करीं$time.';
  }

  @override
  String get selectSecureLockMethod => 'लॉक विधि के चयन करीं';

  @override
  String get selectSecureLockDescription =>
      'फिंगरप्रिंट से लॉक करीं कि 4 अंक के पिन से?';

  @override
  String get fourDigitPin => '4 अंक के पिन के बा';

  @override
  String get fingerprintUnlock => 'अंगुरी के निशान 🔓 के बा';

  @override
  String get supportSoloDeveloper => 'समर्थन डेवलपर के बा';

  @override
  String get supportIntro =>
      'अरे! 👋 हम एगो सोलो डेवलपर हईं जे CRYPT पर मेहनत करत बानी. हमरा लगे बजट भा कॉरपोरेट फंडिंग नइखे. हम पूरा तरह से रउरा ईमानदारी आ सहानुभूति पर भरोसा करत बानी कि ऐप में सुधार करत रहीं आ हमेशा खातिर कवनो विज्ञापन ना होखे के गारंटी दीं.';

  @override
  String get chooseSupportAmount =>
      'आपन कीमत चुनीं (समर्थन खातिर स्लाइड करीं):';

  @override
  String get poorGang => 'हम बेचारा गिरोह 🥀✌️';

  @override
  String get launchOfferMinimum => 'लॉन्च ऑफर न्यूनतम 🚀 बा';

  @override
  String get buyMeCoffee => 'हमरा खातिर एगो कॉफी खरीद लीं ☕';

  @override
  String get superSupporter => 'सुपर सपोर्टर 🔥 के बा';

  @override
  String get feature => 'चेहरा-मोहरा';

  @override
  String get freeTier => 'मुफ्त टीयर के बा';

  @override
  String get premium => 'प्रीमियम';

  @override
  String get chatLocks => 'चैट लॉक हो जाला';

  @override
  String get maxOneRoom => 'मैक्स 1 कमरा के बा';

  @override
  String get unlimited => 'असीमित बा';

  @override
  String get biometrics => 'बायोमेट्रिक के बारे में बतावल गइल बा';

  @override
  String get disabled => '🚫 विकलांग बानी';

  @override
  String supportWithSats(String amount) {
    return 'के साथ समर्थन बा$amountसैट्स (फीनिक्स) के बा।';
  }

  @override
  String get boltOffer => '⚡ BOLT12 भुगतान प्रस्ताव • कॉपी करे खातिर टैप करीं';

  @override
  String get boltOfferCopied => 'BOLT12 भुगतान प्रस्ताव के नकल कइल गइल';

  @override
  String get tapToCopyBoltOffer =>
      'BOLT12 भुगतान प्रस्ताव के कॉपी करे खातिर टैप करीं';

  @override
  String get simpleInstructionsToUnlock => '📬 अनलॉक करे खातिर सरल निर्देश:';

  @override
  String unlockInstructions(String username) {
    return '1. एंड्रॉयड प फीनिक्स वॉलेट के इस्तेमाल से भुगतान करीं (अनलॉक करे खातिर न्यूनतम 7,500 — अधिका के हमेशा सराहना कईल जाला)।\n2. अपना सफल लेनदेन पुष्टि स्क्रीन के स्क्रीनशॉट लीं।\n3. ओह स्क्रीनशॉट के jounaidnadirmed@gmail.com पर ईमेल करीं आ आपन अनोखा खाता यूजरनेम बताईं: \'$username\' त हमरा मालूम बा कि के पईसा देले बा।\n4. एह डिवाइस पर आपन अनुरोध सेव करे खातिर नीचे दिहल बॉक्स में कवनो भी चीज टाइप करीं:';
  }

  @override
  String get supportRequestHint =>
      'इहाँ आपन नाम भा लेनदेन के जानकारी टाइप करीं...';

  @override
  String get maybeLater => 'शायद बाद में हो सकेला';

  @override
  String get submitProof => 'सबूत जमा करीं';

  @override
  String get couldNotOpenWallet =>
      'बटुआ ना खुल पावल। नीचे दिहल कोड के कॉपी करीं।';

  @override
  String get proofSubmittedSnackbar =>
      'सबूत जमा कर दिहल गइल. मैनुअल समीक्षा: 24-48 घंटा (सप्ताह के अंत के छोड़ के)।';

  @override
  String get loadingChats => 'चैट लोड हो रहल बा...';

  @override
  String get noChatsYetTitle => 'अबहीं ले कवनो गपशप नइखे भइल';

  @override
  String get noChatsYetHint =>
      'चैट तब शुरू होला जब रउरा सामने वाला के CRYPT QR कोड स्कैन करीं. आपन पहचान पन्ना खोल के आपन पहचान पन्ना खोलीं जेहसे कि ऊ लोग ओकरा के स्कैन कर सके.';

  @override
  String get scanQrToStartChat => 'कवनो क्यूआर कोड के स्कैन करीं';

  @override
  String get noChatsMatchSearch => 'कवनो चैट राउर खोज से मेल ना खात बा';

  @override
  String get noChatsMatchSearchHint =>
      'कवनो अलग नाम के कोशिश करीं, भा हर चैट देखे खातिर खोज साफ करीं.';

  @override
  String get requestSentTitle => 'निहोरा भेजल गइल बा';

  @override
  String requestSentBody(String username) {
    return 'राउर निहोरा पर चल गइल$username. रउरा सभे से निहोरा बा कि जबले ऊ लोग एकरा के स्वीकार ना करी तबले इंतजार करीं.';
  }

  @override
  String get requestSentKeepOpen =>
      'जइसहीं ऊ लोग स्वीकार करेला, गपशप खुल जाला. एह डिवाइस पर CRYPT खुला राखीं जेहसे कि रउरा एकरा के ना छोड़ीं.';

  @override
  String get requestSentGotIt => 'समझ गईनीं';

  @override
  String get scanCouldNotReadCode =>
      'ऊ कोड पढ़ल ना जा सकल. कवनो CRYPT QR कोड के स्कैन करीं।';

  @override
  String get scanMissingTheirIdentity =>
      'ओह कोड में ओह आदमी के पहचान गायब बा. ओह लोग के पहचान पन्ना से कोड स्कैन करीं.';

  @override
  String get scanOwnIdentityMissing =>
      'राउर आपन एन्क्रिप्शन कुंजी गायब बा। साइन आउट करीं आ वापस इन करीं, फेर फेर से स्कैन करीं.';

  @override
  String get noLightningWalletFound =>
      'कवनो बिजली के बटुआ ना मिलल. एगो इंस्टॉल करीं, भा पता के कॉपी क के बटुआ में पेस्ट करीं.';

  @override
  String get settingsSectionAppearance => 'भेख';

  @override
  String get settingsSectionPrivacy => 'गोपनीयता आ सुरक्षा के बात कइल जाव';

  @override
  String get settingsSectionPremium => 'प्रीमियम';

  @override
  String get settingsSectionHelp => 'मदद आ कानूनी बा';

  @override
  String get settingsSectionAdministration => 'प्रशासन के बा';

  @override
  String get settingsSectionAccount => 'खाता';

  @override
  String get settingsProtectTitle => 'मास्टर पासवर्ड से सेटिंग के रक्षा करीं';

  @override
  String get settingsProtectSubtitle =>
      'सेटिंग्स तक पहुंचे खातिर पासवर्ड के जरूरत बा';

  @override
  String get chatLockSetPinSubtitle =>
      'एह चैट खातिर आपन खुद के पिन सेट करे खातिर टैप करीं';

  @override
  String get premiumTileTitle => 'लाइफटाइम प्रीमियम मिल जाला';

  @override
  String get premiumActiveSubtitle => 'रउरा खाता खातिर प्रीमियम चालू बा';

  @override
  String get premiumPendingSubtitle =>
      'इंतजार बा कि कवनो एडमिन राउर स्क्रीनशॉट के समीक्षा करी';

  @override
  String get premiumHowItWorks => 'प्रीमियम कइसे काम करेला';

  @override
  String get reportProblemTitle => 'कवनो समस्या के रिपोर्ट करीं';

  @override
  String get reportProblemSubtitle =>
      'बग, दुरुपयोग भा स्पैम के इस्तेमाल कइल जाला';

  @override
  String get adminAccessTitle => 'एडमिन के पहुँच बा';

  @override
  String get adminAccessSubtitle => 'पैनल खोले खातिर आपन एडमिन कोड डालीं';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method— आपन कोड, ई चैट ही बा';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amountएक बेर अपना लाइटनिंग वॉलेट के संगे, ओकरा बाद स्क्रीनशॉट भेजीं';
  }

  @override
  String premiumPendingBody(String window) {
    return 'राउर स्क्रीनशॉट में बा, एगो एडमिन एकरा के जांच करेला अवुरी भीतर आपके खाता खाती प्रीमियम चालू हो जाला$window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. भुगतान करे के बा$amountसाथे$method, अऊर$wallet.\n2. भुगतान के पुष्टि के स्क्रीनशॉट करीं।\n3. भुगतान के सबूत जमा करीं से भेजीं.\n4. प्रीमियम चालू हो जाला आ आजीवन चालू रहेला।\n\nCRYPT के निर्माण एगो सोलो डेवलपर कइले बा, आ ई पूरा ऑफर बा: एक भुगतान, कवनो सदस्यता ना।';
  }

  @override
  String get reportIntro =>
      'बताईं का भइल बा. अगर रउरा कवनो दोसरा आदमी के रिपोर्ट करत बानी त ओकर यूजरनेम जोड़ीं जेहसे कि हमनी का सही खाता पर काम कर सकीलें.';

  @override
  String get reportSent => 'रिपोर्ट भेजल गइल बा. धन्यबाद।';

  @override
  String get reportSendFailed => 'रिपोर्ट ना भेजल जा सकल।';

  @override
  String get reportTypeLabel => 'रिपोर्ट के प्रकार के बा';

  @override
  String get reportCategoryBug => 'कीड़ा';

  @override
  String get reportCategoryAbuse => 'गरियावल';

  @override
  String get reportCategorySpam => 'स्पैम';

  @override
  String get reportCategoryOther => 'दोसर';

  @override
  String get reportUsernameLabel => 'इनहन के यूजरनेम (वैकल्पिक)';

  @override
  String get reportUsernameHint =>
      'जइसे कि जइसे कि. केहू के रिपोर्ट कइल चाहत बानी';

  @override
  String get reportDetailsLabel => 'का भयिल?';

  @override
  String get reportScreenshotsLabel => 'स्क्रीनशॉट के बा';

  @override
  String get reportAddScreenshot => 'स्क्रीनशॉट जोड़ल जाव';

  @override
  String get reportSendButton => 'रिपोर्ट भेजल जाव';

  @override
  String get reportPrivacyNote =>
      'रिपोर्ट के समीक्षा एगो प्रशासक द्वारा कइल जाला। स्क्रीनशॉट निजी तौर पर संग्रहीत कइल जाला आ ई खाली संचालक लोग के लउके ला।';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amountएक बार,$lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'ना सदस्यता आ ना कुछ नवीकरण करे के. के साथे भुगतान करीं$method, पुष्टि के स्क्रीनशॉट भेजीं, आ भीतर प्रीमियम चालू हो जाला$window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT के निर्माण एगो सोलो डेवलपर कइले बा। प्रीमियम ऊ ह जवन एकरा के विज्ञापन मुक्त आ सक्रिय रूप से रखरखाव करेला.';

  @override
  String get premiumStepPay => 'अपना बटुआ से भुगतान करीं';

  @override
  String get premiumLightningAddressLabel => 'बिजली के पता बा';

  @override
  String get premiumOpenWallet => 'बटुआ खोलल जाला';

  @override
  String get premiumCopyAddress => 'पता के कॉपी करीं';

  @override
  String get premiumWorksWith =>
      'फीनिक्स अवुरी कवनो अवुरी लाइटनिंग बटुआ के संगे काम करेला।';

  @override
  String get premiumStepScreenshot => 'आपन स्क्रीनशॉट भेज दीं';

  @override
  String get premiumScreenshotHint =>
      'अपना लाइटनिंग वॉलेट में भुगतान पुष्टि के स्क्रीनशॉट लेके नीचे संलग्न करीं।';

  @override
  String get premiumAttachScreenshot => 'स्क्रीनशॉट संलग्न करीं';

  @override
  String get premiumReplaceScreenshot => 'स्क्रीनशॉट के बदल दिहल जाव';

  @override
  String get premiumStepAmount => 'राशि के पुष्टि करीं';

  @override
  String get premiumAmountLabel => 'रउआ दिहल रकम (USD)';

  @override
  String get premiumNoteLabel => 'नोट (वैकल्पिक) के बा।';

  @override
  String get premiumSendProof => 'हमार सबूत भेज दीं';

  @override
  String get premiumAddressCopied => 'बिजली के पता कॉपी हो गईल।';

  @override
  String get premiumAttachConfirmation =>
      'अपना भुगतान पुष्टि के स्क्रीनशॉट संलग्न करीं।';

  @override
  String get premiumSendProofFailed => 'भुगतान के सबूत ना भेज पवलस।';

  @override
  String premiumAmountHelper(String amount) {
    return 'न्यूनतम बा$amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'सक्रियण के समय लागेला$window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'सबूत मिलल बा। भीतर प्रीमियम चालू हो जाला$window.';
  }

  @override
  String get premiumTableFeature => 'चेहरा-मोहरा';

  @override
  String get premiumTableFree => 'बेपइसा के';

  @override
  String get premiumTablePremium => 'प्रीमियम';

  @override
  String get premiumTableEncrypted =>
      'एन्क्रिप्टेड पीयर-टू-पीयर संदेश भेजल जाला';

  @override
  String get premiumTableMessagesStay => 'संदेश रउरा डिवाइस पर रहेला';

  @override
  String get premiumTableChatLocks => 'चैट रउरा आपन पिन से लॉक हो गइल';

  @override
  String get premiumTableFingerprint => 'फिंगरप्रिंट भा चेहरा से अनलॉक करीं';

  @override
  String get premiumTablePrice => 'दाम';

  @override
  String get premiumTableAccess => 'पहुँचल';

  @override
  String get premiumTableIncluded => 'शामिल बा';

  @override
  String get premiumTableOneChat => '1 गपशप भइल';

  @override
  String get premiumTableUnlimited => 'असीमित बा';

  @override
  String get premiumTableNotIncluded => 'शामिल नइखे भइल';

  @override
  String get premiumTableFreeValue => 'बेपइसा के';

  @override
  String get premiumTableWhileFree => 'जबकि ऐप मुफ्त बा';

  @override
  String get premiumTableLifetime => 'जिनगी भर के बा';

  @override
  String premiumTableOnePayment(String amount) {
    return 'के एक भुगतान के...$amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'के एक भुगतान के...$amountआ प्रीमियम आजीवन राउर बा. ना त सदस्यता बा आ ना कवनो नवीकरण करे के.';
  }

  @override
  String get settingsSaveFailed =>
      'ऊ सेटिंग सेव ना हो सकल. एक बेर फेरु से कोशिश करीं।';

  @override
  String get settingsLockFailed =>
      'एह चैट के लॉक ना हो सकल. एक बेर फेरु से कोशिश करीं।';

  @override
  String get settingsUnlockFailed =>
      'एह चैट के अनलॉक ना हो सकल. एक बेर फेरु से कोशिश करीं।';

  @override
  String pinSetTitle(String chat) {
    return 'खातिर एगो पिन सेट करीं$chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'के पिन के पुष्टि करीं$chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'ई पिन खुल जाला$chatखाली। हर चैट के आपन पिन होला, जवन रउरा चुनले बानी. ए ऐप खातिर कवनो एक कोड नईखे।';
  }

  @override
  String get pinMismatch => 'पिन के मिलान ना भइल. लॉक सक्षम नइखे भइल.';

  @override
  String get biometricNotSetUp =>
      'एह डिवाइस पर कवनो फिंगरप्रिंट भा फेस अनलॉक सेट नइखे कइल गइल.';

  @override
  String get biometricVerifyFailed =>
      'सत्यापन ना हो सकल कि ई रउरा एह डिवाइस पर बानी.';

  @override
  String get lightningAddressCopied =>
      'बिजली के पता कॉपी हो गईल। भुगतान करे खातिर एकरा के बटुआ में चिपका दीं।';

  @override
  String get accountSuspended => 'खाता निलंबित कर दिहल गइल';

  @override
  String get premiumLifetimeAccess => 'आजीवन प्रीमियम के पहुँच बा';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'भुगतान$amountसे$methodऊपर बिजली के पता पर दिहल गइल बा.';
  }

  @override
  String get premiumActivationStep2 =>
      'भुगतान के पुष्टि के स्क्रीनशॉट लेके ओकरा के आपन भुगतान के सबूत के रूप में भेज दीं।';

  @override
  String get pinFourDigits => 'ठीक 4 अंक दर्ज करीं।';

  @override
  String get scanOwnCode =>
      'ऊ त राउर आपन कोड ह. केहू दोसरा के CRYPT कोड स्कैन क के ओकरा से चैट शुरू करीं.';

  @override
  String get couldNotGenerateQrImage => 'क्यूआर इमेज जनरेट ना हो सकल';

  @override
  String get conversationUpdateFailed =>
      'बातचीत अपडेट फेल हो गइल. एक बेर फेरु से कोशिश करीं।';

  @override
  String get conversationCreationFailed =>
      'बातचीत के सृजन असफल हो गइल. एक बेर फेरु से कोशिश करीं।';

  @override
  String get accountSuspendedByAdmin =>
      'एह खाता के एगो प्रशासक निलंबित कर दिहले बा.';

  @override
  String get conversationRequestFailedTitle => 'कनेक्ट ना हो पावल';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'राउर खाता में एगो यूजरनेम गायब बा. साइन आउट करीं आ वापस अंदर आ जाईं, फेर फेर से कोशिश करीं.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'राउर आपन एन्क्रिप्शन कुंजी गायब बा। साइन आउट करीं आ वापस अंदर आ जाईं, फेर फेर से कोशिश करीं.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'ऊ कोड एह कनेक्शन से मेल ना खात बा. ओह लोग के पहचान पन्ना से कोड के फेर से स्कैन करीं.';

  @override
  String get conversationRequestFailedSignaling =>
      'एह निहोरा के स्वीकार करे खातिर सर्वर तक ना पहुँच पावल। आपन कनेक्शन जाँच करीं आ फेर से कोशिश करीं.';

  @override
  String get premiumYourLightningWallet => 'राउर बिजली के बटुआ';

  @override
  String get premiumActivationWindow => '24-48 घंटा (वीकेंड के छोड़ के)';

  @override
  String get premiumLockLimitMessage =>
      'राउर मुफ्त खाता में पहिलहीं से एगो चैट लॉक हो गइल बा. प्रीमियम आपके हर चैट के लॉक क देवेला, अवुरी हर चैट के पिन के जगह आपके फिंगरप्रिंट चाहे चेहरा से खुले देवेला।';

  @override
  String premiumPayWithWallet(String amount) {
    return 'भुगतान$amountअपना बटुआ के साथे';
  }

  @override
  String get premiumTapToCopyAddress =>
      'बिजली के पता के कॉपी करे खातिर टैप करीं';

  @override
  String get fingerprintPremiumNote =>
      'फिंगरप्रिंट अनलॉक एगो प्रीमियम फीचर बा। दुनो में से कवनो तरीका से, रउआ जवन कोड सेट कईले बानी, उ सिर्फ ए एक चैट के ह।';

  @override
  String get thisChat => 'एह गपशप के बा';

  @override
  String get directP2pEncrypted =>
      'डायरेक्ट पी 2 पी · अंत से अंत तक एन्क्रिप्टेड बा';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'डायरेक्ट पी 2 पी · कदम पर बंद हो गइल$step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'डायरेक्ट पी 2 पी · कदम के बा$stepका$total';
  }

  @override
  String get handshakeStepIdentity => 'पहिचान';

  @override
  String get handshakeStepPeer => 'समकक्ष मनई';

  @override
  String get handshakeStepOffer => 'ऑफर';

  @override
  String get handshakeStepAnswer => 'जबाब';

  @override
  String get handshakeStepIce => 'बरफ';

  @override
  String get handshakeStepSecure => 'सुरक्षित';

  @override
  String get traceIdentityReady => 'पहचान तइयार हो गइल बा';

  @override
  String get tracePeerReady => 'पीयर कनेक्शन तइयार हो गइल बा';

  @override
  String get traceChannelOpen => 'डाटा चैनल खुल गइल बा';

  @override
  String traceOfferSent(String username) {
    return 'के ऑफर भेजल गइल बा$username';
  }

  @override
  String get traceHandshakeFailed => 'हाथ मिलावल असफल हो गइल, फेर से बनावल गइल';

  @override
  String get traceOfferReceived => 'ऑफर मिलल बा';

  @override
  String get traceAnswerSent => 'जवाब भेजल गइल बा';

  @override
  String get traceAnswerApplying => 'जवाब मिलल बा आ लागू हो रहल बा';

  @override
  String get traceAnswerApplied => 'जवाब लागू हो गइल';

  @override
  String get traceCandidateReceived => 'उम्मीदवार के मिलल बा';

  @override
  String get reportValidationTooShort =>
      'कृपया समस्या के कम से कम 10 अक्षर में बताईं।';

  @override
  String get reportValidationTooLong =>
      'कृपया विवरण 4000 अक्षर के नीचे रखे के चाहीं।';

  @override
  String get reportValidationInvalidUsername =>
      'ओह यूजरनेम में अइसन वर्ण होलें जिनहन के इजाजत नइखे।';

  @override
  String get reportValidationTooManyScreenshots =>
      'रउरा अधिका से अधिका 4 गो स्क्रीनशॉट संलग्न कर सकीलें.';

  @override
  String get reportValidationEmpty => 'रिपोर्ट करे खातिर कुछुओ ना।';

  @override
  String get proofValidationEmpty => 'कुछुओ जमा करे के ना।';

  @override
  String get proofValidationAmountMissing =>
      'रउरा जवन रकम देले बानी ओकरा के दर्ज करीं.';

  @override
  String get proofValidationAmountBelowMin => 'न्यूनतम भुगतान \$5 USD बा।';

  @override
  String get proofValidationAmountTooLarge => 'ऊ रकम बहुते बड़हन बा.';

  @override
  String get proofValidationAmountInvalid => 'ऊ रकम कवनो वैध संख्या ना ह.';

  @override
  String get proofValidationMethodMissing =>
      'चुनीं कि रउरा कइसे पइसा देले बानी.';

  @override
  String get proofValidationReferenceMissing =>
      'अपना रसीद से लेनदेन के संदर्भ दर्ज करीं।';

  @override
  String get proofValidationReferenceTooLong => 'ऊ संदर्भ बहुते लमहर बा.';

  @override
  String get proofValidationNoteTooLong =>
      'कृपया नोट के 500 अक्षर से कम राखीं।';

  @override
  String get chatLockBiometricFailed =>
      'ई चैट रउरा फिंगरप्रिंट भा फेस अनलॉक से लॉक हो जाला, आ ऊ चेक पास ना भइल. अगर एकरा बिना अंदर जाए के जरूरत बा त सेटिंग में लॉक बंद क दीं।';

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

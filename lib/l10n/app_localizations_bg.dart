// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get appName => 'КРИПТА';

  @override
  String get termsAndConditions => 'Правила и условия';

  @override
  String get settingsTermsAndConditions => 'Правила и условия';

  @override
  String get termsIntro =>
      'CRYPT е приложение на ранен етап за свързване на хора директно за разговори. Вие носите отговорност за правилното използване на приложението и за защитата на идентификационните данни на вашия акаунт.';

  @override
  String get termsConnectivity =>
      'CRYPT използва онлайн услуги, за да помогне на устройствата да открият и установят връзки. Наличността и поведението на връзката може да се променят с развитието на приложението. Моля, не разчитайте на CRYPT като единствено средство за комуникация.';

  @override
  String get termsAgreement =>
      'Продължавайки, вие потвърждавате, че сте прочели и сте съгласни да използвате CRYPT съгласно тези условия.';

  @override
  String get agreeTerms => 'Съгласен съм с Общите условия';

  @override
  String get agreeAndContinue => 'Съгласете се и продължете';

  @override
  String get beforeYouStart => 'Преди да започнете';

  @override
  String get connected => 'Свързан';

  @override
  String get connectFirstThenChat => 'Първо се свържете, след това чатете';

  @override
  String get betaIntro =>
      'CRYPT е ранна бета версия, така че изживяването може да се подобри в бъдещи версии.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT работи като уоки-токи: и двамата трябва да са онлайн и да имат отворен CRYPT едновременно, за да установят връзката.';

  @override
  String get howToUseCrypt =>
      'Как да използвате CRYPT:\n1. Сканирайте CRYPT QR кода на другия човек.\n2. И двамата се нуждаят от CRYPT отворен и онлайн.\n3. Изчакайте, докато CRYPT установи P2P връзка.\n4. Изчакайте състоянието „Свързване...“ да изчезне и връзката да бъде установена.\n5. След като се свържете, можете да започнете чат.';

  @override
  String get messageStorageExplanation =>
      'Вашите съобщения са проектирани да пътуват директно между свързани устройства. CRYPT не съхранява вашите чат съобщения на нашите сървъри. Сървърът в момента помага при връзката и сигнализирането, а историята на чатовете не се съхранява на сървъра. Ако другият човек е офлайн, текущата P2P връзка не може да бъде установена.';

  @override
  String get settingsAndSupportExplanation =>
      'Посетете Настройки, за да персонализирате вашето CRYPT изживяване. Очаквайте скоро още опции за персонализиране.\n\nИскате ли да подкрепите CRYPT? Можете да намерите опцията за дарение в Настройки.';

  @override
  String get saving => 'Запазва се...';

  @override
  String get continueToCrypt => 'Продължете към CRYPT';

  @override
  String get showSplashScreen => 'Показване на началния екран';

  @override
  String get retry => 'Опитайте отново';

  @override
  String get connectionFailed => 'Връзката е неуспешна';

  @override
  String get connectionFailedDetails =>
      'Връзката е неуспешна. И двете устройства трябва да са онлайн с отворен CRYPT, за да се свържат.';

  @override
  String get gallery => 'Галерия';

  @override
  String get alignQrCode => 'ПОДРАВНЯВАЙТЕ QR КОД';

  @override
  String get scanFromGallery => 'СКАНИРАНЕ ОТ ГАЛЕРИЯ';

  @override
  String get couldNotScanImage => 'Изображението не може да се сканира.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Не може да се сподели QR код: $error';
  }

  @override
  String newContact(String username) {
    return 'Нов контакт: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Вашият публичен ключ за криптиране липсва.';

  @override
  String get contactEncryptionKeyMissing =>
      'Липсва ключ за шифроване на контакт.';

  @override
  String get localEncryptionKeyMissing => 'Липсва локален ключ за криптиране.';

  @override
  String get noQrCodeFound => 'В това изображение не е намерен QR код.';

  @override
  String get shareQrCode => 'Споделяне на QR код';

  @override
  String get welcome => 'Добре дошли';

  @override
  String get login => 'влезте';

  @override
  String get signup => 'Регистрирайте се';

  @override
  String get settings => 'Настройки';

  @override
  String get chats => 'Чатове';

  @override
  String get typeMessage => 'Въведете съобщение...';

  @override
  String get send => 'Изпратете';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Свързване...';

  @override
  String get connectingP2p => 'Свързване към P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P не е готов.';

  @override
  String get searchLanguage => 'Език за търсене...';

  @override
  String get language => 'език';

  @override
  String get forceEscapeSignOutTitle => 'ПРИНУДИТЕЛНО ИЗЛЕЗВАНЕ?';

  @override
  String get forceEscapeSignOutContent =>
      'ПРЕДУПРЕЖДЕНИЕ: Всички данни на устройството ще бъдат изтрити.';

  @override
  String get cancel => 'Отказ';

  @override
  String get wipeDevice => 'ИЗБРИВАНЕ НА УСТРОЙСТВО';

  @override
  String get accountDestructionAlertTitle => 'ИЗТРИВАНЕ НА АКАУНТ';

  @override
  String get accountDestructionWarning =>
      'ПРЕДУПРЕЖДЕНИЕ: Данните на устройството и отдалечените съобщения ще бъдат изтрити.';

  @override
  String get accountDestructionCriticalNotice =>
      'КРИТИЧНО: Грешни кодове заключват системата. Използвайте паролата на акаунта си или аварийно бягство.';

  @override
  String verificationSecurityKey(String code) {
    return 'Ключ за сигурност: $code';
  }

  @override
  String get copyDigitsHint => 'Копирайте 5-те цифри';

  @override
  String get codeMismatchNotice =>
      'Несъответствие на кода. Въведете вашата главна парола или изчакайте 10 минути.';

  @override
  String get accountPasswordLabel => 'Парола за акаунт';

  @override
  String get deleteEverythingPermanently => 'ИЗТРИЕТЕ ВСИЧКО';

  @override
  String get escapeAndPurgeDeviceData => 'Бягство и изтриване на данни';

  @override
  String get addContact => 'Добавяне на контакт';

  @override
  String get addContactConfirmation => 'Добавяне на този контакт?';

  @override
  String get noMessagesYet => 'Все още няма съобщения';

  @override
  String get addNewContact => 'Нов контакт';

  @override
  String get usernameLabel => 'Потребителско име';

  @override
  String get nicknameOptionalLabel => 'Псевдоним (по избор)';

  @override
  String get add => 'Добавете';

  @override
  String get usernameCannotBeEmpty => 'Изисква се потребителско име';

  @override
  String contactAlreadyExists(String name) {
    return 'Контактът „$name“ вече съществува.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Потребителят „$name“ не е намерен. Споделената тайна е недостъпна.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Добавен $name!';
  }

  @override
  String get contacts => 'Контакти';

  @override
  String get noContactsYet => 'Все още няма контакти';

  @override
  String get securityLockoutActive => 'Защитно заключване';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Твърде много опити. Заключено за $minutes мин.';
  }

  @override
  String get acknowledge => 'Признайте';

  @override
  String get accessBlocked => 'Достъпът е блокиран';

  @override
  String accessSuspended(int minutes) {
    return '5 неуспешни мача. Спряно за $minutes мин.';
  }

  @override
  String get ok => 'добре';

  @override
  String unlockSecureNode(String username) {
    return 'Отключване: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Останали опити: $count';
  }

  @override
  String get secureKeyPasscode => 'Парола за сигурност';

  @override
  String get warningHardwareLockout =>
      'ПРЕДУПРЕЖДЕНИЕ: Следваща грешка заключва сигурността.';

  @override
  String get abort => 'Прекъсване';

  @override
  String get authenticate => 'Удостоверяване';

  @override
  String get searchPipelinesHint => 'Търсете защитени връзки...';

  @override
  String get zeroPipelinesDiscovered => 'Няма намерени връзки.';

  @override
  String get processingDecryption => 'Дешифрира се...';

  @override
  String get decrypting => 'Дешифрира се...';

  @override
  String get decryptionError => '[Грешка при дешифриране]';

  @override
  String get cryptContainerSecure => 'СИГУРЕН КОНТЕЙНЕР ЗА КРИПТА';

  @override
  String get connectAnAccount => 'Свързване на акаунт';

  @override
  String get username => 'Потребителско име';

  @override
  String get password => 'Парола';

  @override
  String get enterMasterSecurityPassword => 'Въведете вашата главна парола';

  @override
  String get pleaseFillAllFields => 'Попълнете всички полета';

  @override
  String get wrongUsernameOrPassword => 'Грешно потребителско име или парола';

  @override
  String loginError(String error) {
    return 'Грешка при влизане: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Нямате акаунт? Запишете се';

  @override
  String get myIdentity => 'Моята самоличност';

  @override
  String get scanToAddMe => 'Сканирайте, за да ме добавите';

  @override
  String get shareProfileLink => 'Споделяне на профил';

  @override
  String addMeOnCrypt(String link) {
    return 'Добавете ме в CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Сканирайте QR';

  @override
  String get invalidCryptQrFormat => 'Невалиден QR код на CRYPT.';

  @override
  String get userScanned => 'Сканирано от потребителя!';

  @override
  String addingUser(String username) {
    return 'Добавяне на $username...';
  }

  @override
  String get defaultUser => 'Потребител';

  @override
  String get createAccount => 'Създаване на акаунт';

  @override
  String get keepPasswordSecureHint =>
      'Пазете го безопасно. Паролата не може да се променя.';

  @override
  String get pleaseFillInAllFields => 'Попълнете всички полета';

  @override
  String get usernameExceedsLimit => 'Максимално потребителско име: 20 знака';

  @override
  String get invalidUsernameCharacters =>
      'Използвайте само букви, цифри, _ или -.';

  @override
  String get weakPasswordNotice =>
      'Използвайте 8+ знака, 1 число, 1 главна буква.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Не може да се генерира уникално потребителско име.';

  @override
  String get accountCreated => 'Акаунтът е създаден';

  @override
  String yourUsernameIs(String username) {
    return 'Вашето потребителско име:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Потребителското име \'$chosen\' е заето.\n\nВашето потребителско име:\n\n$assigned\n\nЗапазете го за влизане.';
  }

  @override
  String get continueText => 'Продължи';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Неуспешно създаване на самоличност: $error';
  }

  @override
  String get welcomeToCrypt => 'Добре дошли в CRYPT';

  @override
  String get signupDescription =>
      'Създайте потребителско име и парола за генериране на P2P ключове.';

  @override
  String get chooseAUsername => 'Изберете потребителско име';

  @override
  String get usernameHelperText =>
      'Не използвай истинското си име. Добавя се суфикс, ако се вземе.';

  @override
  String get masterAuthenticationRequired => 'Главно удостоверяване';

  @override
  String get verify => 'Проверете';

  @override
  String get darkThemeMode => 'Тъмна тема';

  @override
  String get secureConversations => 'Сигурни разговори';

  @override
  String get noActiveConversations =>
      'Няма активни чатове. Стартирайте един, за да активирате ключалки.';

  @override
  String get logout => 'Изход';

  @override
  String get wipeDeviceAndEscape => 'ИЗБРИВАНЕ НА УСТРОЙСТВО';

  @override
  String get falsePassword => 'Грешна парола';

  @override
  String accessSuspendedTimer(String time) {
    return 'Достъпът е спрян. Опитайте отново в $time.';
  }

  @override
  String get selectSecureLockMethod => 'Изберете Метод на заключване';

  @override
  String get selectSecureLockDescription =>
      'Заключване с пръстов отпечатък или 4-цифрен ПИН?';

  @override
  String get fourDigitPin => '4-цифрен ПИН';

  @override
  String get fingerprintUnlock => 'Пръстов отпечатък 🔓';

  @override
  String get supportSoloDeveloper => 'Разработчик на поддръжка';

  @override
  String get supportIntro =>
      'хей 👋 Аз съм самостоятелен разработчик, работещ усилено върху CRYPT. Нямам бюджет или корпоративно финансиране. Разчитам изцяло на вашата честност и съпричастност, за да продължите да подобрявате приложението и да гарантираме БЕЗ РЕКЛАМИ ЗАВИНАГИ.';

  @override
  String get chooseSupportAmount =>
      'Изберете вашата цена (плъзнете за подкрепа):';

  @override
  String get poorGang => 'Аз съм бедна банда 🥀✌️';

  @override
  String get launchOfferMinimum => 'Минимална оферта за стартиране 🚀';

  @override
  String get buyMeCoffee => 'Купете ми кафе ☕';

  @override
  String get superSupporter => 'Супер поддръжник 🔥';

  @override
  String get feature => 'Характеристика';

  @override
  String get freeTier => 'Безплатно ниво';

  @override
  String get premium => 'Премиум';

  @override
  String get chatLocks => 'Брави за чат';

  @override
  String get maxOneRoom => 'Макс 1 стая';

  @override
  String get unlimited => 'Неограничен';

  @override
  String get biometrics => 'Биометрия';

  @override
  String get disabled => '🚫 Дезактивирано';

  @override
  String supportWithSats(String amount) {
    return 'Поддръжка с $amount sats (Phoenix)';
  }

  @override
  String get boltOffer =>
      '⚡ Предложение за плащане BOLT12 • Докоснете, за да копирате';

  @override
  String get boltOfferCopied => 'Офертата за плащане BOLT12 е копирана';

  @override
  String get tapToCopyBoltOffer =>
      'Докоснете, за да копирате офертата за плащане BOLT12';

  @override
  String get simpleInstructionsToUnlock => '📬 Лесни инструкции за отключване:';

  @override
  String unlockInstructions(String username) {
    return '1. Платете с Phoenix Wallet на Android (минимум 7500 за отключване — повече винаги се оценява).\n2. Направете екранна снимка на екрана за потвърждение на успешната транзакция.\n3. Изпратете тази екранна снимка по имейл до jounaidnadirmed@gmail.com и ми кажете вашето уникално потребителско име за акаунт: „$username“, за да знам кой е платил.\n4. Въведете нещо в полето по-долу, за да запазите заявката си на това устройство:';
  }

  @override
  String get supportRequestHint =>
      'Въведете вашето име или информация за транзакцията тук...';

  @override
  String get maybeLater => 'Може би по-късно';

  @override
  String get submitProof => 'Изпратете доказателство';

  @override
  String get couldNotOpenWallet =>
      'Портфейлът не можа да се отвори. Копирайте кода по-долу.';

  @override
  String get proofSubmittedSnackbar =>
      'Представено доказателство. Ръчен преглед: 24–48 часа (без почивните дни).';

  @override
  String get loadingChats => 'Чатовете се зареждат...';

  @override
  String get noChatsYetTitle => 'Все още няма чатове';

  @override
  String get noChatsYetHint =>
      'Чатът започва, когато сканирате CRYPT QR кода на другия човек. Отворете страницата си за самоличност, за да споделите вашата, за да могат да я сканират.';

  @override
  String get scanQrToStartChat => 'Сканирайте QR код';

  @override
  String get noChatsMatchSearch => 'Няма чатове, отговарящи на вашето търсене';

  @override
  String get noChatsMatchSearchHint =>
      'Опитайте с друго име или изчистете търсенето, за да видите всеки чат.';

  @override
  String get requestSentTitle => 'Заявката е изпратена';

  @override
  String requestSentBody(String username) {
    return 'Вашата заявка отиде до $username. Моля, изчакайте, докато го приемат.';
  }

  @override
  String get requestSentKeepOpen =>
      'Чатът се отваря веднага щом приемат. Дръжте CRYPT отворен на това устройство, за да не го пропуснете.';

  @override
  String get requestSentGotIt => 'разбрах';

  @override
  String get scanCouldNotReadCode =>
      'Този код не може да бъде прочетен. Сканирайте QR код CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'В този код липсва самоличността на лицето. Сканирайте кода от тяхната страница за самоличност.';

  @override
  String get scanOwnIdentityMissing =>
      'Вашият собствен ключ за криптиране липсва. Излезте и влезте отново, след което сканирайте отново.';

  @override
  String get noLightningWalletFound =>
      'Не е намерен портфейл Lightning. Инсталирайте такъв или копирайте адреса и го поставете в портфейл.';

  @override
  String get settingsSectionAppearance => 'Външен вид';

  @override
  String get settingsSectionPrivacy => 'Поверителност и сигурност';

  @override
  String get settingsSectionPremium => 'Премиум';

  @override
  String get settingsSectionHelp => 'Помощ и правна';

  @override
  String get settingsSectionAdministration => 'Администрация';

  @override
  String get settingsSectionAccount => 'акаунт';

  @override
  String get settingsProtectTitle => 'Защитете настройките с главна парола';

  @override
  String get settingsProtectSubtitle =>
      'Изискване на парола за достъп до настройките';

  @override
  String get chatLockSetPinSubtitle =>
      'Докоснете, за да зададете свой собствен ПИН за този чат';

  @override
  String get premiumTileTitle => 'Вземете Lifetime Premium';

  @override
  String get premiumActiveSubtitle => 'Premium е включен за вашия акаунт';

  @override
  String get premiumPendingSubtitle =>
      'Изчаква се администратор да прегледа екранната ви снимка';

  @override
  String get premiumHowItWorks => 'Как работи премията';

  @override
  String get reportProblemTitle => 'Докладвайте за проблем';

  @override
  String get reportProblemSubtitle => 'Грешки, злоупотреба или спам';

  @override
  String get adminAccessTitle => 'Администраторски достъп';

  @override
  String get adminAccessSubtitle =>
      'Въведете своя администраторски код, за да отворите панела';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — собствен код, само този чат';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount веднъж с вашия Lightning портфейл, след което изпратете екранна снимка';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Вашата екранна снимка е вътре. Администратор я проверява и премиум се включва за вашия акаунт в рамките на $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Платете $amount с $method или $wallet.\n2. Направете екранна снимка на потвърждението за плащане.\n3. Изпратете го от Изпратете доказателство за плащане.\n4. Premium се включва и остава включен за цял живот.\n\nCRYPT е изграден от самостоятелен разработчик и това е цялата оферта: едно плащане, без абонамент.';
  }

  @override
  String get reportIntro =>
      'Разкажи ни какво се случи. Ако докладвате друго лице, добавете потребителското му име, за да можем да действаме по правилния акаунт.';

  @override
  String get reportSent => 'Докладът е изпратен. благодаря';

  @override
  String get reportSendFailed => 'Отчетът не можа да бъде изпратен.';

  @override
  String get reportTypeLabel => 'Вид отчет';

  @override
  String get reportCategoryBug => 'бъг';

  @override
  String get reportCategoryAbuse => 'Злоупотреба';

  @override
  String get reportCategorySpam => 'Спам';

  @override
  String get reportCategoryOther => 'други';

  @override
  String get reportUsernameLabel => 'Тяхното потребителско име (по избор)';

  @override
  String get reportUsernameHint => 'напр. някой_за_който_искате_да се докладва';

  @override
  String get reportDetailsLabel => 'какво стана';

  @override
  String get reportScreenshotsLabel => 'Екранни снимки';

  @override
  String get reportAddScreenshot => 'Добавете екранна снимка';

  @override
  String get reportSendButton => 'Изпрати доклад';

  @override
  String get reportPrivacyNote =>
      'Докладите се преглеждат от администратор. Екранните снимки се съхраняват лично и се виждат само от модераторите.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount веднъж, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Без абонамент и нищо за подновяване. Платете с $method, изпратете екранна снимка на потвърждението и премията се включва в рамките на $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT е изграден от соло разработчик. Premium е това, което го поддържа без реклами и активно поддържан.';

  @override
  String get premiumStepPay => 'Платете с портфейла си';

  @override
  String get premiumLightningAddressLabel => 'Светкавичен адрес';

  @override
  String get premiumOpenWallet => 'Отворете портфейла';

  @override
  String get premiumCopyAddress => 'Копиране на адреса';

  @override
  String get premiumWorksWith =>
      'Работи с Phoenix и всеки друг Lightning портфейл.';

  @override
  String get premiumStepScreenshot => 'Изпратете вашата екранна снимка';

  @override
  String get premiumScreenshotHint =>
      'Направете екранна снимка на потвърждението за плащане във вашия портфейл Lightning и го прикачете по-долу.';

  @override
  String get premiumAttachScreenshot => 'Прикачете екранна снимка';

  @override
  String get premiumReplaceScreenshot => 'Заменете екранната снимка';

  @override
  String get premiumStepAmount => 'Потвърдете сумата';

  @override
  String get premiumAmountLabel => 'Сума, която сте платили (USD)';

  @override
  String get premiumNoteLabel => 'Забележка (по избор)';

  @override
  String get premiumSendProof => 'Изпрати моето доказателство';

  @override
  String get premiumAddressCopied => 'Адресът на Lightning е копиран.';

  @override
  String get premiumAttachConfirmation =>
      'Прикачете екранна снимка на вашето потвърждение за плащане.';

  @override
  String get premiumSendProofFailed =>
      'Доказателството за плащането не можа да бъде изпратено.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Минимум $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Активирането отнема $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Доказателство получено. Premium е включен в рамките на $window.';
  }

  @override
  String get premiumTableFeature => 'Характеристика';

  @override
  String get premiumTableFree => 'безплатно';

  @override
  String get premiumTablePremium => 'Премиум';

  @override
  String get premiumTableEncrypted => 'Криптирани peer-to-peer съобщения';

  @override
  String get premiumTableMessagesStay =>
      'Съобщенията остават на вашите устройства';

  @override
  String get premiumTableChatLocks => 'Чатове, заключени с вашия собствен ПИН';

  @override
  String get premiumTableFingerprint =>
      'Отключване с пръстов отпечатък или лице';

  @override
  String get premiumTablePrice => 'Цена';

  @override
  String get premiumTableAccess => 'Достъп';

  @override
  String get premiumTableIncluded => 'Включени';

  @override
  String get premiumTableOneChat => '1 чат';

  @override
  String get premiumTableUnlimited => 'Неограничен';

  @override
  String get premiumTableNotIncluded => 'Не са включени';

  @override
  String get premiumTableFreeValue => 'безплатно';

  @override
  String get premiumTableWhileFree => 'Докато приложението е безплатно';

  @override
  String get premiumTableLifetime => 'цял живот';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Едно плащане на $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Едно плащане на $amount и премия е ваше за цял живот. Няма абонамент и нищо за подновяване.';
  }

  @override
  String get settingsSaveFailed =>
      'Тази настройка не можа да бъде запазена. Опитайте отново.';

  @override
  String get settingsLockFailed =>
      'Този чат не можа да се заключи. Опитайте отново.';

  @override
  String get settingsUnlockFailed =>
      'Този чат не можа да бъде отключен. Опитайте отново.';

  @override
  String pinSetTitle(String chat) {
    return 'Задайте PIN за $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Потвърдете PIN кода за $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Този ПИН отваря само $chat. Всеки чат има свой собствен PIN, избран от вас. Няма единичен код за приложението.';
  }

  @override
  String get pinMismatch =>
      'ПИН кодовете не съвпадат. Заключването не е активирано.';

  @override
  String get biometricNotSetUp =>
      'На това устройство не е настроен пръстов отпечатък или отключване с лице.';

  @override
  String get biometricVerifyFailed =>
      'Не можахме да потвърдим, че сте вие на това устройство.';

  @override
  String get lightningAddressCopied =>
      'Адресът на Lightning е копиран. Paste it into a wallet to pay.';

  @override
  String get accountSuspended => 'Акаунтът е спрян';

  @override
  String get premiumLifetimeAccess => 'Доживотен премиум достъп';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Платете $amount от $method на адреса на Lightning по-горе.';
  }

  @override
  String get premiumActivationStep2 =>
      'Направете екранна снимка на потвърждението за плащане и го изпратете като доказателство за плащане.';

  @override
  String get pinFourDigits => 'Въведете точно 4 цифри.';

  @override
  String get scanOwnCode =>
      'Това е вашият собствен код. Сканирайте нечий CRYPT код, за да започнете чат с него.';

  @override
  String get couldNotGenerateQrImage => 'Не можа да се генерира QR изображение';

  @override
  String get conversationUpdateFailed =>
      'Conversation update failed. Опитайте отново.';

  @override
  String get conversationCreationFailed =>
      'Създаването на разговор не бе успешно. Опитайте отново.';

  @override
  String get accountSuspendedByAdmin => 'Този акаунт е спрян от администратор.';

  @override
  String get conversationRequestFailedTitle => 'Не може да се свърже';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'В акаунта ви липсва потребителско име. Излезте и влезте отново, след което опитайте отново.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Вашият собствен ключ за криптиране липсва. Излезте и влезте отново, след което опитайте отново.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Този код не съответства на тази връзка. Сканирайте отново кода от тяхната страница за самоличност.';

  @override
  String get conversationRequestFailedSignaling =>
      'Не можа да се свърже със сървъра, за да приеме тази заявка. Проверете връзката си и опитайте отново.';

  @override
  String get premiumYourLightningWallet => 'вашия портфейл Lightning';

  @override
  String get premiumActivationWindow => '24-48 часа (без почивните дни)';

  @override
  String get premiumLockLimitMessage =>
      'Вашият безплатен акаунт вече заключва един чат. Premium заключва всеки ваш чат и позволява на всеки да се отваря с вашия пръстов отпечатък или лице вместо ПИН.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Платете $amount с портфейла си';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Докоснете, за да копирате адреса на Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Отключването с пръстов отпечатък е първокласна функция. Така или иначе, зададеният от вас код принадлежи само на този един чат.';

  @override
  String get thisChat => 'този чат';

  @override
  String get directP2pEncrypted => 'Директен P2P · криптиран от край до край';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Директен P2P · спрян на стъпка $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Директен P2P · стъпка $step от $total';
  }

  @override
  String get handshakeStepIdentity => 'Идентичност';

  @override
  String get handshakeStepPeer => 'Партньор';

  @override
  String get handshakeStepOffer => 'Оферта';

  @override
  String get handshakeStepAnswer => 'отговор';

  @override
  String get handshakeStepIce => 'ЛЕД';

  @override
  String get handshakeStepSecure => 'Сигурно';

  @override
  String get traceIdentityReady => 'готова идентичност';

  @override
  String get tracePeerReady => 'peer връзка готова';

  @override
  String get traceChannelOpen => 'КАНАЛ ЗА ДАННИ ОТВОРЕН';

  @override
  String traceOfferSent(String username) {
    return 'офертата е изпратена до $username';
  }

  @override
  String get traceHandshakeFailed =>
      'ръкостискането е неуспешно, възстановяване';

  @override
  String get traceOfferReceived => 'получена оферта';

  @override
  String get traceAnswerSent => 'отговорът е изпратен';

  @override
  String get traceAnswerApplying => 'отговорът е получен и се прилага';

  @override
  String get traceAnswerApplied => 'приложен отговор';

  @override
  String get traceCandidateReceived => 'получен кандидат';

  @override
  String get reportValidationTooShort =>
      'Моля, опишете проблема с поне 10 знака.';

  @override
  String get reportValidationTooLong =>
      'Моля, дръжте описанието под 4000 знака.';

  @override
  String get reportValidationInvalidUsername =>
      'Това потребителско име съдържа знаци, които не са разрешени.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Можете да прикачите най-много 4 екранни снимки.';

  @override
  String get reportValidationEmpty => 'Няма нищо за докладване.';

  @override
  String get proofValidationEmpty => 'Няма нищо за изпращане.';

  @override
  String get proofValidationAmountMissing =>
      'Въведете сумата, която сте платили.';

  @override
  String get proofValidationAmountBelowMin => 'Минималното плащане е \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Тази сума е твърде голяма.';

  @override
  String get proofValidationAmountInvalid => 'Тази сума не е валидно число.';

  @override
  String get proofValidationMethodMissing => 'Изберете как сте платили.';

  @override
  String get proofValidationReferenceMissing =>
      'Въведете референтния номер на транзакцията от разписката си.';

  @override
  String get proofValidationReferenceTooLong =>
      'Тази препратка е твърде дълга.';

  @override
  String get proofValidationNoteTooLong =>
      'Моля, дръжте бележката под 500 знака.';

  @override
  String get chatLockBiometricFailed =>
      'Този чат е заключен с вашия пръстов отпечатък или отключване с лице и тази проверка не е издържала. Изключете заключването в Настройки, ако трябва да влезете без него.';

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

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Умови використання';

  @override
  String get settingsTermsAndConditions => 'Умови використання';

  @override
  String get termsIntro =>
      'CRYPT — це застосунок на ранній стадії для прямого спілкування людей. Ви відповідаєте за належне використання застосунку та безпеку даних свого облікового запису.';

  @override
  String get termsConnectivity =>
      'CRYPT використовує онлайн-сервіси, щоб пристрої могли знаходити один одного та встановлювати з\'єднання. Доступність і поведінка з\'єднання можуть змінюватися в міру розвитку застосунку. Не покладайтеся на CRYPT як на єдиний засіб зв\'язку.';

  @override
  String get termsAgreement =>
      'Продовжуючи, ви підтверджуєте, що прочитали ці умови та погоджуєтеся користуватися CRYPT відповідно до них.';

  @override
  String get agreeTerms => 'Я погоджуюся з умовами використання';

  @override
  String get agreeAndContinue => 'Погодитися та продовжити';

  @override
  String get beforeYouStart => 'Перед початком';

  @override
  String get connected => 'З\'єднано';

  @override
  String get connectFirstThenChat => 'Спочатку з\'єднайтеся, потім спілкуйтеся';

  @override
  String get betaIntro =>
      'CRYPT — це рання бета-версія, тому робота застосунку може покращуватися в майбутніх версіях.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT працює як рація: обидві людини мають бути онлайн і одночасно відкрити CRYPT, щоб встановити з\'єднання.';

  @override
  String get howToUseCrypt =>
      'Як користуватися CRYPT:\n1. Відскануйте CRYPT QR-код іншої людини.\n2. Обидва користувачі мають відкрити CRYPT і бути онлайн.\n3. Зачекайте, поки CRYPT встановить P2P-з\'єднання.\n4. Дочекайтеся зникнення стану «Підключення...» і встановлення з\'єднання.\n5. Після з\'єднання можна почати спілкування.';

  @override
  String get messageStorageExplanation =>
      'Ваші повідомлення мають передаватися безпосередньо між з\'єднаними пристроями. CRYPT не зберігає чати на наших серверах. Сервер наразі допомагає зі з\'єднанням і сигналізацією, але історія чатів на ньому не зберігається. Якщо інша людина офлайн, поточне P2P-з\'єднання встановити неможливо.';

  @override
  String get settingsAndSupportExplanation =>
      'Відкрийте налаштування, щоб налаштувати CRYPT. Незабаром з\'явиться більше параметрів.\n\nХочете підтримати CRYPT? Опцію пожертви можна знайти в налаштуваннях.';

  @override
  String get saving => 'Збереження...';

  @override
  String get continueToCrypt => 'Продовжити до CRYPT';

  @override
  String get showSplashScreen => 'Показувати заставку';

  @override
  String get retry => 'Повторити';

  @override
  String get connectionFailed => 'Не вдалося з\'єднатися';

  @override
  String get connectionFailedDetails =>
      'Не вдалося з\'єднатися. Для з\'єднання обидва пристрої мають бути онлайн із відкритим CRYPT.';

  @override
  String get gallery => 'Галерея';

  @override
  String get alignQrCode => 'ВИРІВНЯЙТЕ QR-КОД';

  @override
  String get scanFromGallery => 'СКАНУВАТИ З ГАЛЕРЕЇ';

  @override
  String get couldNotScanImage => 'Не вдалося просканувати зображення.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Не вдалося поділитися QR-кодом: $error';
  }

  @override
  String newContact(String username) {
    return 'Новий контакт: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Відсутній ваш відкритий ключ шифрування.';

  @override
  String get contactEncryptionKeyMissing =>
      'Відсутній ключ шифрування контакту.';

  @override
  String get localEncryptionKeyMissing =>
      'Відсутній локальний ключ шифрування.';

  @override
  String get noQrCodeFound => 'У цьому зображенні не знайдено QR-коду.';

  @override
  String get shareQrCode => 'Поділитися QR-кодом';

  @override
  String get welcome => 'Ласкаво просимо';

  @override
  String get login => 'Увійти';

  @override
  String get signup => 'Реєстрація';

  @override
  String get settings => 'Налаштування';

  @override
  String get chats => 'Чати';

  @override
  String get typeMessage => 'Введіть повідомлення...';

  @override
  String get send => 'Надіслати';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Підключення...';

  @override
  String get connectingP2p => 'Підключення до P2P...';

  @override
  String get p2pConnectionNotReady => 'Pідключення P2P не готове.';

  @override
  String get searchLanguage => 'Пошук мови...';

  @override
  String get language => 'Мова';

  @override
  String get forceEscapeSignOutTitle => 'ПРИМУСОВИЙ АВАРІЙНИЙ ВИХІД?';

  @override
  String get forceEscapeSignOutContent =>
      'ПОПЕРЕДЖЕННЯ: Усі дані на пристрої буде стерто.';

  @override
  String get cancel => 'Скасувати';

  @override
  String get wipeDevice => 'Очистити пристрій';

  @override
  String get accountDestructionAlertTitle => 'ВИДАЛЕННЯ АКАУНТА';

  @override
  String get accountDestructionWarning =>
      'ПОПЕРЕДЖЕННЯ: Дані пристрою та віддалені повідомлення буде стерто.';

  @override
  String get accountDestructionCriticalNotice =>
      'КРИТИЧНО: Неправильні коди заблокують систему. Використайте пароль акаунта або аварійний вихід.';

  @override
  String verificationSecurityKey(String code) {
    return 'Ключ безпеки: $code';
  }

  @override
  String get copyDigitsHint => 'Скопіюйте 5 цифр вище';

  @override
  String get codeMismatchNotice =>
      'Код не збігається. Введіть головний пароль або зачекайте 10 хвилин.';

  @override
  String get accountPasswordLabel => 'Пароль акаунта';

  @override
  String get deleteEverythingPermanently => 'ВИДАЛИТИ ВСЕ НАЗАВЖДИ';

  @override
  String get escapeAndPurgeDeviceData => 'Вийти та очистити дані';

  @override
  String get addContact => 'Додати контакт';

  @override
  String get addContactConfirmation => 'Додати цей контакт?';

  @override
  String get noMessagesYet => 'Повідомлень поки немає';

  @override
  String get addNewContact => 'Новий контакт';

  @override
  String get usernameLabel => 'Ім\'я користувача';

  @override
  String get nicknameOptionalLabel => 'Псевдонім (необов\'язково)';

  @override
  String get add => 'Додати';

  @override
  String get usernameCannotBeEmpty => 'Ім\'я користувача обов\'язкове';

  @override
  String contactAlreadyExists(String name) {
    return 'Контакт «$name» уже існує.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Користувача «$name» не знайдено. Спільний секрет недоступний.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Контакт $name додано!';
  }

  @override
  String get contacts => 'Контакти';

  @override
  String get noContactsYet => 'Контактів поки немає';

  @override
  String get securityLockoutActive => 'Блокування безпеки';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Забагато спроб. Доступ заблоковано на $minutes хвилин.';
  }

  @override
  String get acknowledge => 'Зрозуміло';

  @override
  String get accessBlocked => 'Доступ заблоковано';

  @override
  String accessSuspended(int minutes) {
    return '5 невдалих спроб. Доступ призупинено на $minutes хвилин.';
  }

  @override
  String get ok => 'ОК';

  @override
  String unlockSecureNode(String username) {
    return 'Розблокувати: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Залишилося спроб: $count';
  }

  @override
  String get secureKeyPasscode => 'Код безпеки';

  @override
  String get warningHardwareLockout =>
      'Увага: наступна помилка спричинить блокування безпеки.';

  @override
  String get abort => 'Скасувати';

  @override
  String get authenticate => 'Автентифікація';

  @override
  String get searchPipelinesHint => 'Пошук захищених з\'єднань...';

  @override
  String get zeroPipelinesDiscovered => 'З\'єднань не знайдено.';

  @override
  String get processingDecryption => 'Розшифрування...';

  @override
  String get decrypting => 'Розшифрування...';

  @override
  String get decryptionError => '[Помилка розшифрування]';

  @override
  String get cryptContainerSecure => 'ЗАХИЩЕНИЙ КОНТЕЙНЕР CRYPT';

  @override
  String get connectAnAccount => 'Підключити акаунт';

  @override
  String get username => 'Ім\'я користувача';

  @override
  String get password => 'Пароль';

  @override
  String get enterMasterSecurityPassword => 'Введіть головний пароль';

  @override
  String get pleaseFillAllFields => 'Заповніть усі поля';

  @override
  String get wrongUsernameOrPassword =>
      'Неправильне ім\'я користувача або пароль';

  @override
  String loginError(String error) {
    return 'Помилка входу: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Немає акаунта? Зареєструватися';

  @override
  String get myIdentity => 'Моя особа';

  @override
  String get scanToAddMe => 'Скануйте, щоб додати мене';

  @override
  String get shareProfileLink => 'Поділитися профілем';

  @override
  String addMeOnCrypt(String link) {
    return 'Додайте мене в CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Сканувати QR';

  @override
  String get invalidCryptQrFormat => 'Недійсний QR-код CRYPT.';

  @override
  String get userScanned => 'Користувача відскановано!';

  @override
  String addingUser(String username) {
    return 'Додавання $username...';
  }

  @override
  String get defaultUser => 'Користувач';

  @override
  String get createAccount => 'Створити акаунт';

  @override
  String get keepPasswordSecureHint =>
      'Зберігайте його в безпеці. Пароль не можна змінити.';

  @override
  String get pleaseFillInAllFields => 'Заповніть усі поля';

  @override
  String get usernameExceedsLimit => 'Ім\'я користувача: максимум 20 символів';

  @override
  String get invalidUsernameCharacters =>
      'Використовуйте лише літери, цифри, _ або -.';

  @override
  String get weakPasswordNotice =>
      'Використовуйте 8+ символів, одну цифру та одну велику літеру.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Не вдалося створити унікальне ім\'я користувача.';

  @override
  String get accountCreated => 'Акаунт створено';

  @override
  String yourUsernameIs(String username) {
    return 'Ваше ім\'я користувача:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Ім\'я користувача «$chosen» уже зайняте.\n\nВаше ім\'я користувача:\n\n$assigned\n\nЗапам\'ятайте його для входу.';
  }

  @override
  String get continueText => 'Продовжити';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Не вдалося створити особу: $error';
  }

  @override
  String get welcomeToCrypt => 'Ласкаво просимо до CRYPT';

  @override
  String get signupDescription =>
      'Створіть ім\'я користувача та пароль для створення ключів P2P.';

  @override
  String get chooseAUsername => 'Виберіть ім\'я користувача';

  @override
  String get usernameHelperText =>
      'Не використовуйте справжнє ім\'я. Якщо ім\'я зайняте, буде додано унікальний суфікс.';

  @override
  String get masterAuthenticationRequired => 'Потрібна головна автентифікація';

  @override
  String get verify => 'Перевірити';

  @override
  String get darkThemeMode => 'Темний режим';

  @override
  String get secureConversations => 'Захищені розмови';

  @override
  String get noActiveConversations =>
      'Активних розмов не знайдено. Почніть розмову, щоб увімкнути блокування.';

  @override
  String get logout => 'Вийти';

  @override
  String get wipeDeviceAndEscape => 'ОЧИСТИТИ ПРИСТРІЙ';

  @override
  String get falsePassword => 'Неправильний пароль';

  @override
  String accessSuspendedTimer(String time) {
    return 'Доступ призупинено. Спробуйте ще раз через $time.';
  }

  @override
  String get selectSecureLockMethod => 'Вибрати спосіб блокування';

  @override
  String get selectSecureLockDescription =>
      'Заблокувати за допомогою відбитка пальця або 4-значного PIN-коду?';

  @override
  String get fourDigitPin => '4-значний PIN';

  @override
  String get fingerprintUnlock => 'Відбиток пальця 🔓';

  @override
  String get supportSoloDeveloper => 'Підтримати розробника';

  @override
  String get supportIntro =>
      'привіт! 👋 Я окремий розробник, наполегливо працюю над CRYPT. У мене немає ні бюджету, ні корпоративного фінансування. Я повністю покладаюся на вашу чесність і співчуття, щоб продовжувати вдосконалювати додаток і гарантувати БЕЗ РЕКЛАМИ НАЗАВЖДИ.';

  @override
  String get chooseSupportAmount =>
      'Виберіть свою ціну (проведіть пальцем, щоб підтримати):';

  @override
  String get poorGang => 'Я бідна група 🥀✌️';

  @override
  String get launchOfferMinimum => 'Мінімальна пропозиція запуску 🚀';

  @override
  String get buyMeCoffee => 'Купи мені каву ☕';

  @override
  String get superSupporter => 'Супер прихильник🔥';

  @override
  String get feature => 'Особливість';

  @override
  String get freeTier => 'Вільний рівень';

  @override
  String get premium => 'Преміум';

  @override
  String get chatLocks => 'Блокування чату';

  @override
  String get maxOneRoom => 'Макс 1 кімната';

  @override
  String get unlimited => 'Необмежений';

  @override
  String get biometrics => 'Біометрія';

  @override
  String get disabled => '🚫 Вимкнено';

  @override
  String supportWithSats(String amount) {
    return 'Підтримка з $amount сат (Фенікс)';
  }

  @override
  String get boltOffer =>
      '⚡ Платіжна пропозиція BOLT12 • Натисніть, щоб скопіювати';

  @override
  String get boltOfferCopied => 'Пропозицію оплати BOLT12 скопійовано';

  @override
  String get tapToCopyBoltOffer =>
      'Торкніться, щоб скопіювати платіжну пропозицію BOLT12';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Прості інструкції для розблокування:';

  @override
  String unlockInstructions(String username) {
    return '1. Сплачуйте за допомогою Phoenix Wallet на Android (мінімум 7500 для розблокування — більше завжди цінується).\n2. Зробіть знімок екрана підтвердження успішної транзакції.\n3. Надішліть цей знімок екрана електронною поштою на jounaidnadirmed@gmail.com і повідомте мені своє унікальне ім’я користувача облікового запису: \'$username\', щоб я знав, хто заплатив.\n4. Введіть що-небудь у поле нижче, щоб зберегти ваш запит на цьому пристрої:';
  }

  @override
  String get supportRequestHint =>
      'Введіть своє ім\'я або інформацію про трансакцію тут...';

  @override
  String get maybeLater => 'Можливо, пізніше';

  @override
  String get submitProof => 'Надіслати підтвердження';

  @override
  String get couldNotOpenWallet =>
      'Не вдалося відкрити гаманець. Скопіюйте код нижче.';

  @override
  String get proofSubmittedSnackbar =>
      'Підтвердження надіслано. Ручна перевірка: 24–48 годин (крім вихідних).';

  @override
  String get loadingChats => 'Завантаження чатів...';

  @override
  String get noChatsYetTitle => 'Чатів ще немає';

  @override
  String get noChatsYetHint =>
      'Чат починається, коли ви скануєте QR-код CRYPT іншої особи. Відкрийте сторінку своєї особи, щоб поділитися своєю, щоб вони могли її сканувати.';

  @override
  String get scanQrToStartChat => 'Відскануйте QR-код';

  @override
  String get noChatsMatchSearch => 'Немає чатів, що відповідають вашому запиту';

  @override
  String get noChatsMatchSearchHint =>
      'Спробуйте інше ім’я або очистіть пошук, щоб побачити кожен чат.';

  @override
  String get requestSentTitle => 'Запит надіслано';

  @override
  String requestSentBody(String username) {
    return 'Ваш запит надійшов до $username. Будь ласка, зачекайте, поки вони це приймуть.';
  }

  @override
  String get requestSentKeepOpen =>
      'Чат відкривається, щойно вони приймуть. Тримайте CRYPT відкритим на цьому пристрої, щоб не пропустити його.';

  @override
  String get requestSentGotIt => 'зрозумів';

  @override
  String get scanCouldNotReadCode =>
      'Цей код не вдалося прочитати. Відскануйте QR-код CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'У цьому коді не вказано особу особи. Відскануйте код зі сторінки ідентифікації.';

  @override
  String get scanOwnIdentityMissing =>
      'Ваш власний ключ шифрування відсутній. Вийдіть і знову ввійдіть, а потім повторіть сканування.';

  @override
  String get noLightningWalletFound =>
      'Гаманця Lightning не знайдено. Встановіть його або скопіюйте адресу та вставте її в гаманець.';

  @override
  String get settingsSectionAppearance => 'Зовнішній вигляд';

  @override
  String get settingsSectionPrivacy => 'Конфіденційність і безпека';

  @override
  String get settingsSectionPremium => 'Преміум';

  @override
  String get settingsSectionHelp => 'Допомога та юридична';

  @override
  String get settingsSectionAdministration => 'Адміністрація';

  @override
  String get settingsSectionAccount => 'Обліковий запис';

  @override
  String get settingsProtectTitle => 'Захистіть налаштування головним паролем';

  @override
  String get settingsProtectSubtitle =>
      'Вимагати пароль для доступу до налаштувань';

  @override
  String get chatLockSetPinSubtitle =>
      'Натисніть, щоб установити власний PIN-код для цього чату';

  @override
  String get premiumTileTitle => 'Отримайте довічний Преміум';

  @override
  String get premiumActiveSubtitle =>
      'Преміум увімкнено для вашого облікового запису';

  @override
  String get premiumPendingSubtitle =>
      'Чекаємо, поки адміністратор перегляне ваш знімок екрана';

  @override
  String get premiumHowItWorks => 'Як працює преміум';

  @override
  String get reportProblemTitle => 'Повідомте про проблему';

  @override
  String get reportProblemSubtitle => 'Помилки, зловживання або спам';

  @override
  String get adminAccessTitle => 'Доступ адміністратора';

  @override
  String get adminAccessSubtitle =>
      'Введіть код адміністратора, щоб відкрити панель';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — власний код, тільки цей чат';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount один раз за допомогою вашого гаманця Lightning, а потім надішліть знімок екрана';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Ваш знімок екрана є. Адміністратор перевіряє його та вмикає преміум для вашого облікового запису $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Оплатити $amount з $method, або $wallet.\n2. Скріншот підтвердження платежу.\n3. Надішліть його з Надіслати підтвердження платежу.\n4. Преміум включається і залишається на все життя.\n\nCRYPT створений приватним розробником, і це вся пропозиція: один платіж, без підписки.';
  }

  @override
  String get reportIntro =>
      'Розкажіть нам, що сталося. Якщо ви повідомляєте про іншу особу, додайте її ім’я користувача, щоб ми могли діяти з потрібним обліковим записом.';

  @override
  String get reportSent => 'Звіт надіслано. дякую';

  @override
  String get reportSendFailed => 'Не вдалося надіслати звіт.';

  @override
  String get reportTypeLabel => 'Тип звіту';

  @override
  String get reportCategoryBug => 'помилка';

  @override
  String get reportCategoryAbuse => 'Зловживання';

  @override
  String get reportCategorySpam => 'Спам';

  @override
  String get reportCategoryOther => 'інше';

  @override
  String get reportUsernameLabel => 'Їх ім\'я користувача (необов\'язково)';

  @override
  String get reportUsernameHint => 'напр. хтось_ви_бажаєте_повідомити';

  @override
  String get reportDetailsLabel => 'що сталося';

  @override
  String get reportScreenshotsLabel => 'Скріншоти';

  @override
  String get reportAddScreenshot => 'Додайте скріншот';

  @override
  String get reportSendButton => 'Відправити звіт';

  @override
  String get reportPrivacyNote =>
      'Звіти розглядаються адміністратором. Скріншоти зберігаються приватно та доступні лише модераторам.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount раз, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Немає підписки та нічого для поновлення. Платити з $method, надішліть знімок екрана підтвердження, і преміум увімкнеться в межах $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT створений приватним розробником. Преміум – це те, що забезпечує без реклами та активне обслуговування.';

  @override
  String get premiumStepPay => 'Платіть своїм гаманцем';

  @override
  String get premiumLightningAddressLabel => 'Блискавична адреса';

  @override
  String get premiumOpenWallet => 'Відкрити гаманець';

  @override
  String get premiumCopyAddress => 'Скопіюйте адресу';

  @override
  String get premiumWorksWith =>
      'Працює з Phoenix та будь-яким іншим гаманцем Lightning.';

  @override
  String get premiumStepScreenshot => 'Надішліть свій скріншот';

  @override
  String get premiumScreenshotHint =>
      'Зробіть знімок екрана підтвердження платежу у своєму гаманці Lightning і прикріпіть його нижче.';

  @override
  String get premiumAttachScreenshot => 'Прикріпити скріншот';

  @override
  String get premiumReplaceScreenshot => 'Замінити скріншот';

  @override
  String get premiumStepAmount => 'Підтвердьте суму';

  @override
  String get premiumAmountLabel => 'Сума, яку ви заплатили (USD)';

  @override
  String get premiumNoteLabel => 'Примітка (необов\'язково)';

  @override
  String get premiumSendProof => 'Надішліть мій доказ';

  @override
  String get premiumAddressCopied => 'Адресу Lightning скопійовано.';

  @override
  String get premiumAttachConfirmation =>
      'Додайте знімок екрана підтвердження платежу.';

  @override
  String get premiumSendProofFailed =>
      'Не вдалося надіслати підтвердження платежу.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Мінімум $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Активація бере $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Доказ отримано. Преміум увімкнено в межах $window.';
  }

  @override
  String get premiumTableFeature => 'Особливість';

  @override
  String get premiumTableFree => 'безкоштовно';

  @override
  String get premiumTablePremium => 'Преміум';

  @override
  String get premiumTableEncrypted =>
      'Зашифрований одноранговий обмін повідомленнями';

  @override
  String get premiumTableMessagesStay =>
      'Повідомлення залишаються на ваших пристроях';

  @override
  String get premiumTableChatLocks =>
      'Чати, заблоковані вашим власним PIN-кодом';

  @override
  String get premiumTableFingerprint =>
      'Розблокуйте за допомогою відбитка пальця або обличчя';

  @override
  String get premiumTablePrice => 'Ціна';

  @override
  String get premiumTableAccess => 'Доступ';

  @override
  String get premiumTableIncluded => 'В комплекті';

  @override
  String get premiumTableOneChat => '1 чат';

  @override
  String get premiumTableUnlimited => 'Необмежений';

  @override
  String get premiumTableNotIncluded => 'Не включено';

  @override
  String get premiumTableFreeValue => 'безкоштовно';

  @override
  String get premiumTableWhileFree => 'Поки додаток безкоштовний';

  @override
  String get premiumTableLifetime => 'Довічно';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Один платіж $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Один платіж $amount а преміум – ваш на все життя. Немає підписки і нема чого поновлювати.';
  }

  @override
  String get settingsSaveFailed =>
      'Не вдалося зберегти це налаштування. Спробуйте знову.';

  @override
  String get settingsLockFailed =>
      'Не вдалося заблокувати цей чат. Спробуйте знову.';

  @override
  String get settingsUnlockFailed =>
      'Не вдалося розблокувати цей чат. Спробуйте знову.';

  @override
  String pinSetTitle(String chat) {
    return 'Встановіть PIN-код для $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Підтвердьте PIN-код для $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Відкриється цей PIN-код $chat тільки. Кожен чат має власний PIN-код, який обираєте ви. Єдиного коду для програми немає.';
  }

  @override
  String get pinMismatch => 'PIN-коди не збігаються. Блокування не ввімкнено.';

  @override
  String get biometricNotSetUp =>
      'На цьому пристрої не налаштовано розблокування відбитком пальця чи обличчям.';

  @override
  String get biometricVerifyFailed =>
      'Не вдалося підтвердити, що це ви на цьому пристрої.';

  @override
  String get lightningAddressCopied =>
      'Адресу Lightning скопійовано. Вставте його в гаманець, щоб заплатити.';

  @override
  String get accountSuspended => 'Обліковий запис призупинено';

  @override
  String get premiumLifetimeAccess => 'Довічний преміум-доступ';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'платити $amount від $method на адресу Lightning вище.';
  }

  @override
  String get premiumActivationStep2 =>
      'Зробіть знімок екрана підтвердження платежу та надішліть його як підтвердження платежу.';

  @override
  String get pinFourDigits => 'Введіть рівно 4 цифри.';

  @override
  String get scanOwnCode =>
      'Це ваш власний код. Відскануйте чужий код CRYPT, щоб почати з ним чат.';

  @override
  String get couldNotGenerateQrImage => 'Не вдалося створити QR-зображення';

  @override
  String get conversationUpdateFailed =>
      'Не вдалося оновити розмову. Спробуйте знову.';

  @override
  String get conversationCreationFailed =>
      'Не вдалося створити розмову. Спробуйте знову.';

  @override
  String get accountSuspendedByAdmin =>
      'Цей обліковий запис призупинено адміністратором.';

  @override
  String get conversationRequestFailedTitle => 'Не вдалося підключитися';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'У вашому обліковому записі немає імені користувача. Вийдіть і знову увійдіть, потім повторіть спробу.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Відсутній ваш власний ключ шифрування. Вийдіть і знову увійдіть, потім повторіть спробу.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Цей код не відповідає цьому з\'єднанню. Відскануйте код ще раз зі сторінки ідентичності співрозмовника.';

  @override
  String get conversationRequestFailedSignaling =>
      'Не вдалося зв\'язатися із сервером, щоб прийняти цей запит. Перевірте з\'єднання й повторіть спробу.';

  @override
  String get premiumYourLightningWallet => 'ваш гаманець Lightning';

  @override
  String get premiumActivationWindow => '24-48 годин (крім вихідних)';

  @override
  String get premiumLockLimitMessage =>
      'Ваш безкоштовний обліковий запис уже блокує один чат. Premium блокує кожен ваш чат і дозволяє відкривати кожен із них за допомогою відбитка пальця чи обличчя замість PIN-коду.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Сплатіть $amount за допомогою гаманця';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Торкніться, щоб скопіювати адресу Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Розблокування відбитком пальця є преміальною функцією. У будь-якому випадку встановлений вами код належить лише цьому одному чату.';

  @override
  String get thisChat => 'цей чат';

  @override
  String get directP2pEncrypted => 'Прямий P2P · наскрізне шифрування';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Прямий P2P · зупинено на кроці $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Прямий P2P · крок $step з $total';
  }

  @override
  String get handshakeStepIdentity => 'Ідентичність';

  @override
  String get handshakeStepPeer => 'Одноліток';

  @override
  String get handshakeStepOffer => 'Пропозиція';

  @override
  String get handshakeStepAnswer => 'Відповідь';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => 'Безпечний';

  @override
  String get traceIdentityReady => 'ідентичність готова';

  @override
  String get tracePeerReady => 'однорангове підключення готове';

  @override
  String get traceChannelOpen => 'КАНАЛ ДАНИХ ВІДКРИТО';

  @override
  String traceOfferSent(String username) {
    return 'пропозиція надіслана на $username';
  }

  @override
  String get traceHandshakeFailed => 'рукостискання не вдалося, відновлення';

  @override
  String get traceOfferReceived => 'отримана пропозиція';

  @override
  String get traceAnswerSent => 'відповідь надіслана';

  @override
  String get traceAnswerApplying => 'відповідь отримана та застосовується';

  @override
  String get traceAnswerApplied => 'відповідь застосована';

  @override
  String get traceCandidateReceived => 'отримав кандидат';

  @override
  String get reportValidationTooShort =>
      'Будь ласка, опишіть проблему щонайменше 10 символами.';

  @override
  String get reportValidationTooLong =>
      'Опис не повинен перевищувати 4000 символів.';

  @override
  String get reportValidationInvalidUsername =>
      'Це ім’я користувача містить заборонені символи.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Ви можете прикріпити не більше 4 скріншотів.';

  @override
  String get reportValidationEmpty => 'Нема про що повідомляти.';

  @override
  String get proofValidationEmpty => 'Нічого для подання.';

  @override
  String get proofValidationAmountMissing => 'Введіть суму, яку ви заплатили.';

  @override
  String get proofValidationAmountBelowMin =>
      'Мінімальний платіж становить 5 доларів США.';

  @override
  String get proofValidationAmountTooLarge => 'Ця сума занадто велика.';

  @override
  String get proofValidationAmountInvalid => 'Ця сума не є дійсним числом.';

  @override
  String get proofValidationMethodMissing => 'Виберіть спосіб оплати.';

  @override
  String get proofValidationReferenceMissing =>
      'Введіть посилання на транзакцію з квитанції.';

  @override
  String get proofValidationReferenceTooLong => 'Це посилання занадто довге.';

  @override
  String get proofValidationNoteTooLong =>
      'Будь ласка, тримайте примітку менше 500 символів.';

  @override
  String get chatLockBiometricFailed =>
      'Цей чат заблоковано за допомогою розблокування відбитком пальця або обличчям, і ця перевірка не пройшла. Вимкніть блокування в налаштуваннях, якщо вам потрібно увійти без нього.';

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

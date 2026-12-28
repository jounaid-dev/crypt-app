// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Smluvní podmínky';

  @override
  String get settingsTermsAndConditions => 'Smluvní podmínky';

  @override
  String get termsIntro =>
      'CRYPT je aplikace v rané fázi pro přímé spojování lidí pro konverzace. Jste zodpovědní za správné používání aplikace a za uchování přihlašovacích údajů k účtu v bezpečí.';

  @override
  String get termsConnectivity =>
      'CRYPT využívá online služby k tomu, aby pomohla zařízením objevit a navázat spojení. Dostupnost a chování připojení se může s vývojem aplikace měnit. Nespoléhejte prosím na CRYPT jako na svůj jediný komunikační prostředek.';

  @override
  String get termsAgreement =>
      'Pokračováním potvrzujete, že jste si přečetli a souhlasíte s používáním CRYPT za těchto podmínek.';

  @override
  String get agreeTerms => 'Souhlasím s podmínkami';

  @override
  String get agreeAndContinue => 'Souhlaste a pokračujte';

  @override
  String get beforeYouStart => 'Než začnete';

  @override
  String get connected => 'Připojeno';

  @override
  String get connectFirstThenChat => 'Nejprve se připojte a poté chatujte';

  @override
  String get betaIntro =>
      'CRYPT je raná beta verze, takže zážitek se může v budoucích verzích zlepšit.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT funguje jako vysílačka: oba lidé musí být online a mít současně otevřený CRYPT, aby bylo možné navázat spojení.';

  @override
  String get howToUseCrypt =>
      'Jak používat CRYPT:\n1. Naskenujte CRYPT QR kód druhé osoby.\n2. Oba lidé potřebují CRYPT otevřený a online.\n3. Počkejte, až CRYPT naváže spojení P2P.\n4. Počkejte, až zmizí stav „Connecting...“ a naváže se připojení.\n5. Po připojení můžete začít chatovat.';

  @override
  String get messageStorageExplanation =>
      'Vaše zprávy jsou navrženy tak, aby putovaly přímo mezi připojenými zařízeními. CRYPT neukládá vaše chatovací zprávy na našich serverech. Server aktuálně pomáhá s připojením a signalizací a historie chatu se na serveru neukládá. Pokud je druhá osoba offline, aktuální připojení P2P nelze navázat.';

  @override
  String get settingsAndSupportExplanation =>
      'Navštivte Nastavení a přizpůsobte si své prostředí CRYPT. Další možnosti přizpůsobení budou brzy k dispozici.\n\nChcete podpořit CRYPT? Možnost darování najdete v Nastavení.';

  @override
  String get saving => 'Ukládání...';

  @override
  String get continueToCrypt => 'Pokračujte na CRYPT';

  @override
  String get showSplashScreen => 'Zobrazit úvodní obrazovku';

  @override
  String get retry => 'Zkuste to znovu';

  @override
  String get connectionFailed => 'Připojení se nezdařilo';

  @override
  String get connectionFailedDetails =>
      'Připojení se nezdařilo. Pro připojení musí být obě zařízení online s otevřeným CRYPT.';

  @override
  String get gallery => 'Galerie';

  @override
  String get alignQrCode => 'VYROVNAT QR KÓD';

  @override
  String get scanFromGallery => 'SKENOVÁNÍ Z GALERIE';

  @override
  String get couldNotScanImage => 'Nelze skenovat obrázek.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Nelze sdílet QR kód: $error';
  }

  @override
  String newContact(String username) {
    return 'Nový kontakt: $username';
  }

  @override
  String get publicEncryptionKeyMissing => 'Chybí váš veřejný šifrovací klíč.';

  @override
  String get contactEncryptionKeyMissing => 'Chybí šifrovací klíč kontaktu.';

  @override
  String get localEncryptionKeyMissing => 'Chybí místní šifrovací klíč.';

  @override
  String get noQrCodeFound => 'Na tomto obrázku nebyl nalezen žádný QR kód.';

  @override
  String get shareQrCode => 'Sdílejte QR kód';

  @override
  String get welcome => 'Vítejte';

  @override
  String get login => 'Přihlaste se';

  @override
  String get signup => 'Zaregistrujte se';

  @override
  String get settings => 'Nastavení';

  @override
  String get chats => 'Chaty';

  @override
  String get typeMessage => 'Napište zprávu...';

  @override
  String get send => 'Odeslat';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Připojování...';

  @override
  String get connectingP2p => 'Připojování k P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P není připraveno.';

  @override
  String get searchLanguage => 'Vyhledat jazyk...';

  @override
  String get language => 'Jazyk';

  @override
  String get forceEscapeSignOutTitle => 'VYNUCOVAT ODHLÁŠENÍ?';

  @override
  String get forceEscapeSignOutContent =>
      'VAROVÁNÍ: Všechna data zařízení budou vymazána.';

  @override
  String get cancel => 'Zrušit';

  @override
  String get wipeDevice => 'VYMAZAT ZAŘÍZENÍ';

  @override
  String get accountDestructionAlertTitle => 'VYMAZÁNÍ ÚČTU';

  @override
  String get accountDestructionWarning =>
      'VAROVÁNÍ: Data zařízení a vzdálené zprávy budou vymazány.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITICKÉ: Nesprávné kódy uzamknou systém. Použijte heslo k účtu nebo nouzový únik.';

  @override
  String verificationSecurityKey(String code) {
    return 'Bezpečnostní klíč: $code';
  }

  @override
  String get copyDigitsHint => 'Zkopírujte 5 číslic';

  @override
  String get codeMismatchNotice =>
      'Neshoda kódu. Zadejte své hlavní heslo nebo počkejte 10 minut.';

  @override
  String get accountPasswordLabel => 'Heslo účtu';

  @override
  String get deleteEverythingPermanently => 'VYMAZAT VŠE';

  @override
  String get escapeAndPurgeDeviceData => 'Únik a vymazanie dat';

  @override
  String get addContact => 'Přidat kontakt';

  @override
  String get addContactConfirmation => 'Přidat tento kontakt?';

  @override
  String get noMessagesYet => 'Zatím žádné zprávy';

  @override
  String get addNewContact => 'Nový kontakt';

  @override
  String get usernameLabel => 'Uživatelské jméno';

  @override
  String get nicknameOptionalLabel => 'Přezdívka (volitelné)';

  @override
  String get add => 'Přidat';

  @override
  String get usernameCannotBeEmpty => 'Je vyžadováno uživatelské jméno';

  @override
  String contactAlreadyExists(String name) {
    return 'Kontakt \'$name\' již existuje.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Uživatel \'$name\' nebyl nalezen. Sdílené tajemství není k dispozici.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Přidáno $name!';
  }

  @override
  String get contacts => 'Kontakty';

  @override
  String get noContactsYet => 'Zatím žádné kontakty';

  @override
  String get securityLockoutActive => 'Bezpečnostní zámek';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Příliš mnoho pokusů. Uzamčeno na $minutes min.';
  }

  @override
  String get acknowledge => 'Potvrdit';

  @override
  String get accessBlocked => 'Přístup zablokován';

  @override
  String accessSuspended(int minutes) {
    return '5 neúspěšných zápasů. Pozastaveno na $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Odemknutí: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Zbývající pokusy: $count';
  }

  @override
  String get secureKeyPasscode => 'Bezpečnostní přístupový kód';

  @override
  String get warningHardwareLockout =>
      'VAROVÁNÍ: Další selhání uzamkne zabezpečení.';

  @override
  String get abort => 'Přerušit';

  @override
  String get authenticate => 'Ověřit';

  @override
  String get searchPipelinesHint => 'Hledat zabezpečená připojení...';

  @override
  String get zeroPipelinesDiscovered => 'Nebyla nalezena žádná spojení.';

  @override
  String get processingDecryption => 'Dešifrování...';

  @override
  String get decrypting => 'Dešifrování...';

  @override
  String get decryptionError => '[Chyba dešifrování]';

  @override
  String get cryptContainerSecure => 'ZABEZPEČENÝ KONTEJNER CRYPT';

  @override
  String get connectAnAccount => 'Připojit účet';

  @override
  String get username => 'Uživatelské jméno';

  @override
  String get password => 'Heslo';

  @override
  String get enterMasterSecurityPassword => 'Zadejte své hlavní heslo';

  @override
  String get pleaseFillAllFields => 'Vyplňte všechna pole';

  @override
  String get wrongUsernameOrPassword =>
      'Nesprávné uživatelské jméno nebo heslo';

  @override
  String loginError(String error) {
    return 'Chyba přihlášení: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Žádný účet? Zaregistrujte se';

  @override
  String get myIdentity => 'Moje identita';

  @override
  String get scanToAddMe => 'Přidejte si mě skenováním';

  @override
  String get shareProfileLink => 'Sdílet profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Přidejte si mě na CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Naskenujte QR';

  @override
  String get invalidCryptQrFormat => 'Neplatný kód CRYPT QR.';

  @override
  String get userScanned => 'Naskenováno uživatelem!';

  @override
  String addingUser(String username) {
    return 'Přidávání $username...';
  }

  @override
  String get defaultUser => 'Uživatel';

  @override
  String get createAccount => 'Vytvořit účet';

  @override
  String get keepPasswordSecureHint =>
      'Udržujte to v bezpečí. Heslo nelze změnit.';

  @override
  String get pleaseFillInAllFields => 'Vyplňte všechna pole';

  @override
  String get usernameExceedsLimit => 'Uživatelské jméno max: 20 znaků';

  @override
  String get invalidUsernameCharacters =>
      'Používejte pouze písmena, číslice, _ nebo -.';

  @override
  String get weakPasswordNotice =>
      'Použijte 8+ znaků, 1 číslo, 1 velké písmeno.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Nepodařilo se vygenerovat jedinečné uživatelské jméno.';

  @override
  String get accountCreated => 'Účet vytvořen';

  @override
  String yourUsernameIs(String username) {
    return 'Vaše uživatelské jméno:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Uživatelské jméno \'$chosen\' je obsazeno.\n\nVaše uživatelské jméno:\n\n$assigned\n\nUschovejte si jej pro přihlášení.';
  }

  @override
  String get continueText => 'Pokračujte';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Vytvoření identity se nezdařilo: $error';
  }

  @override
  String get welcomeToCrypt => 'Vítejte v CRYPT';

  @override
  String get signupDescription =>
      'Vytvořte si uživatelské jméno a heslo pro generování P2P klíčů.';

  @override
  String get chooseAUsername => 'Vyberte uživatelské jméno';

  @override
  String get usernameHelperText =>
      'Nepoužívejte své skutečné jméno. Je-li přijata, je přidána přípona.';

  @override
  String get masterAuthenticationRequired => 'Hlavní autentizace';

  @override
  String get verify => 'Ověřte';

  @override
  String get darkThemeMode => 'Temné téma';

  @override
  String get secureConversations => 'Zabezpečené konverzace';

  @override
  String get noActiveConversations =>
      'Žádné aktivní chaty. Chcete-li povolit zámky, spusťte jeden.';

  @override
  String get logout => 'Odhlášení';

  @override
  String get wipeDeviceAndEscape => 'VYMAZAT ZAŘÍZENÍ';

  @override
  String get falsePassword => 'Nesprávné heslo';

  @override
  String accessSuspendedTimer(String time) {
    return 'Přístup pozastaven. Zkuste to znovu v $time.';
  }

  @override
  String get selectSecureLockMethod => 'Vyberte metodu zámku';

  @override
  String get selectSecureLockDescription =>
      'Zámek otiskem prstu nebo 4místným PINem?';

  @override
  String get fourDigitPin => '4místný PIN';

  @override
  String get fingerprintUnlock => 'Otisk prstu 🔓';

  @override
  String get supportSoloDeveloper => 'Podpora vývojáře';

  @override
  String get supportIntro =>
      'Ahoj! 👋 Jsem sólový vývojář, který tvrdě pracuje na CRYPT. Nemám rozpočet ani firemní financování. Zcela spoléhám na vaši upřímnost a empatii, abych aplikaci neustále zlepšoval a zaručoval NAVŽDY ŽÁDNÉ REKLAMY.';

  @override
  String get chooseSupportAmount =>
      'Vyberte si svou cenu (přesuňte se k podpoře):';

  @override
  String get poorGang => 'Jsem chudák gang 🥀✌️';

  @override
  String get launchOfferMinimum => 'Spustit minimální nabídku 🚀';

  @override
  String get buyMeCoffee => 'Kup mi kávu ☕';

  @override
  String get superSupporter => 'Super podporovatel 🔥';

  @override
  String get feature => 'Funkce';

  @override
  String get freeTier => 'Volná úroveň';

  @override
  String get premium => 'Pojistné';

  @override
  String get chatLocks => 'Zámky chatu';

  @override
  String get maxOneRoom => 'Max 1 pokoj';

  @override
  String get unlimited => 'Neomezené';

  @override
  String get biometrics => 'Biometrie';

  @override
  String get disabled => '🚫 Zakázáno';

  @override
  String supportWithSats(String amount) {
    return 'Podpora se satelity $amount (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ Nabídka platby BOLT12 • Klepnutím zkopírujte';

  @override
  String get boltOfferCopied => 'Nabídka platby BOLT12 zkopírována';

  @override
  String get tapToCopyBoltOffer =>
      'Klepnutím zkopírujete nabídku platby BOLT12';

  @override
  String get simpleInstructionsToUnlock => '📬 Jednoduché pokyny k odemknutí:';

  @override
  String unlockInstructions(String username) {
    return '1. Plaťte pomocí Phoenix Wallet na Androidu (minimálně 7 500 k odemknutí – více se vždy ocení).\n2. Udělejte snímek obrazovky s potvrzením úspěšné transakce.\n3. Pošlete tento snímek obrazovky na adresu jounaidnadirmed@gmail.com a sdělte mi své jedinečné uživatelské jméno účtu: \'$username\', abych věděl, kdo zaplatil.\n4. Zadejte cokoli do pole níže, abyste svůj požadavek uložili do tohoto zařízení:';
  }

  @override
  String get supportRequestHint =>
      'Zde zadejte své jméno nebo informace o transakci...';

  @override
  String get maybeLater => 'Možná později';

  @override
  String get submitProof => 'Předložit důkaz';

  @override
  String get couldNotOpenWallet =>
      'Peněženku nelze otevřít. Zkopírujte níže uvedený kód.';

  @override
  String get proofSubmittedSnackbar =>
      'Důkaz předložen. Manuální kontrola: 24–48 hodin (kromě víkendů).';

  @override
  String get loadingChats => 'Načítání chatů...';

  @override
  String get noChatsYetTitle => 'Zatím žádné chaty';

  @override
  String get noChatsYetHint =>
      'Chat začne, když naskenujete CRYPT QR kód druhé osoby. Otevřete svou stránku identity a sdílejte tu svou, aby ji mohli naskenovat.';

  @override
  String get scanQrToStartChat => 'Naskenujte QR kód';

  @override
  String get noChatsMatchSearch =>
      'Vašemu vyhledávání neodpovídají žádné chaty';

  @override
  String get noChatsMatchSearchHint =>
      'Zkuste jiné jméno nebo vymažte vyhledávání, abyste viděli každý chat.';

  @override
  String get requestSentTitle => 'Žádost odeslána';

  @override
  String requestSentBody(String username) {
    return 'Váš požadavek byl odeslán uživateli $username. Počkejte prosím, než to přijmou.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chat se otevře, jakmile přijmou. Nechte CRYPT na tomto zařízení otevřený, abyste jej nepropásli.';

  @override
  String get requestSentGotIt => 'Rozumím';

  @override
  String get scanCouldNotReadCode =>
      'Tento kód nelze přečíst. Naskenujte CRYPT QR kód.';

  @override
  String get scanMissingTheirIdentity =>
      'V tomto kódu chybí identita osoby. Naskenujte kód z jejich stránky identity.';

  @override
  String get scanOwnIdentityMissing =>
      'Chybí váš vlastní šifrovací klíč. Odhlaste se a znovu se přihlaste, poté skenujte znovu.';

  @override
  String get noLightningWalletFound =>
      'Nebyla nalezena žádná peněženka Lightning. Nainstalujte si jeden nebo zkopírujte adresu a vložte ji do peněženky.';

  @override
  String get settingsSectionAppearance => 'Vzhled';

  @override
  String get settingsSectionPrivacy => 'Soukromí a bezpečnost';

  @override
  String get settingsSectionPremium => 'Pojistné';

  @override
  String get settingsSectionHelp => 'Pomoc a právní';

  @override
  String get settingsSectionAdministration => 'Administrace';

  @override
  String get settingsSectionAccount => 'účet';

  @override
  String get settingsProtectTitle => 'Chraňte nastavení hlavním heslem';

  @override
  String get settingsProtectSubtitle =>
      'Pro přístup k nastavení vyžadovat heslo';

  @override
  String get chatLockSetPinSubtitle =>
      'Klepnutím nastavíte svůj vlastní PIN pro tento chat';

  @override
  String get premiumTileTitle => 'Získejte doživotní prémii';

  @override
  String get premiumActiveSubtitle => 'Premium je pro váš účet zapnuto';

  @override
  String get premiumPendingSubtitle =>
      'Čeká se, až administrátor zkontroluje snímek obrazovky';

  @override
  String get premiumHowItWorks => 'Jak funguje prémie';

  @override
  String get reportProblemTitle => 'Nahlásit problém';

  @override
  String get reportProblemSubtitle => 'Chyby, zneužití nebo spam';

  @override
  String get adminAccessTitle => 'Administrátorský přístup';

  @override
  String get adminAccessSubtitle => 'Panel otevřete zadáním kódu správce';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — vlastní kód, pouze tento chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount jednou pomocí vaší peněženky Lightning a poté odešlete snímek obrazovky';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Váš snímek obrazovky je uložen. Administrátor jej zkontroluje a pro váš účet v $window se zapne prémie.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Zaplaťte $amount pomocí $method nebo $wallet.\n2. Snímek obrazovky potvrzení platby.\n3. Odešlete jej z Odeslat doklad o platbě.\n4. Premium se zapne a zůstane zapnuté po celý život.\n\nCRYPT je vytvořen sólo vývojářem a toto je celá nabídka: jedna platba, žádné předplatné.';
  }

  @override
  String get reportIntro =>
      'Řekni nám, co se stalo. Pokud nahlašujete jinou osobu, přidejte její uživatelské jméno, abychom mohli jednat se správným účtem.';

  @override
  String get reportSent => 'Zpráva odeslána. Děkuju.';

  @override
  String get reportSendFailed => 'Hlášení se nepodařilo odeslat.';

  @override
  String get reportTypeLabel => 'Typ zprávy';

  @override
  String get reportCategoryBug => 'Chyba';

  @override
  String get reportCategoryAbuse => 'Zneužívání';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Jiné';

  @override
  String get reportUsernameLabel => 'jejich uživatelské jméno (volitelné)';

  @override
  String get reportUsernameHint => 'např. někdo_you_chcete_nahlášen';

  @override
  String get reportDetailsLabel => 'co se stalo?';

  @override
  String get reportScreenshotsLabel => 'Snímky obrazovky';

  @override
  String get reportAddScreenshot => 'Přidat snímek obrazovky';

  @override
  String get reportSendButton => 'Odeslat zprávu';

  @override
  String get reportPrivacyNote =>
      'Hlášení kontroluje administrátor. Snímky obrazovky jsou uloženy soukromě a jsou viditelné pouze pro moderátory.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount jednou, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Žádné předplatné a nic k obnovení. Zaplaťte pomocí $method, pošlete screenshot potvrzení a prémium se zapne v rámci $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT je postaven samostatným vývojářem. Prémiové je to, co jej udržuje bez reklam a aktivně se udržuje.';

  @override
  String get premiumStepPay => 'Plaťte peněženkou';

  @override
  String get premiumLightningAddressLabel => 'Blesková adresa';

  @override
  String get premiumOpenWallet => 'Otevřená peněženka';

  @override
  String get premiumCopyAddress => 'Zkopírujte adresu';

  @override
  String get premiumWorksWith =>
      'Funguje s Phoenix a jakoukoli jinou peněženkou Lightning.';

  @override
  String get premiumStepScreenshot => 'Pošlete svůj snímek obrazovky';

  @override
  String get premiumScreenshotHint =>
      'Udělejte snímek obrazovky potvrzení platby do své Lightning peněženky a přiložte jej níže.';

  @override
  String get premiumAttachScreenshot => 'Připojte snímek obrazovky';

  @override
  String get premiumReplaceScreenshot => 'Nahradit snímek obrazovky';

  @override
  String get premiumStepAmount => 'Potvrďte částku';

  @override
  String get premiumAmountLabel => 'Částka, kterou jste zaplatili (USD)';

  @override
  String get premiumNoteLabel => 'Poznámka (volitelné)';

  @override
  String get premiumSendProof => 'Pošlete můj důkaz';

  @override
  String get premiumAddressCopied => 'Adresa blesku zkopírována.';

  @override
  String get premiumAttachConfirmation =>
      'Připojte snímek obrazovky s potvrzením platby.';

  @override
  String get premiumSendProofFailed => 'Nepodařilo se odeslat doklad o platbě.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Minimálně $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktivace trvá $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Důkaz obdržen. Premium je zapnuto v rámci $window.';
  }

  @override
  String get premiumTableFeature => 'Funkce';

  @override
  String get premiumTableFree => 'Zdarma';

  @override
  String get premiumTablePremium => 'Pojistné';

  @override
  String get premiumTableEncrypted =>
      'Šifrované zasílání zpráv typu peer-to-peer';

  @override
  String get premiumTableMessagesStay => 'Zprávy zůstanou ve vašich zařízeních';

  @override
  String get premiumTableChatLocks => 'Chaty jsou uzamčeny vlastním PINem';

  @override
  String get premiumTableFingerprint =>
      'Odemkněte otiskem prstu nebo obličejem';

  @override
  String get premiumTablePrice => 'Cena';

  @override
  String get premiumTableAccess => 'Přístup';

  @override
  String get premiumTableIncluded => 'V ceně';

  @override
  String get premiumTableOneChat => '1 konverzace';

  @override
  String get premiumTableUnlimited => 'Neomezené';

  @override
  String get premiumTableNotIncluded => 'Není součástí dodávky';

  @override
  String get premiumTableFreeValue => 'Zdarma';

  @override
  String get premiumTableWhileFree => 'Zatímco aplikace je zdarma';

  @override
  String get premiumTableLifetime => 'Celý život';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Jedna platba $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Jedna platba $amount a prémie je vaše na celý život. Neexistuje žádné předplatné a nic k obnovení.';
  }

  @override
  String get settingsSaveFailed =>
      'Toto nastavení se nepodařilo uložit. Zkuste to znovu.';

  @override
  String get settingsLockFailed =>
      'Tento chat nelze uzamknout. Zkuste to znovu.';

  @override
  String get settingsUnlockFailed =>
      'Tento chat se nepodařilo odemknout. Zkuste to znovu.';

  @override
  String pinSetTitle(String chat) {
    return 'Nastavte PIN pro $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Potvrďte PIN pro $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Tento PIN otevře pouze $chat. Každý chat má svůj vlastní PIN, který si sami zvolíte. Pro aplikaci neexistuje jediný kód.';
  }

  @override
  String get pinMismatch => 'Kódy PIN se neshodovaly. Zámek není povolen.';

  @override
  String get biometricNotSetUp =>
      'Na tomto zařízení není nastaveno odemykání otiskem prstu ani obličejem.';

  @override
  String get biometricVerifyFailed =>
      'Na tomto zařízení se nepodařilo ověřit, že jste to vy.';

  @override
  String get lightningAddressCopied =>
      'Adresa blesku zkopírována. Vložte jej do peněženky a zaplatíte.';

  @override
  String get accountSuspended => 'Účet pozastaven';

  @override
  String get premiumLifetimeAccess => 'Doživotní prémiový přístup';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Zaplaťte $amount od $method na Lightning adresu výše.';
  }

  @override
  String get premiumActivationStep2 =>
      'Udělejte snímek obrazovky potvrzení platby a zašlete jej jako doklad o platbě.';

  @override
  String get pinFourDigits => 'Zadejte přesně 4 číslice.';

  @override
  String get scanOwnCode =>
      'To je váš vlastní kód. Naskenujte CRYPT kód někoho jiného a začněte s ním chatovat.';

  @override
  String get couldNotGenerateQrImage => 'QR obrázek se nepodařilo vygenerovat';

  @override
  String get conversationUpdateFailed =>
      'Aktualizace konverzace se nezdařila. Zkuste to znovu.';

  @override
  String get conversationCreationFailed =>
      'Vytvoření konverzace se nezdařilo. Zkuste to znovu.';

  @override
  String get accountSuspendedByAdmin => 'Tento účet byl pozastaven správcem.';

  @override
  String get conversationRequestFailedTitle => 'Připojení se nezdařilo';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Ve vašem účtu chybí uživatelské jméno. Odhlaste se a znovu se přihlaste a zkuste to znovu.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Chybí váš vlastní šifrovací klíč. Odhlaste se a znovu se přihlaste a zkuste to znovu.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Tento kód neodpovídá tomuto připojení. Znovu naskenujte kód ze stránky jejich identity.';

  @override
  String get conversationRequestFailedSignaling =>
      'Nelze se spojit se serverem a přijmout tento požadavek. Zkontrolujte připojení a zkuste to znovu.';

  @override
  String get premiumYourLightningWallet => 'svou Lightning peněženku';

  @override
  String get premiumActivationWindow => '24-48 hodin (kromě víkendů)';

  @override
  String get premiumLockLimitMessage =>
      'Váš bezplatný účet již zamyká jeden chat. Premium uzamkne každý chat, který máte, a umožní vám otevřít každý otiskem prstu nebo obličejem namísto kódu PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Zaplaťte $amount svou peněženkou';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Klepnutím zkopírujete adresu Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Odemknutí otiskem prstu je prémiová funkce. V každém případě vámi nastavený kód patří pouze do tohoto chatu.';

  @override
  String get thisChat => 'tento chat';

  @override
  String get directP2pEncrypted => 'Přímé P2P · end-to-end šifrováno';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Přímé P2P · zastaveno v kroku $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Přímý P2P · krok $step z $total';
  }

  @override
  String get handshakeStepIdentity => 'Identita';

  @override
  String get handshakeStepPeer => 'Partner';

  @override
  String get handshakeStepOffer => 'Nabídka';

  @override
  String get handshakeStepAnswer => 'Odpověď';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => 'Zabezpečte';

  @override
  String get traceIdentityReady => 'identita připravena';

  @override
  String get tracePeerReady => 'peer připojení připraveno';

  @override
  String get traceChannelOpen => 'DATOVÝ KANÁL OTEVŘEN';

  @override
  String traceOfferSent(String username) {
    return 'nabídka odeslána $username';
  }

  @override
  String get traceHandshakeFailed => 'handshake selhal, přestavba';

  @override
  String get traceOfferReceived => 'přijatá nabídka';

  @override
  String get traceAnswerSent => 'odpověď odeslána';

  @override
  String get traceAnswerApplying => 'odpověď byla přijata a aplikována';

  @override
  String get traceAnswerApplied => 'odpověď použita';

  @override
  String get traceCandidateReceived => 'přijatý kandidát';

  @override
  String get reportValidationTooShort => 'Popište problém alespoň 10 znaky.';

  @override
  String get reportValidationTooLong =>
      'Dodržujte prosím popis kratší než 4000 znaků.';

  @override
  String get reportValidationInvalidUsername =>
      'Toto uživatelské jméno obsahuje znaky, které nejsou povoleny.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Můžete připojit maximálně 4 snímky obrazovky.';

  @override
  String get reportValidationEmpty => 'Není co hlásit.';

  @override
  String get proofValidationEmpty => 'Není co předkládat.';

  @override
  String get proofValidationAmountMissing =>
      'Zadejte částku, kterou jste zaplatili.';

  @override
  String get proofValidationAmountBelowMin => 'Minimální platba je 5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Tato částka je příliš velká.';

  @override
  String get proofValidationAmountInvalid => 'Tato částka není platné číslo.';

  @override
  String get proofValidationMethodMissing => 'Vyberte, jak jste zaplatili.';

  @override
  String get proofValidationReferenceMissing =>
      'Zadejte referenci transakce z účtenky.';

  @override
  String get proofValidationReferenceTooLong => 'Ten odkaz je příliš dlouhý.';

  @override
  String get proofValidationNoteTooLong =>
      'Do poznámky prosím dodržte 500 znaků.';

  @override
  String get chatLockBiometricFailed =>
      'Tento chat je uzamčen otiskem prstu nebo obličejem a tato kontrola neprošla. Pokud se potřebujete dostat dovnitř bez něj, vypněte zámek v Nastavení.';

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

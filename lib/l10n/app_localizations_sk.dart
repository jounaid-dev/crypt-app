// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Zmluvné podmienky';

  @override
  String get settingsTermsAndConditions => 'Zmluvné podmienky';

  @override
  String get termsIntro =>
      'CRYPT je aplikácia v počiatočnom štádiu na priame spájanie ľudí na konverzácie. Zodpovedáte za správne používanie aplikácie a za bezpečné uchovanie poverení účtu.';

  @override
  String get termsConnectivity =>
      'CRYPT využíva online služby na pomoc zariadeniam pri objavovaní a vytváraní spojení. Dostupnosť a správanie pri pripojení sa môže meniť s vývojom aplikácie. Nespoliehajte sa, prosím, na CRYPT ako jediný spôsob komunikácie.';

  @override
  String get termsAgreement =>
      'Pokračovaním potvrdzujete, že ste si prečítali a súhlasíte s používaním CRYPT podľa týchto podmienok.';

  @override
  String get agreeTerms => 'Súhlasím s obchodnými podmienkami';

  @override
  String get agreeAndContinue => 'Súhlaste a pokračujte';

  @override
  String get beforeYouStart => 'Skôr ako začnete';

  @override
  String get connected => 'Pripojené';

  @override
  String get connectFirstThenChat => 'Najprv sa pripojte, potom chatujte';

  @override
  String get betaIntro =>
      'CRYPT je skorá beta verzia, takže zážitok sa môže v budúcich verziách zlepšiť.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT funguje ako vysielačka: na nadviazanie spojenia musia byť obaja ľudia online a mať otvorený CRYPT súčasne.';

  @override
  String get howToUseCrypt =>
      'Ako používať CRYPT:\n1. Naskenujte CRYPT QR kód druhej osoby.\n2. Obaja ľudia potrebujú CRYPT otvorený a online.\n3. Počkajte, kým CRYPT vytvorí P2P spojenie.\n4. Počkajte, kým nezmizne stav „Connecting...“ a nadviaže sa spojenie.\n5. Po pripojení môžete začať chatovať.';

  @override
  String get messageStorageExplanation =>
      'Vaše správy sú navrhnuté tak, aby sa prenášali priamo medzi pripojenými zariadeniami. CRYPT neukladá vaše chatové správy na našich serveroch. Server momentálne pomáha s pripojením a signalizáciou a história chatu sa na serveri neukladá. Ak je druhá osoba offline, aktuálne pripojenie P2P nie je možné vytvoriť.';

  @override
  String get settingsAndSupportExplanation =>
      'Navštívte Nastavenia a prispôsobte si svoj CRYPT zážitok. Ďalšie možnosti prispôsobenia budú k dispozícii čoskoro.\n\nChcete podporiť CRYPT? Možnosť darovania nájdete v Nastaveniach.';

  @override
  String get saving => 'Ukladá sa...';

  @override
  String get continueToCrypt => 'Pokračujte na CRYPT';

  @override
  String get showSplashScreen => 'Zobraziť úvodnú obrazovku';

  @override
  String get retry => 'Skúste to znova';

  @override
  String get connectionFailed => 'Pripojenie zlyhalo';

  @override
  String get connectionFailedDetails =>
      'Pripojenie zlyhalo. Na pripojenie musia byť obe zariadenia online s otvoreným CRYPT.';

  @override
  String get gallery => 'Galéria';

  @override
  String get alignQrCode => 'ZAROVNAŤ QR KÓD';

  @override
  String get scanFromGallery => 'SKENOVANIE Z GALÉRIE';

  @override
  String get couldNotScanImage => 'Nepodarilo sa naskenovať obrázok.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Nepodarilo sa zdieľať QR kód: $error';
  }

  @override
  String newContact(String username) {
    return 'Nový kontakt: $username';
  }

  @override
  String get publicEncryptionKeyMissing => 'Váš verejný šifrovací kľúč chýba.';

  @override
  String get contactEncryptionKeyMissing => 'Chýba šifrovací kľúč kontaktu.';

  @override
  String get localEncryptionKeyMissing => 'Chýba lokálny šifrovací kľúč.';

  @override
  String get noQrCodeFound => 'Na tomto obrázku sa nenašiel žiadny QR kód.';

  @override
  String get shareQrCode => 'Zdieľajte QR kód';

  @override
  String get welcome => 'Vitajte';

  @override
  String get login => 'Prihláste sa';

  @override
  String get signup => 'Zaregistrujte sa';

  @override
  String get settings => 'Nastavenia';

  @override
  String get chats => 'Chaty';

  @override
  String get typeMessage => 'Napíšte správu...';

  @override
  String get send => 'Odoslať';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Pripája sa...';

  @override
  String get connectingP2p => 'Pripája sa k P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P nie je pripravené.';

  @override
  String get searchLanguage => 'Jazyk vyhľadávania...';

  @override
  String get language => 'Jazyk';

  @override
  String get forceEscapeSignOutTitle => 'VYNUCOVAŤ ODHLÁSENIE?';

  @override
  String get forceEscapeSignOutContent =>
      'UPOZORNENIE: Všetky údaje zariadenia budú vymazané.';

  @override
  String get cancel => 'Zrušiť';

  @override
  String get wipeDevice => 'VYMAZAŤ ZARIADENIE';

  @override
  String get accountDestructionAlertTitle => 'VYMAZANIE ÚČTU';

  @override
  String get accountDestructionWarning =>
      'VAROVANIE: Dáta zariadenia a vzdialené správy budú vymazané.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITICKÉ: Nesprávne kódy zablokujú systém. Použite svoje heslo účtu alebo núdzový únik.';

  @override
  String verificationSecurityKey(String code) {
    return 'Bezpečnostný kľúč: $code';
  }

  @override
  String get copyDigitsHint => 'Skopírujte 5 číslic';

  @override
  String get codeMismatchNotice =>
      'Nezhoda kódu. Zadajte svoje hlavné heslo alebo počkajte 10 minút.';

  @override
  String get accountPasswordLabel => 'Heslo účtu';

  @override
  String get deleteEverythingPermanently => 'VYMAZAŤ VŠETKO';

  @override
  String get escapeAndPurgeDeviceData => 'Únik a vymazanie údajov';

  @override
  String get addContact => 'Pridať kontakt';

  @override
  String get addContactConfirmation => 'Pridať tento kontakt?';

  @override
  String get noMessagesYet => 'Zatiaľ žiadne správy';

  @override
  String get addNewContact => 'Nový kontakt';

  @override
  String get usernameLabel => 'Používateľské meno';

  @override
  String get nicknameOptionalLabel => 'Prezývka (voliteľné)';

  @override
  String get add => 'Pridať';

  @override
  String get usernameCannotBeEmpty => 'Vyžaduje sa používateľské meno';

  @override
  String contactAlreadyExists(String name) {
    return 'Kontakt \'$name\' už existuje.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Používateľ $name sa nenašiel. Zdieľané tajomstvo nie je k dispozícii.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Pridané $name!';
  }

  @override
  String get contacts => 'Kontakty';

  @override
  String get noContactsYet => 'Zatiaľ žiadne kontakty';

  @override
  String get securityLockoutActive => 'Bezpečnostné uzamknutie';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Príliš veľa pokusov. Uzamknuté na $minutes min.';
  }

  @override
  String get acknowledge => 'Priznať';

  @override
  String get accessBlocked => 'Prístup zablokovaný';

  @override
  String accessSuspended(int minutes) {
    return '5 neúspešných zápasov. Pozastavené na $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Odomknutie: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Počet zostávajúcich pokusov: $count';
  }

  @override
  String get secureKeyPasscode => 'Bezpečnostný prístupový kód';

  @override
  String get warningHardwareLockout =>
      'UPOZORNENIE: Ďalšie zlyhanie zablokuje zabezpečenie.';

  @override
  String get abort => 'Prerušiť';

  @override
  String get authenticate => 'Overiť';

  @override
  String get searchPipelinesHint => 'Hľadať zabezpečené pripojenia...';

  @override
  String get zeroPipelinesDiscovered => 'Nenašli sa žiadne spojenia.';

  @override
  String get processingDecryption => 'Dešifrovanie...';

  @override
  String get decrypting => 'Dešifrovanie...';

  @override
  String get decryptionError => '[Chyba dešifrovania]';

  @override
  String get cryptContainerSecure => 'ZABEZPEČENÝ KONTAJNER CRYPT';

  @override
  String get connectAnAccount => 'Pripojiť účet';

  @override
  String get username => 'Používateľské meno';

  @override
  String get password => 'heslo';

  @override
  String get enterMasterSecurityPassword => 'Zadajte svoje hlavné heslo';

  @override
  String get pleaseFillAllFields => 'Vyplňte všetky polia';

  @override
  String get wrongUsernameOrPassword =>
      'Nesprávne používateľské meno alebo heslo';

  @override
  String loginError(String error) {
    return 'Chyba pri prihlasovaní: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Žiadny účet? Zaregistrujte sa';

  @override
  String get myIdentity => 'Moja identita';

  @override
  String get scanToAddMe => 'Pridajte ma skenovaním';

  @override
  String get shareProfileLink => 'Zdieľať profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Pridajte si ma na CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Naskenujte QR kód';

  @override
  String get invalidCryptQrFormat => 'Neplatný kód CRYPT QR.';

  @override
  String get userScanned => 'Naskenované používateľom!';

  @override
  String addingUser(String username) {
    return 'Pridáva sa $username...';
  }

  @override
  String get defaultUser => 'Používateľ';

  @override
  String get createAccount => 'Vytvoriť účet';

  @override
  String get keepPasswordSecureHint =>
      'Udržujte to v bezpečí. Heslo nie je možné zmeniť.';

  @override
  String get pleaseFillInAllFields => 'Vyplňte všetky polia';

  @override
  String get usernameExceedsLimit => 'Užívateľské meno max: 20 znakov';

  @override
  String get invalidUsernameCharacters =>
      'Používajte iba písmená, čísla, _ alebo -.';

  @override
  String get weakPasswordNotice =>
      'Použite 8+ znakov, 1 číslo, 1 veľké písmeno.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Nepodarilo sa vygenerovať jedinečné používateľské meno.';

  @override
  String get accountCreated => 'Účet vytvorený';

  @override
  String yourUsernameIs(String username) {
    return 'Vaše používateľské meno:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Používateľské meno „$chosen“ je už použité.\n\nVaše používateľské meno:\n\n$assigned\n\nPonechajte si ho na prihlásenie.';
  }

  @override
  String get continueText => 'Pokračovať';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Vytvorenie identity zlyhalo: $error';
  }

  @override
  String get welcomeToCrypt => 'Vitajte v CRYPTE';

  @override
  String get signupDescription =>
      'Vytvorte si užívateľské meno a heslo na generovanie P2P kľúčov.';

  @override
  String get chooseAUsername => 'Vyberte si používateľské meno';

  @override
  String get usernameHelperText =>
      'Nepoužívajte svoje skutočné meno. Ak sa použije, pridá sa prípona.';

  @override
  String get masterAuthenticationRequired => 'Hlavné overenie';

  @override
  String get verify => 'Overiť';

  @override
  String get darkThemeMode => 'Tmavá téma';

  @override
  String get secureConversations => 'Zabezpečené konverzácie';

  @override
  String get noActiveConversations =>
      'Žiadne aktívne rozhovory. Spustite jeden, aby ste povolili zámky.';

  @override
  String get logout => 'Odhlásiť sa';

  @override
  String get wipeDeviceAndEscape => 'VYMAZAŤ ZARIADENIE';

  @override
  String get falsePassword => 'Nesprávne heslo';

  @override
  String accessSuspendedTimer(String time) {
    return 'Prístup pozastavený. Skúste to znova v $time.';
  }

  @override
  String get selectSecureLockMethod => 'Vyberte metódu uzamknutia';

  @override
  String get selectSecureLockDescription =>
      'Uzamknúť pomocou odtlačku prsta alebo 4-ciferného kódu PIN?';

  @override
  String get fourDigitPin => '4-ciferný PIN';

  @override
  String get fingerprintUnlock => 'Odtlačok prsta 🔓';

  @override
  String get supportSoloDeveloper => 'Podpora vývojára';

  @override
  String get supportIntro =>
      'Ahoj! 👋 Som sólový vývojár, ktorý tvrdo pracuje na CRYPTE. Nemám rozpočet ani firemné financovanie. Úplne sa spolieham na vašu úprimnosť a empatiu, aby som aplikáciu neustále zlepšoval a nezaručoval NAVŽDY ŽIADNE REKLAMY.';

  @override
  String get chooseSupportAmount =>
      'Vyberte si svoju cenu (podporu posunutím):';

  @override
  String get poorGang => 'Som chudák gang 🥀✌️';

  @override
  String get launchOfferMinimum => 'Spustiť minimálnu ponuku 🚀';

  @override
  String get buyMeCoffee => 'Kúp mi kávu ☕';

  @override
  String get superSupporter => 'Super podporovateľ 🔥';

  @override
  String get feature => 'Funkcia';

  @override
  String get freeTier => 'Voľná úroveň';

  @override
  String get premium => 'Premium';

  @override
  String get chatLocks => 'Zámky chatu';

  @override
  String get maxOneRoom => 'Max 1 izba';

  @override
  String get unlimited => 'Neobmedzené';

  @override
  String get biometrics => 'Biometria';

  @override
  String get disabled => '🚫 Zakázané';

  @override
  String supportWithSats(String amount) {
    return 'Podpora so satelitmi $amount (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ Ponuka platby BOLT12 • Klepnutím skopírujte';

  @override
  String get boltOfferCopied => 'Ponuka platby BOLT12 bola skopírovaná';

  @override
  String get tapToCopyBoltOffer => 'Klepnutím skopírujete ponuku platby BOLT12';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Jednoduché pokyny na odomknutie:';

  @override
  String unlockInstructions(String username) {
    return '1. Plaťte pomocou peňaženky Phoenix v systéme Android (minimálne 7 500 na odomknutie – viac sa vždy ocení).\n2. Urobte snímku obrazovky s potvrdením úspešnej transakcie.\n3. Pošlite túto snímku obrazovky e-mailom na adresu jounaidnadirmed@gmail.com a povedzte mi svoje jedinečné používateľské meno účtu: \'$username\', aby som vedel, kto zaplatil.\n4. Do poľa nižšie zadajte čokoľvek, čím svoju požiadavku uložíte do tohto zariadenia:';
  }

  @override
  String get supportRequestHint =>
      'Sem zadajte svoje meno alebo informácie o transakcii...';

  @override
  String get maybeLater => 'Možno neskôr';

  @override
  String get submitProof => 'Predložiť dôkaz';

  @override
  String get couldNotOpenWallet =>
      'Peňaženku sa nepodarilo otvoriť. Skopírujte nižšie uvedený kód.';

  @override
  String get proofSubmittedSnackbar =>
      'Predložený dôkaz. Manuálna kontrola: 24–48 hodín (okrem víkendov).';

  @override
  String get loadingChats => 'Načítavajú sa rozhovory...';

  @override
  String get noChatsYetTitle => 'Zatiaľ žiadne rozhovory';

  @override
  String get noChatsYetHint =>
      'Chat sa spustí, keď naskenujete CRYPT QR kód druhej osoby. Otvorte svoju stránku identity a zdieľajte tú svoju, aby ju mohli naskenovať.';

  @override
  String get scanQrToStartChat => 'Naskenujte QR kód';

  @override
  String get noChatsMatchSearch =>
      'Vášmu vyhľadávaniu nezodpovedajú žiadne rozhovory';

  @override
  String get noChatsMatchSearchHint =>
      'Skúste iné meno alebo zrušte vyhľadávanie, aby ste videli každý rozhovor.';

  @override
  String get requestSentTitle => 'Žiadosť odoslaná';

  @override
  String requestSentBody(String username) {
    return 'Vaša žiadosť bola doručená používateľovi $username. Počkajte, kým to prijmú.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chat sa otvorí hneď, ako to prijmú. Nechajte CRYPT na tomto zariadení otvorený, aby ste ho nezmeškali.';

  @override
  String get requestSentGotIt => 'Dobre';

  @override
  String get scanCouldNotReadCode =>
      'Tento kód sa nepodarilo prečítať. Naskenujte CRYPT QR kód.';

  @override
  String get scanMissingTheirIdentity =>
      'V tomto kóde chýba identita osoby. Naskenujte kód zo stránky ich identity.';

  @override
  String get scanOwnIdentityMissing =>
      'Chýba váš vlastný šifrovací kľúč. Odhláste sa a znova sa prihláste, potom skenujte znova.';

  @override
  String get noLightningWalletFound =>
      'Nenašla sa žiadna peňaženka Lightning. Nainštalujte si jeden alebo skopírujte adresu a vložte ju do peňaženky.';

  @override
  String get settingsSectionAppearance => 'Vzhľad';

  @override
  String get settingsSectionPrivacy => 'Súkromie a bezpečnosť';

  @override
  String get settingsSectionPremium => 'Premium';

  @override
  String get settingsSectionHelp => 'Pomoc a právne';

  @override
  String get settingsSectionAdministration => 'Administrácia';

  @override
  String get settingsSectionAccount => 'účtu';

  @override
  String get settingsProtectTitle => 'Chráňte nastavenia hlavným heslom';

  @override
  String get settingsProtectSubtitle =>
      'Na prístup k nastaveniam vyžadovať heslo';

  @override
  String get chatLockSetPinSubtitle =>
      'Klepnutím nastavíte svoj vlastný kód PIN pre tento rozhovor';

  @override
  String get premiumTileTitle => 'Získajte doživotnú prémiu';

  @override
  String get premiumActiveSubtitle => 'Premium je pre váš účet zapnuté';

  @override
  String get premiumPendingSubtitle =>
      'Čaká sa, kým správca skontroluje vašu snímku obrazovky';

  @override
  String get premiumHowItWorks => 'Ako funguje prémium';

  @override
  String get reportProblemTitle => 'Nahlásiť problém';

  @override
  String get reportProblemSubtitle => 'Chyby, zneužitie alebo spam';

  @override
  String get adminAccessTitle => 'Správcovský prístup';

  @override
  String get adminAccessSubtitle => 'Panel otvoríte zadaním kódu správcu';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — vlastný kód, iba tento chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount raz pomocou peňaženky Lightning a potom pošlite snímku obrazovky';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Vaša snímka obrazovky je vložená. Správca ju skontroluje a pre váš účet v $window sa zapne prémium.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Zaplaťte $amount pomocou $method alebo $wallet.\n2. Snímka obrazovky potvrdenia platby.\n3. Pošlite ho z Odoslať doklad o platbe.\n4. Premium sa zapne a zostane zapnuté po celý život.\n\nCRYPT je vytvorený samostatným vývojárom a toto je celá ponuka: jedna platba, žiadne predplatné.';
  }

  @override
  String get reportIntro =>
      'Povedz nám, čo sa stalo. Ak nahlasujete inú osobu, pridajte jej používateľské meno, aby sme mohli konať so správnym účtom.';

  @override
  String get reportSent => 'Správa bola odoslaná. dakujem.';

  @override
  String get reportSendFailed => 'Hlásenie sa nepodarilo odoslať.';

  @override
  String get reportTypeLabel => 'Typ správy';

  @override
  String get reportCategoryBug => 'Chyba';

  @override
  String get reportCategoryAbuse => 'Zneužívanie';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Iné';

  @override
  String get reportUsernameLabel => 'ich používateľské meno (voliteľné)';

  @override
  String get reportUsernameHint => 'napr. niekto_ktorý_chcete_nahlásil';

  @override
  String get reportDetailsLabel => 'čo sa stalo?';

  @override
  String get reportScreenshotsLabel => 'Snímky obrazovky';

  @override
  String get reportAddScreenshot => 'Pridať snímku obrazovky';

  @override
  String get reportSendButton => 'Odoslať správu';

  @override
  String get reportPrivacyNote =>
      'Hlásenia kontroluje správca. Snímky obrazovky sú uložené súkromne a sú viditeľné iba pre moderátorov.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount raz, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Žiadne predplatné a nič na obnovenie. Zaplaťte pomocou $method, pošlite snímku obrazovky potvrdenia a prémium sa zapne v rámci $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT je vytvorený samostatným vývojárom. Prémiové je to, čo ho udržuje bez reklám a aktívne udržiavané.';

  @override
  String get premiumStepPay => 'Plaťte peňaženkou';

  @override
  String get premiumLightningAddressLabel => 'Blesková adresa';

  @override
  String get premiumOpenWallet => 'Otvorená peňaženka';

  @override
  String get premiumCopyAddress => 'Kopírovať adresu';

  @override
  String get premiumWorksWith =>
      'Funguje s Phoenixom a akoukoľvek inou Lightning peňaženkou.';

  @override
  String get premiumStepScreenshot => 'Pošlite snímku obrazovky';

  @override
  String get premiumScreenshotHint =>
      'Urobte snímku obrazovky potvrdenia o platbe vo svojej peňaženke Lightning a priložte ju nižšie.';

  @override
  String get premiumAttachScreenshot => 'Pripojte snímku obrazovky';

  @override
  String get premiumReplaceScreenshot => 'Nahradiť snímku obrazovky';

  @override
  String get premiumStepAmount => 'Potvrďte sumu';

  @override
  String get premiumAmountLabel => 'Suma, ktorú ste zaplatili (USD)';

  @override
  String get premiumNoteLabel => 'Poznámka (voliteľné)';

  @override
  String get premiumSendProof => 'Pošli môj dôkaz';

  @override
  String get premiumAddressCopied => 'Adresa blesku bola skopírovaná.';

  @override
  String get premiumAttachConfirmation =>
      'Priložte snímku obrazovky potvrdenia o platbe.';

  @override
  String get premiumSendProofFailed => 'Nepodarilo sa odoslať doklad o platbe.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Minimálne $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktivácia trvá $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Prijatý dôkaz. Premium je zapnuté v rámci $window.';
  }

  @override
  String get premiumTableFeature => 'Funkcia';

  @override
  String get premiumTableFree => 'Zadarmo';

  @override
  String get premiumTablePremium => 'Premium';

  @override
  String get premiumTableEncrypted =>
      'Šifrované posielanie správ typu peer-to-peer';

  @override
  String get premiumTableMessagesStay =>
      'Správy zostávajú vo vašich zariadeniach';

  @override
  String get premiumTableChatLocks =>
      'Rozhovory sú uzamknuté pomocou vlastného kódu PIN';

  @override
  String get premiumTableFingerprint =>
      'Odomknite pomocou odtlačku prsta alebo tváre';

  @override
  String get premiumTablePrice => 'Cena';

  @override
  String get premiumTableAccess => 'Prístup';

  @override
  String get premiumTableIncluded => 'Zahrnuté';

  @override
  String get premiumTableOneChat => '1 konverzácia';

  @override
  String get premiumTableUnlimited => 'Neobmedzené';

  @override
  String get premiumTableNotIncluded => 'Nie je súčasťou dodávky';

  @override
  String get premiumTableFreeValue => 'Zadarmo';

  @override
  String get premiumTableWhileFree => 'Kým je aplikácia bezplatná';

  @override
  String get premiumTableLifetime => 'Celý život';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Jedna platba vo výške $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Jedna platba $amount a prémia je vaša na celý život. Neexistuje žiadne predplatné ani nič na obnovenie.';
  }

  @override
  String get settingsSaveFailed =>
      'Toto nastavenie sa nepodarilo uložiť. Skúste to znova.';

  @override
  String get settingsLockFailed =>
      'Tento čet sa nepodarilo uzamknúť. Skúste to znova.';

  @override
  String get settingsUnlockFailed =>
      'Tento čet sa nepodarilo odomknúť. Skúste to znova.';

  @override
  String pinSetTitle(String chat) {
    return 'Nastavte PIN pre $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Potvrďte PIN pre $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Tento PIN otvára iba $chat. Každý chat má svoj vlastný PIN, ktorý si zvolíte vy. Pre aplikáciu neexistuje jediný kód.';
  }

  @override
  String get pinMismatch => 'Kódy PIN sa nezhodujú. Zámok nie je povolený.';

  @override
  String get biometricNotSetUp =>
      'Na tomto zariadení nie je nastavené odomykanie odtlačkom prsta ani tvárou.';

  @override
  String get biometricVerifyFailed =>
      'Na tomto zariadení sa nepodarilo overiť, že ste to vy.';

  @override
  String get lightningAddressCopied =>
      'Adresa blesku bola skopírovaná. Zaplaťte ho vložením do peňaženky.';

  @override
  String get accountSuspended => 'Účet pozastavený';

  @override
  String get premiumLifetimeAccess => 'Doživotný prémiový prístup';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Zaplaťte $amount od $method na Lightning adresu vyššie.';
  }

  @override
  String get premiumActivationStep2 =>
      'Urobte snímku obrazovky potvrdenia o platbe a pošlite ju ako doklad o platbe.';

  @override
  String get pinFourDigits => 'Zadajte presne 4 číslice.';

  @override
  String get scanOwnCode =>
      'To je váš vlastný kód. Naskenujte CRYPT kód niekoho iného a začnite s ním chatovať.';

  @override
  String get couldNotGenerateQrImage => 'Nepodarilo sa vygenerovať QR obrázok';

  @override
  String get conversationUpdateFailed =>
      'Aktualizácia konverzácie zlyhala. Skúste to znova.';

  @override
  String get conversationCreationFailed =>
      'Vytvorenie konverzácie zlyhalo. Skúste to znova.';

  @override
  String get accountSuspendedByAdmin => 'Tento účet bol pozastavený správcom.';

  @override
  String get conversationRequestFailedTitle => 'Nepodarilo sa pripojiť';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Vo vašom účte chýba používateľské meno. Odhláste sa a znova sa prihláste, potom to skúste znova.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Chýba váš vlastný šifrovací kľúč. Odhláste sa a znova sa prihláste, potom to skúste znova.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Tento kód sa nezhoduje s týmto pripojením. Znova naskenujte kód zo stránky ich identity.';

  @override
  String get conversationRequestFailedSignaling =>
      'Nepodarilo sa spojiť so serverom a prijať túto požiadavku. Skontrolujte pripojenie a skúste to znova.';

  @override
  String get premiumYourLightningWallet => 'vašu Lightning peňaženku';

  @override
  String get premiumActivationWindow => '24-48 hodín (okrem víkendov)';

  @override
  String get premiumLockLimitMessage =>
      'Váš bezplatný účet už uzamkne jeden chat. Premium uzamkne každý chat, ktorý máte, a umožní vám každý z nich otvoriť pomocou odtlačku prsta alebo tváre namiesto kódu PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Zaplaťte $amount svojou peňaženkou';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Klepnutím skopírujete adresu Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Odomykanie odtlačkom prsta je prémiová funkcia. Tak či onak, kód, ktorý nastavíte, patrí iba do tohto jedného chatu.';

  @override
  String get thisChat => 'tento chat';

  @override
  String get directP2pEncrypted => 'Priame P2P · end-to-end šifrované';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Priame P2P · zastavené v kroku $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Priamy P2P · krok $step z $total';
  }

  @override
  String get handshakeStepIdentity => 'Identita';

  @override
  String get handshakeStepPeer => 'Partner';

  @override
  String get handshakeStepOffer => 'Ponuka';

  @override
  String get handshakeStepAnswer => 'Odpoveď';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => 'Zabezpečte';

  @override
  String get traceIdentityReady => 'identita pripravená';

  @override
  String get tracePeerReady => 'peer pripojenie pripravené';

  @override
  String get traceChannelOpen => 'DÁTOVÝ KANÁL OTVORENÝ';

  @override
  String traceOfferSent(String username) {
    return 'ponuka bola odoslaná na $username';
  }

  @override
  String get traceHandshakeFailed => 'podanie ruky zlyhalo, prestavba';

  @override
  String get traceOfferReceived => 'prijatá ponuka';

  @override
  String get traceAnswerSent => 'odpoveď odoslaná';

  @override
  String get traceAnswerApplying => 'odpoveď bola prijatá a aplikovaná';

  @override
  String get traceAnswerApplied => 'odpoveď bola použitá';

  @override
  String get traceCandidateReceived => 'prijatý kandidát';

  @override
  String get reportValidationTooShort => 'Opíšte problém aspoň 10 znakmi.';

  @override
  String get reportValidationTooLong =>
      'Prosím, ponechajte popis do 4 000 znakov.';

  @override
  String get reportValidationInvalidUsername =>
      'Toto používateľské meno obsahuje znaky, ktoré nie sú povolené.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Môžete pripojiť najviac 4 snímky obrazovky.';

  @override
  String get reportValidationEmpty => 'Niet čo nahlásiť.';

  @override
  String get proofValidationEmpty => 'Niet čo predložiť.';

  @override
  String get proofValidationAmountMissing =>
      'Zadajte sumu, ktorú ste zaplatili.';

  @override
  String get proofValidationAmountBelowMin => 'Minimálna platba je 5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Táto suma je príliš veľká.';

  @override
  String get proofValidationAmountInvalid => 'Táto suma nie je platné číslo.';

  @override
  String get proofValidationMethodMissing => 'Vyberte spôsob platby.';

  @override
  String get proofValidationReferenceMissing =>
      'Zadajte referenciu transakcie z potvrdenky.';

  @override
  String get proofValidationReferenceTooLong => 'Ten odkaz je príliš dlhý.';

  @override
  String get proofValidationNoteTooLong =>
      'Prosím, ponechajte poznámku do 500 znakov.';

  @override
  String get chatLockBiometricFailed =>
      'Tento čet je uzamknutý pomocou odomknutia odtlačkom prsta alebo tvárou a táto kontrola neprešla. Ak sa potrebujete dostať dnu bez neho, vypnite ho v Nastaveniach.';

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

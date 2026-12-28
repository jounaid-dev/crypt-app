// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Allmänna villkor';

  @override
  String get settingsTermsAndConditions => 'Allmänna villkor';

  @override
  String get termsIntro =>
      'CRYPT är en applikation i ett tidigt skede för att koppla samman människor direkt för konversationer. Du är ansvarig för att använda applikationen på rätt sätt och för att hålla dina kontouppgifter säkra.';

  @override
  String get termsConnectivity =>
      'CRYPT använder onlinetjänster för att hjälpa enheter att upptäcka och upprätta anslutningar. Tillgänglighet och anslutningsbeteende kan ändras när applikationen utvecklas. Vänligen lita inte på CRYPT som ditt enda kommunikationsmedel.';

  @override
  String get termsAgreement =>
      'Genom att fortsätta bekräftar du att du har läst och samtycker till att använda CRYPT under dessa villkor.';

  @override
  String get agreeTerms => 'Jag godkänner villkoren';

  @override
  String get agreeAndContinue => 'Håller med och fortsätt';

  @override
  String get beforeYouStart => 'Innan du börjar';

  @override
  String get connected => 'Ansluten';

  @override
  String get connectFirstThenChat => 'Anslut först och chatta sedan';

  @override
  String get betaIntro =>
      'CRYPT är en tidig betaversion, så upplevelsen kan förbättras i framtida versioner.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT fungerar som en walkie-talkie: båda personerna måste vara online och ha CRYPT öppet samtidigt för att upprätta anslutningen.';

  @override
  String get howToUseCrypt =>
      'Hur man använder CRYPT:\n1. Skanna den andra personens CRYPT QR-kod.\n2. Båda personerna behöver CRYPT öppen och online.\n3. Vänta medan CRYPT upprättar P2P-anslutningen.\n4. Vänta tills tillståndet \"Ansluter...\" försvinner och anslutningen upprättas.\n5. När du är ansluten kan du börja chatta.';

  @override
  String get messageStorageExplanation =>
      'Dina meddelanden är utformade för att färdas direkt mellan anslutna enheter. CRYPT lagrar inte dina chattmeddelanden på våra servrar. Servern hjälper för närvarande med anslutning och signalering, och chatthistoriken lagras inte på servern. Om den andra personen är offline kan den aktuella P2P-anslutningen inte upprättas.';

  @override
  String get settingsAndSupportExplanation =>
      'Besök Inställningar för att anpassa din CRYPT-upplevelse. Fler anpassningsalternativ kommer snart.\n\nVill du stödja CRYPT? Du hittar donationsalternativet i Inställningar.';

  @override
  String get saving => 'Sparar...';

  @override
  String get continueToCrypt => 'Fortsätt till CRYPT';

  @override
  String get showSplashScreen => 'Visa startskärm';

  @override
  String get retry => 'Försök igen';

  @override
  String get connectionFailed => 'Anslutning misslyckades';

  @override
  String get connectionFailedDetails =>
      'Anslutning misslyckades. Båda enheterna måste vara online med CRYPT öppen för att kunna ansluta.';

  @override
  String get gallery => 'Galleri';

  @override
  String get alignQrCode => 'JUSTERA QR-KODEN';

  @override
  String get scanFromGallery => 'SKANNA FRÅN GALLERI';

  @override
  String get couldNotScanImage => 'Kunde inte skanna bilden.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Kunde inte dela QR-koden: $error';
  }

  @override
  String newContact(String username) {
    return 'Ny kontakt: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Din offentliga krypteringsnyckel saknas.';

  @override
  String get contactEncryptionKeyMissing => 'Kontaktkrypteringsnyckel saknas.';

  @override
  String get localEncryptionKeyMissing => 'Lokal krypteringsnyckel saknas.';

  @override
  String get noQrCodeFound => 'Ingen QR-kod hittades i denna bild.';

  @override
  String get shareQrCode => 'Dela QR-kod';

  @override
  String get welcome => 'Välkommen';

  @override
  String get login => 'Logga in';

  @override
  String get signup => 'Registrera dig';

  @override
  String get settings => 'Inställningar';

  @override
  String get chats => 'Chattar';

  @override
  String get typeMessage => 'Skriv ett meddelande...';

  @override
  String get send => 'Skicka';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Ansluter...';

  @override
  String get connectingP2p => 'Ansluter till P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P inte redo.';

  @override
  String get searchLanguage => 'Sök språk...';

  @override
  String get language => 'Språk';

  @override
  String get forceEscapeSignOutTitle => 'TVINGA LOGGA UT?';

  @override
  String get forceEscapeSignOutContent =>
      'VARNING: All enhetsdata kommer att raderas.';

  @override
  String get cancel => 'Avbryt';

  @override
  String get wipeDevice => 'TORKA ENHET';

  @override
  String get accountDestructionAlertTitle => 'RADERING AV KONTO';

  @override
  String get accountDestructionWarning =>
      'VARNING: Enhetsdata och fjärrmeddelanden kommer att raderas.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITISKT: Fel koder låser systemet. Använd ditt kontolösenord eller Emergency Escape.';

  @override
  String verificationSecurityKey(String code) {
    return 'Säkerhetsnyckel: $code';
  }

  @override
  String get copyDigitsHint => 'Kopiera de 5 siffrorna';

  @override
  String get codeMismatchNotice =>
      'Koden matchar inte. Ange ditt huvudlösenord eller vänta 10 minuter.';

  @override
  String get accountPasswordLabel => 'Kontolösenord';

  @override
  String get deleteEverythingPermanently => 'RADERA ALLT';

  @override
  String get escapeAndPurgeDeviceData => 'Escape & radera data';

  @override
  String get addContact => 'Lägg till kontakt';

  @override
  String get addContactConfirmation => 'Vill du lägga till den här kontakten?';

  @override
  String get noMessagesYet => 'Inga meddelanden än';

  @override
  String get addNewContact => 'Ny kontakt';

  @override
  String get usernameLabel => 'Användarnamn';

  @override
  String get nicknameOptionalLabel => 'Smeknamn (valfritt)';

  @override
  String get add => 'Lägg till';

  @override
  String get usernameCannotBeEmpty => 'Användarnamn krävs';

  @override
  String contactAlreadyExists(String name) {
    return 'Kontakten \"$name\" finns redan.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Användaren \'$name\' hittades inte. Delad hemlighet är inte tillgänglig.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Lade till $name!';
  }

  @override
  String get contacts => 'Kontakter';

  @override
  String get noContactsYet => 'Inga kontakter än';

  @override
  String get securityLockoutActive => 'Säkerhetslåsning';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'För många försök. Låst i $minutes min.';
  }

  @override
  String get acknowledge => 'Bekräfta';

  @override
  String get accessBlocked => 'Åtkomst blockerad';

  @override
  String accessSuspended(int minutes) {
    return '5 misslyckade matcher. Avstängd i $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Lås upp: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Försök kvar: $count';
  }

  @override
  String get secureKeyPasscode => 'Säkerhetslösenord';

  @override
  String get warningHardwareLockout => 'VARNING: Nästa fel låser säkerheten.';

  @override
  String get abort => 'Avbryt';

  @override
  String get authenticate => 'Autentisera';

  @override
  String get searchPipelinesHint => 'Sök efter säkra anslutningar...';

  @override
  String get zeroPipelinesDiscovered => 'Inga anslutningar hittades.';

  @override
  String get processingDecryption => 'Dekrypterar...';

  @override
  String get decrypting => 'Dekrypterar...';

  @override
  String get decryptionError => '[Dekrypteringsfel]';

  @override
  String get cryptContainerSecure => 'CRYPT CONTAINER SÄKER';

  @override
  String get connectAnAccount => 'Anslut konto';

  @override
  String get username => 'Användarnamn';

  @override
  String get password => 'Lösenord';

  @override
  String get enterMasterSecurityPassword => 'Ange ditt huvudlösenord';

  @override
  String get pleaseFillAllFields => 'Fyll i alla fält';

  @override
  String get wrongUsernameOrPassword => 'Fel användarnamn eller lösenord';

  @override
  String loginError(String error) {
    return 'Inloggningsfel: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Inget konto? Anmäl dig';

  @override
  String get myIdentity => 'Min identitet';

  @override
  String get scanToAddMe => 'Skanna för att lägga till mig';

  @override
  String get shareProfileLink => 'Dela profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Lägg till mig på CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Skanna QR';

  @override
  String get invalidCryptQrFormat => 'Ogiltig CRYPT QR-kod.';

  @override
  String get userScanned => 'Användare skannad!';

  @override
  String addingUser(String username) {
    return 'Lägger till $username...';
  }

  @override
  String get defaultUser => 'Användare';

  @override
  String get createAccount => 'Skapa konto';

  @override
  String get keepPasswordSecureHint =>
      'Håll det säkert. Lösenordet kan inte ändras.';

  @override
  String get pleaseFillInAllFields => 'Fyll i alla fält';

  @override
  String get usernameExceedsLimit => 'Användarnamn max: 20 tecken';

  @override
  String get invalidUsernameCharacters =>
      'Använd endast bokstäver, siffror, _ eller -.';

  @override
  String get weakPasswordNotice => 'Använd 8+ tecken, 1 nummer, 1 versal.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Det gick inte att skapa ett unikt användarnamn.';

  @override
  String get accountCreated => 'Konto skapat';

  @override
  String yourUsernameIs(String username) {
    return 'Ditt användarnamn:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Användarnamnet \'$chosen\' har tagits.\n\nDitt användarnamn:\n\n$assigned\n\nSpara den för inloggning.';
  }

  @override
  String get continueText => 'Fortsätt';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Identitetsskapandet misslyckades: $error';
  }

  @override
  String get welcomeToCrypt => 'Välkommen till CRYPT';

  @override
  String get signupDescription =>
      'Skapa ett användarnamn och lösenord för att generera P2P-nycklar.';

  @override
  String get chooseAUsername => 'Välj ett användarnamn';

  @override
  String get usernameHelperText =>
      'Använd inte ditt riktiga namn. Ett suffix läggs till om det tas.';

  @override
  String get masterAuthenticationRequired => 'Masterautentisering';

  @override
  String get verify => 'Verifiera';

  @override
  String get darkThemeMode => 'mörkt tema';

  @override
  String get secureConversations => 'Säkra konversationer';

  @override
  String get noActiveConversations =>
      'Inga aktiva chattar. Starta en för att aktivera lås.';

  @override
  String get logout => 'Logga ut';

  @override
  String get wipeDeviceAndEscape => 'TORKA ENHET';

  @override
  String get falsePassword => 'Fel lösenord';

  @override
  String accessSuspendedTimer(String time) {
    return 'Åtkomst avstängd. Försök igen i $time.';
  }

  @override
  String get selectSecureLockMethod => 'Välj Låsmetod';

  @override
  String get selectSecureLockDescription =>
      'Låsa med fingeravtryck eller 4-siffrig PIN-kod?';

  @override
  String get fourDigitPin => '4-siffrig PIN-kod';

  @override
  String get fingerprintUnlock => 'Fingeravtryck 🔓';

  @override
  String get supportSoloDeveloper => 'Supportutvecklare';

  @override
  String get supportIntro =>
      'Hej! 👋 Jag är en solo-utvecklare som arbetar hårt med CRYPT. Jag har ingen budget eller företagsfinansiering. Jag litar helt och hållet på din ärlighet och empati för att fortsätta förbättra appen och garantera INGA ANNONSER FÖR ALLTID.';

  @override
  String get chooseSupportAmount => 'Välj ditt pris (skjut för att stödja):';

  @override
  String get poorGang => 'Jag är ett stackars gäng 🥀✌️';

  @override
  String get launchOfferMinimum => 'Minsta lanseringserbjudande 🚀';

  @override
  String get buyMeCoffee => 'Köp mig en kaffe ☕';

  @override
  String get superSupporter => 'Supersupporter 🔥';

  @override
  String get feature => 'Funktion';

  @override
  String get freeTier => 'Gratis nivå';

  @override
  String get premium => 'Premie';

  @override
  String get chatLocks => 'Chattlås';

  @override
  String get maxOneRoom => 'Max 1 rum';

  @override
  String get unlimited => 'Obegränsad';

  @override
  String get biometrics => 'Biometri';

  @override
  String get disabled => '🚫 Inaktiverad';

  @override
  String supportWithSats(String amount) {
    return 'Support med $amount sats (Phoenix)';
  }

  @override
  String get boltOffer =>
      '⚡ BOLT12 betalningserbjudande • Tryck för att kopiera';

  @override
  String get boltOfferCopied => 'BOLT12 betalningserbjudande kopierat';

  @override
  String get tapToCopyBoltOffer =>
      'Tryck för att kopiera BOLT12 betalningserbjudande';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Enkla instruktioner för att låsa upp:';

  @override
  String unlockInstructions(String username) {
    return '1. Betala med Phoenix Wallet på Android (minst 7 500 för att låsa upp – mer uppskattas alltid).\n2. Ta en skärmdump av skärmen för bekräftelse av transaktionen.\n3. E-posta den skärmdumpen till jounaidnadirmed@gmail.com och berätta ditt unika kontoanvändarnamn: \'$username\' så att jag vet vem som betalade.\n4. Skriv vad som helst i rutan nedan för att spara din begäran på den här enheten:';
  }

  @override
  String get supportRequestHint =>
      'Skriv ditt namn eller transaktionsinformation här...';

  @override
  String get maybeLater => 'Kanske senare';

  @override
  String get submitProof => 'Skicka in bevis';

  @override
  String get couldNotOpenWallet =>
      'Det gick inte att öppna plånboken. Kopiera koden nedan.';

  @override
  String get proofSubmittedSnackbar =>
      'Bevis inlämnat. Manuell granskning: 24–48 timmar (exklusive helger).';

  @override
  String get loadingChats => 'Laddar chattar...';

  @override
  String get noChatsYetTitle => 'Inga chattar än';

  @override
  String get noChatsYetHint =>
      'En chatt startar när du skannar den andra personens CRYPT QR-kod. Öppna din identitetssida för att dela din så att de kan skanna den.';

  @override
  String get scanQrToStartChat => 'Skanna en QR-kod';

  @override
  String get noChatsMatchSearch => 'Inga chattar matchar din sökning';

  @override
  String get noChatsMatchSearchHint =>
      'Prova ett annat namn eller rensa sökningen för att se varje chatt.';

  @override
  String get requestSentTitle => 'Begäran har skickats';

  @override
  String requestSentBody(String username) {
    return 'Din förfrågan gick till $username. Vänta medan de accepterar det.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chatten öppnas så fort de accepterar. Håll CRYPT öppet på den här enheten så att du inte missar det.';

  @override
  String get requestSentGotIt => 'Jag förstår';

  @override
  String get scanCouldNotReadCode =>
      'Den koden kunde inte läsas. Skanna en CRYPT QR-kod.';

  @override
  String get scanMissingTheirIdentity =>
      'Den koden saknar personens identitet. Skanna koden från deras identitetssida.';

  @override
  String get scanOwnIdentityMissing =>
      'Din egen krypteringsnyckel saknas. Logga ut och in igen, skanna sedan igen.';

  @override
  String get noLightningWalletFound =>
      'Ingen Lightning-plånbok hittades. Installera en eller kopiera adressen och klistra in den i en plånbok.';

  @override
  String get settingsSectionAppearance => 'Utseende';

  @override
  String get settingsSectionPrivacy => 'Sekretess och säkerhet';

  @override
  String get settingsSectionPremium => 'Premie';

  @override
  String get settingsSectionHelp => 'Hjälp och lagligt';

  @override
  String get settingsSectionAdministration => 'Administration';

  @override
  String get settingsSectionAccount => 'konto';

  @override
  String get settingsProtectTitle => 'Skydda inställningar med huvudlösenord';

  @override
  String get settingsProtectSubtitle =>
      'Kräv lösenord för att komma åt inställningarna';

  @override
  String get chatLockSetPinSubtitle =>
      'Tryck för att ställa in din egen PIN-kod för den här chatten';

  @override
  String get premiumTileTitle => 'Få Lifetime Premium';

  @override
  String get premiumActiveSubtitle => 'Premium är på för ditt konto';

  @override
  String get premiumPendingSubtitle =>
      'Väntar på att en administratör ska granska din skärmdump';

  @override
  String get premiumHowItWorks => 'Hur premium fungerar';

  @override
  String get reportProblemTitle => 'Rapportera ett problem';

  @override
  String get reportProblemSubtitle => 'Buggar, missbruk eller spam';

  @override
  String get adminAccessTitle => 'Adminåtkomst';

  @override
  String get adminAccessSubtitle =>
      'Ange din administratörskod för att öppna panelen';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — egen kod, endast denna chatt';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount en gång med din Lightning-plånbok, skicka sedan en skärmdump';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Din skärmdump är in. En administratör kontrollerar den och premium aktiveras för ditt konto inom $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Betala $amount med $method eller $wallet.\n2. Skärmdump betalningsbekräftelsen.\n3. Skicka den från Skicka in betalningsbevis.\n4. Premium slås på och förblir på hela livet.\n\nCRYPT är byggt av en solo-utvecklare, och detta är hela erbjudandet: en betalning, ingen prenumeration.';
  }

  @override
  String get reportIntro =>
      'Berätta vad som hände. Om du rapporterar en annan person, lägg till deras användarnamn så att vi kan agera på rätt konto.';

  @override
  String get reportSent => 'Rapport skickad. Tack.';

  @override
  String get reportSendFailed => 'Det gick inte att skicka rapporten.';

  @override
  String get reportTypeLabel => 'Typ av rapport';

  @override
  String get reportCategoryBug => 'Bugga';

  @override
  String get reportCategoryAbuse => 'Missbruk';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Annat';

  @override
  String get reportUsernameLabel => 'Deras användarnamn (valfritt)';

  @override
  String get reportUsernameHint => 't.ex. någon_du_vill_rapporteras';

  @override
  String get reportDetailsLabel => 'Vad hände?';

  @override
  String get reportScreenshotsLabel => 'Skärmdumpar';

  @override
  String get reportAddScreenshot => 'Lägg till skärmdump';

  @override
  String get reportSendButton => 'Skicka rapport';

  @override
  String get reportPrivacyNote =>
      'Rapporter granskas av en administratör. Skärmdumpar lagras privat och är endast synliga för moderatorer.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount en gång, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Inget abonnemang och inget att förnya. Betala med $method, skicka en skärmdump av bekräftelsen och premium slås på inom $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT är byggt av en solo-utvecklare. Premium är det som håller den annonsfri och aktivt underhållen.';

  @override
  String get premiumStepPay => 'Betala med din plånbok';

  @override
  String get premiumLightningAddressLabel => 'Blixtadress';

  @override
  String get premiumOpenWallet => 'Öppna plånboken';

  @override
  String get premiumCopyAddress => 'Kopiera adress';

  @override
  String get premiumWorksWith =>
      'Fungerar med Phoenix och alla andra Lightning-plånböcker.';

  @override
  String get premiumStepScreenshot => 'Skicka din skärmdump';

  @override
  String get premiumScreenshotHint =>
      'Ta en skärmdump av betalningsbekräftelsen i din Lightning-plånbok och bifoga den nedan.';

  @override
  String get premiumAttachScreenshot => 'Bifoga skärmdump';

  @override
  String get premiumReplaceScreenshot => 'Byt ut skärmdump';

  @override
  String get premiumStepAmount => 'Bekräfta beloppet';

  @override
  String get premiumAmountLabel => 'Belopp du betalade (USD)';

  @override
  String get premiumNoteLabel => 'Obs (valfritt)';

  @override
  String get premiumSendProof => 'Skicka mitt bevis';

  @override
  String get premiumAddressCopied => 'Lightning-adressen har kopierats.';

  @override
  String get premiumAttachConfirmation =>
      'Bifoga en skärmdump av din betalningsbekräftelse.';

  @override
  String get premiumSendProofFailed => 'Kunde inte skicka betalningsbeviset.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Minsta $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktiveringen tar $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Bevis mottaget. Premium är påslaget inom $window.';
  }

  @override
  String get premiumTableFeature => 'Funktion';

  @override
  String get premiumTableFree => 'Gratis';

  @override
  String get premiumTablePremium => 'Premie';

  @override
  String get premiumTableEncrypted => 'Krypterad peer-to-peer-meddelanden';

  @override
  String get premiumTableMessagesStay =>
      'Meddelanden finns kvar på dina enheter';

  @override
  String get premiumTableChatLocks => 'Chattar låsta med din egen PIN-kod';

  @override
  String get premiumTableFingerprint =>
      'Lås upp med fingeravtryck eller ansikte';

  @override
  String get premiumTablePrice => 'Pris';

  @override
  String get premiumTableAccess => 'Tillgång';

  @override
  String get premiumTableIncluded => 'Ingår';

  @override
  String get premiumTableOneChat => '1 chatt';

  @override
  String get premiumTableUnlimited => 'Obegränsad';

  @override
  String get premiumTableNotIncluded => 'Ingår ej';

  @override
  String get premiumTableFreeValue => 'Gratis';

  @override
  String get premiumTableWhileFree => 'Medan appen är gratis';

  @override
  String get premiumTableLifetime => 'Livstid';

  @override
  String premiumTableOnePayment(String amount) {
    return 'En betalning på $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'En betalning på $amount och premium är din hela livet. Det finns inget abonnemang och inget att förnya.';
  }

  @override
  String get settingsSaveFailed =>
      'Det gick inte att spara den inställningen. Försök igen.';

  @override
  String get settingsLockFailed =>
      'Det gick inte att låsa den här chatten. Försök igen.';

  @override
  String get settingsUnlockFailed =>
      'Det gick inte att låsa upp den här chatten. Försök igen.';

  @override
  String pinSetTitle(String chat) {
    return 'Ställ in en PIN-kod för $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Bekräfta PIN-koden för $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Denna PIN-kod öppnar endast $chat. Varje chatt har sin egen PIN-kod, vald av dig. Det finns ingen enskild kod för appen.';
  }

  @override
  String get pinMismatch => 'PIN-koderna matchade inte. Lås inte aktiverat.';

  @override
  String get biometricNotSetUp =>
      'Inget fingeravtryck eller ansiktsupplåsning har konfigurerats på den här enheten.';

  @override
  String get biometricVerifyFailed =>
      'Det gick inte att verifiera att det är du på den här enheten.';

  @override
  String get lightningAddressCopied =>
      'Lightning-adressen har kopierats. Klistra in den i en plånbok för att betala.';

  @override
  String get accountSuspended => 'Kontot har stängts av';

  @override
  String get premiumLifetimeAccess => 'Livstid Premium Access';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Betala $amount från $method till Lightning-adressen ovan.';
  }

  @override
  String get premiumActivationStep2 =>
      'Ta en skärmdump av betalningsbekräftelsen och skicka in den som ditt betalningsbevis.';

  @override
  String get pinFourDigits => 'Ange exakt fyra siffror.';

  @override
  String get scanOwnCode =>
      'Det är din egen kod. Skanna någon annans CRYPT-kod för att starta en chatt med dem.';

  @override
  String get couldNotGenerateQrImage => 'Kunde inte generera QR-bild';

  @override
  String get conversationUpdateFailed =>
      'Konversationsuppdateringen misslyckades. Försök igen.';

  @override
  String get conversationCreationFailed =>
      'Det gick inte att skapa konversation. Försök igen.';

  @override
  String get accountSuspendedByAdmin =>
      'Detta konto har stängts av av en administratör.';

  @override
  String get conversationRequestFailedTitle => 'Kunde inte ansluta';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Ditt konto saknar ett användarnamn. Logga ut och in igen och försök sedan igen.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Din egen krypteringsnyckel saknas. Logga ut och in igen och försök sedan igen.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Den koden matchar inte den här anslutningen. Skanna koden från deras identitetssida igen.';

  @override
  String get conversationRequestFailedSignaling =>
      'Kunde inte nå servern för att acceptera denna begäran. Kontrollera din anslutning och försök igen.';

  @override
  String get premiumYourLightningWallet => 'din Lightning-plånbok';

  @override
  String get premiumActivationWindow => '24-48 timmar (exklusive helger)';

  @override
  String get premiumLockLimitMessage =>
      'Ditt gratiskonto låser redan en chatt. Premium låser varje chatt du har och låter var och en öppnas med ditt fingeravtryck eller ansikte istället för en PIN-kod.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Betala $amount med din plånbok';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Tryck för att kopiera Lightning-adressen';

  @override
  String get fingerprintPremiumNote =>
      'Fingeravtrycksupplåsning är en premiumfunktion. Hur som helst, koden du ställer in tillhör bara den här chatten.';

  @override
  String get thisChat => 'denna chatt';

  @override
  String get directP2pEncrypted => 'Direkt P2P · end-to-end krypterad';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Direkt P2P · stoppade vid steg $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Direkt P2P · steg $step av $total';
  }

  @override
  String get handshakeStepIdentity => 'Identitet';

  @override
  String get handshakeStepPeer => 'Peer';

  @override
  String get handshakeStepOffer => 'Erbjudande';

  @override
  String get handshakeStepAnswer => 'Svara';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => 'Säker';

  @override
  String get traceIdentityReady => 'identitet redo';

  @override
  String get tracePeerReady => 'peer-anslutning redo';

  @override
  String get traceChannelOpen => 'DATAKANAL ÖPPEN';

  @override
  String traceOfferSent(String username) {
    return 'erbjudande skickat till $username';
  }

  @override
  String get traceHandshakeFailed => 'handslag misslyckades, återuppbyggnad';

  @override
  String get traceOfferReceived => 'erbjudande mottagits';

  @override
  String get traceAnswerSent => 'svar skickat';

  @override
  String get traceAnswerApplying => 'svar mottagna och tillämpas';

  @override
  String get traceAnswerApplied => 'svar tillämpas';

  @override
  String get traceCandidateReceived => 'kandidat fått';

  @override
  String get reportValidationTooShort =>
      'Beskriv problemet med minst 10 tecken.';

  @override
  String get reportValidationTooLong =>
      'Behåll beskrivningen under 4000 tecken.';

  @override
  String get reportValidationInvalidUsername =>
      'Det användarnamnet innehåller tecken som inte är tillåtna.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Du kan bifoga högst fyra skärmdumpar.';

  @override
  String get reportValidationEmpty => 'Inget att rapportera.';

  @override
  String get proofValidationEmpty => 'Inget att lämna in.';

  @override
  String get proofValidationAmountMissing => 'Ange det belopp du betalat.';

  @override
  String get proofValidationAmountBelowMin => 'Minsta betalning är \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Det beloppet är för stort.';

  @override
  String get proofValidationAmountInvalid =>
      'Det beloppet är inte ett giltigt nummer.';

  @override
  String get proofValidationMethodMissing => 'Välj hur du betalade.';

  @override
  String get proofValidationReferenceMissing =>
      'Ange transaktionsreferensen från ditt kvitto.';

  @override
  String get proofValidationReferenceTooLong => 'Den referensen är för lång.';

  @override
  String get proofValidationNoteTooLong =>
      'Behåll anteckningen under 500 tecken.';

  @override
  String get chatLockBiometricFailed =>
      'Den här chatten är låst med ditt fingeravtryck eller ansiktslås, och den kontrollen klarade inte. Stäng av låset i Inställningar om du behöver komma in utan det.';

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

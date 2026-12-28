// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Algemene voorwaarden';

  @override
  String get settingsTermsAndConditions => 'Algemene voorwaarden';

  @override
  String get termsIntro =>
      'CRYPT is een toepassing in een vroeg stadium om mensen rechtstreeks met elkaar in contact te brengen voor gesprekken. U bent verantwoordelijk voor het juiste gebruik van de applicatie en voor het veilig houden van uw accountgegevens.';

  @override
  String get termsConnectivity =>
      'CRYPT maakt gebruik van onlinediensten om apparaten te helpen verbindingen te ontdekken en tot stand te brengen. Beschikbaarheid en verbindingsgedrag kunnen veranderen naarmate de applicatie zich ontwikkelt. Vertrouw alstublieft niet op CRYPT als uw enige communicatiemiddel.';

  @override
  String get termsAgreement =>
      'Door verder te gaan, bevestigt u dat u CRYPT onder deze voorwaarden heeft gelezen en ermee akkoord gaat deze te gebruiken.';

  @override
  String get agreeTerms => 'Ik ga akkoord met de Algemene Voorwaarden';

  @override
  String get agreeAndContinue => 'Akkoord en doorgaan';

  @override
  String get beforeYouStart => 'Voordat u begint';

  @override
  String get connected => 'Aangesloten';

  @override
  String get connectFirstThenChat => 'Maak eerst verbinding en chat dan';

  @override
  String get betaIntro =>
      'CRYPT is een vroege bètaversie, dus de ervaring kan in toekomstige versies verbeteren.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT werkt als een walkietalkie: beide mensen moeten tegelijkertijd online zijn en CRYPT open hebben om de verbinding tot stand te brengen.';

  @override
  String get howToUseCrypt =>
      'CRYPT gebruiken:\n1. Scan de CRYPT QR-code van de andere persoon.\n2. Beide mensen hebben CRYPT open en online nodig.\n3. Wacht terwijl CRYPT de P2P-verbinding tot stand brengt.\n4. Wacht tot de status \'Verbinden...\' verdwijnt en de verbinding tot stand is gebracht.\n5. Eenmaal verbonden, kunt u beginnen met chatten.';

  @override
  String get messageStorageExplanation =>
      'Uw berichten zijn ontworpen om rechtstreeks tussen verbonden apparaten te reizen. CRYPT bewaart uw chatberichten niet op onze servers. De server helpt momenteel bij de verbinding en signalering, en de chatgeschiedenis wordt niet op de server opgeslagen. Als de andere persoon offline is, kan de huidige P2P-verbinding niet tot stand worden gebracht.';

  @override
  String get settingsAndSupportExplanation =>
      'Ga naar Instellingen om uw CRYPT-ervaring aan te passen. Er komen binnenkort meer aanpassingsmogelijkheden.\n\nCRYPT steunen? Je vindt de donatieoptie in Instellingen.';

  @override
  String get saving => 'Besparing...';

  @override
  String get continueToCrypt => 'Ga verder naar CRYPT';

  @override
  String get showSplashScreen => 'Laat het splash-scherm zien';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get connectionFailed => 'Verbinding mislukt';

  @override
  String get connectionFailedDetails =>
      'Verbinding mislukt. Beide apparaten moeten online zijn en CRYPT open om verbinding te kunnen maken.';

  @override
  String get gallery => 'Galerij';

  @override
  String get alignQrCode => 'LIJN QR-CODE UIT';

  @override
  String get scanFromGallery => 'SCANNEN UIT GALERIJ';

  @override
  String get couldNotScanImage => 'Kan afbeelding niet scannen.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Kan QR-code niet delen: $error';
  }

  @override
  String newContact(String username) {
    return 'Nieuw contact: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Uw openbare coderingssleutel ontbreekt.';

  @override
  String get contactEncryptionKeyMissing =>
      'De contactversleutelingssleutel ontbreekt.';

  @override
  String get localEncryptionKeyMissing => 'Lokale coderingssleutel ontbreekt.';

  @override
  String get noQrCodeFound => 'Er is geen QR-code gevonden in deze afbeelding.';

  @override
  String get shareQrCode => 'Deel QR-code';

  @override
  String get welcome => 'Welkom';

  @override
  String get login => 'Inloggen';

  @override
  String get signup => 'Registreren';

  @override
  String get settings => 'Instellingen';

  @override
  String get chats => 'Chats';

  @override
  String get typeMessage => 'Typ een bericht...';

  @override
  String get send => 'Verzenden';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Verbinden...';

  @override
  String get connectingP2p => 'Verbinden met P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P niet gereed.';

  @override
  String get searchLanguage => 'Taal zoeken...';

  @override
  String get language => 'Taal';

  @override
  String get forceEscapeSignOutTitle => 'NOOD-AFMELDING FORCEREN?';

  @override
  String get forceEscapeSignOutContent =>
      'WAARSCHUWING: Alle apparaatgegevens worden gewist.';

  @override
  String get cancel => 'Annuleren';

  @override
  String get wipeDevice => 'APPARAAT WISSEN';

  @override
  String get accountDestructionAlertTitle => 'ACCOUNTVERWIJDERING';

  @override
  String get accountDestructionWarning =>
      'WAARSCHUWING: Apparaatgegevens en berichten op afstand worden gewist.';

  @override
  String get accountDestructionCriticalNotice =>
      'CRUCIAAL: Verkeerde codes vergrendelen het systeem. Gebruik uw Accountwachtwoord of Nooduitgang.';

  @override
  String verificationSecurityKey(String code) {
    return 'Beveiligingssleutel: $code';
  }

  @override
  String get copyDigitsHint => 'Kopieer de 5 cijfers';

  @override
  String get codeMismatchNotice =>
      'Code komt niet overeen. Voer uw Masterwachtwoord in of wacht 10 minuten.';

  @override
  String get accountPasswordLabel => 'Accountwachtwoord';

  @override
  String get deleteEverythingPermanently => 'ALLES VERWIJDEREN';

  @override
  String get escapeAndPurgeDeviceData => 'Ontsnappen & Gegevens Wissen';

  @override
  String get addContact => 'Contact toevoegen';

  @override
  String get addContactConfirmation => 'Dit contact toevoegen?';

  @override
  String get noMessagesYet => 'Nog geen berichten';

  @override
  String get addNewContact => 'Nieuw contact';

  @override
  String get usernameLabel => 'Gebruikersnaam';

  @override
  String get nicknameOptionalLabel => 'Bijnaam (optioneel)';

  @override
  String get add => 'Toevoegen';

  @override
  String get usernameCannotBeEmpty => 'Gebruikersnaam vereist';

  @override
  String contactAlreadyExists(String name) {
    return 'Contact \'$name\' bestaat al.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Gebruiker \'$name\' niet gevonden. Gedeeld geheim niet beschikbaar.';
  }

  @override
  String successfullyAddedContact(String name) {
    return '$name toegevoegd!';
  }

  @override
  String get contacts => 'Contacten';

  @override
  String get noContactsYet => 'Nog geen contacten';

  @override
  String get securityLockoutActive => 'Beveiligingsvergrendeling';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Te veel pogingen. Vergrendeld voor $minutes min.';
  }

  @override
  String get acknowledge => 'Bevestigen';

  @override
  String get accessBlocked => 'Toegang geblokkeerd';

  @override
  String accessSuspended(int minutes) {
    return '5 mislukte pogingen. Opgeschort voor $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Ontgrendelen: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Pogingen over: $count';
  }

  @override
  String get secureKeyPasscode => 'Beveiligingscode';

  @override
  String get warningHardwareLockout =>
      'WAARSCHUWING: Volgende fout vergrendelt de beveiliging.';

  @override
  String get abort => 'Afbreken';

  @override
  String get authenticate => 'Verifiëren';

  @override
  String get searchPipelinesHint => 'Beveiligde verbindingen zoeken...';

  @override
  String get zeroPipelinesDiscovered => 'Geen verbindingen gevonden.';

  @override
  String get processingDecryption => 'Ontsleutelen...';

  @override
  String get decrypting => 'Ontsleutelen...';

  @override
  String get decryptionError => '[Ontsleutelfout]';

  @override
  String get cryptContainerSecure => 'CRYPT-CONTAINER BEVEILIGD';

  @override
  String get connectAnAccount => 'Account koppelen';

  @override
  String get username => 'Gebruikersnaam';

  @override
  String get password => 'Wachtwoord';

  @override
  String get enterMasterSecurityPassword => 'Voer uw Masterwachtwoord in';

  @override
  String get pleaseFillAllFields => 'Vul alle velden in';

  @override
  String get wrongUsernameOrPassword => 'Onjuiste gebruikersnaam of wachtwoord';

  @override
  String loginError(String error) {
    return 'Inlogfout: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Geen account? Registreren';

  @override
  String get myIdentity => 'Mijn identiteit';

  @override
  String get scanToAddMe => 'Scan om mij toe te voegen';

  @override
  String get shareProfileLink => 'Profiel delen';

  @override
  String addMeOnCrypt(String link) {
    return 'Voeg mij toe op CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'QR scannen';

  @override
  String get invalidCryptQrFormat => 'Ongeldige CRYPT QR-code.';

  @override
  String get userScanned => 'Gebruiker gescand!';

  @override
  String addingUser(String username) {
    return '$username toevoegen...';
  }

  @override
  String get defaultUser => 'Gebruiker';

  @override
  String get createAccount => 'Account aanmaken';

  @override
  String get keepPasswordSecureHint =>
      'Bewaar het veilig. Wachtwoord kan niet worden gewijzigd.';

  @override
  String get pleaseFillInAllFields => 'Vul alle velden in';

  @override
  String get usernameExceedsLimit => 'Gebruikersnaam max. 20 tekens';

  @override
  String get invalidUsernameCharacters =>
      'Gebruik alleen letters, cijfers, _ of -.';

  @override
  String get weakPasswordNotice =>
      'Gebruik 8+ tekens, 1 cijfer en 1 hoofdletter.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Kan geen unieke gebruikersnaam genereren.';

  @override
  String get accountCreated => 'Account aangemaakt';

  @override
  String yourUsernameIs(String username) {
    return 'Uw gebruikersnaam:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Gebruikersnaam \'$chosen\' is bezet.\n\nUw gebruikersnaam:\n\n$assigned\n\nBewaar deze voor het inloggen.';
  }

  @override
  String get continueText => 'Doorgaan';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Aanmaken van identiteit mislukt: $error';
  }

  @override
  String get welcomeToCrypt => 'Welkom bij CRYPT';

  @override
  String get signupDescription =>
      'Maak een gebruikersnaam en wachtwoord aan om P2P-sleutels te genereren.';

  @override
  String get chooseAUsername => 'Kies een gebruikersnaam';

  @override
  String get usernameHelperText =>
      'Gebruik niet uw echte naam. Als deze bezet is, wordt een achtervoegsel toegevoegd.';

  @override
  String get masterAuthenticationRequired => 'Master-authenticatie';

  @override
  String get verify => 'Verifiëren';

  @override
  String get darkThemeMode => 'Donker thema';

  @override
  String get secureConversations => 'Beveiligde gesprekken';

  @override
  String get noActiveConversations =>
      'Geen actieve chats. Start er een om vergrendelingen in te schakelen.';

  @override
  String get logout => 'Uitloggen';

  @override
  String get wipeDeviceAndEscape => 'APPARAAT WISSEN';

  @override
  String get falsePassword => 'Verkeerd wachtwoord';

  @override
  String accessSuspendedTimer(String time) {
    return 'Toegang opgeschort. Probeer het opnieuw over $time.';
  }

  @override
  String get selectSecureLockMethod => 'Selecteer vergrendelingsmethode';

  @override
  String get selectSecureLockDescription =>
      'Vergrendelen met vingerafdruk of 4-cijferige pincode?';

  @override
  String get fourDigitPin => '4-cijferige pincode';

  @override
  String get fingerprintUnlock => 'Vingerafdruk 🔓';

  @override
  String get supportSoloDeveloper => 'Ondersteun ontwikkelaar';

  @override
  String get supportIntro =>
      'Hoi! 👋 Ik ben een solo-ontwikkelaar die hard aan CRYPT werkt. Ik heb geen budget of bedrijfsfinanciering. Ik vertrouw volledig op uw eerlijkheid en empathie om de app te blijven verbeteren en om ALTIJD GEEN ADVERTENTIES te garanderen.';

  @override
  String get chooseSupportAmount =>
      'Kies uw prijs (schuif naar ondersteuning):';

  @override
  String get poorGang => 'Ik ben een arme bende 🥀✌️';

  @override
  String get launchOfferMinimum => 'Lanceringsaanbieding minimaal 🚀';

  @override
  String get buyMeCoffee => 'Koop een koffie voor mij ☕';

  @override
  String get superSupporter => 'Superondersteuner 🔥';

  @override
  String get feature => 'Functie';

  @override
  String get freeTier => 'Gratis niveau';

  @override
  String get premium => 'Premie';

  @override
  String get chatLocks => 'Chatsloten';

  @override
  String get maxOneRoom => 'Maximaal 1 kamer';

  @override
  String get unlimited => 'Onbeperkt';

  @override
  String get biometrics => 'Biometrie';

  @override
  String get disabled => '🚫 Uitgeschakeld';

  @override
  String supportWithSats(String amount) {
    return 'Ondersteuning met $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ BOLT12-betalingsaanbod • Tik om te kopiëren';

  @override
  String get boltOfferCopied => 'BOLT12-betalingsaanbod gekopieerd';

  @override
  String get tapToCopyBoltOffer =>
      'Tik om het BOLT12-betalingsaanbod te kopiëren';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Eenvoudige instructies om te ontgrendelen:';

  @override
  String unlockInstructions(String username) {
    return '1. Betaal met Phoenix Wallet op Android (minimaal 7.500 om te ontgrendelen – meer wordt altijd op prijs gesteld).\n2. Maak een screenshot van uw succesvolle transactiebevestigingsscherm.\n3. E-mail die schermafbeelding naar jounaidnadirmed@gmail.com en vertel mij uw unieke accountgebruikersnaam: \'$username\', zodat ik weet wie heeft betaald.\n4. Typ iets in het onderstaande vak om uw verzoek op dit apparaat op te slaan:';
  }

  @override
  String get supportRequestHint => 'Typ hier uw naam of transactiegegevens...';

  @override
  String get maybeLater => 'Misschien later';

  @override
  String get submitProof => 'Bewijs indienen';

  @override
  String get couldNotOpenWallet =>
      'Wallet kon niet worden geopend. Kopieer de onderstaande code.';

  @override
  String get proofSubmittedSnackbar =>
      'Bewijs ingediend. Handmatige beoordeling: 24–48 uur (weekenden uitgesloten).';

  @override
  String get loadingChats => 'Chatberichten laden...';

  @override
  String get noChatsYetTitle => 'Nog geen chats';

  @override
  String get noChatsYetHint =>
      'Een chat start wanneer u de CRYPT QR-code van de andere persoon scant. Open uw identiteitspagina om de uwe te delen, zodat zij deze kunnen scannen.';

  @override
  String get scanQrToStartChat => 'Scan een QR-code';

  @override
  String get noChatsMatchSearch =>
      'Er zijn geen chats die overeenkomen met uw zoekopdracht';

  @override
  String get noChatsMatchSearchHint =>
      'Probeer een andere naam of wis de zoekopdracht om elke chat te zien.';

  @override
  String get requestSentTitle => 'Verzoek verzonden';

  @override
  String requestSentBody(String username) {
    return 'Uw verzoek ging naar $username. Wacht alstublieft terwijl ze het accepteren.';
  }

  @override
  String get requestSentKeepOpen =>
      'De chat wordt geopend zodra ze accepteren. Houd CRYPT open op dit apparaat, zodat u het niet mist.';

  @override
  String get requestSentGotIt => 'Ik heb het';

  @override
  String get scanCouldNotReadCode =>
      'Die code kon niet worden gelezen. Scan een CRYPT QR-code.';

  @override
  String get scanMissingTheirIdentity =>
      'Die code mist de identiteit van de persoon. Scan de code van hun identiteitspagina.';

  @override
  String get scanOwnIdentityMissing =>
      'Uw eigen coderingssleutel ontbreekt. Meld u af en weer aan en scan opnieuw.';

  @override
  String get noLightningWalletFound =>
      'Geen Lightning-portemonnee gevonden. Installeer er een, of kopieer het adres en plak het in een portemonnee.';

  @override
  String get settingsSectionAppearance => 'Uiterlijk';

  @override
  String get settingsSectionPrivacy => 'Privacy en veiligheid';

  @override
  String get settingsSectionPremium => 'Premie';

  @override
  String get settingsSectionHelp => 'Hulp en juridisch';

  @override
  String get settingsSectionAdministration => 'Administratie';

  @override
  String get settingsSectionAccount => 'Rekening';

  @override
  String get settingsProtectTitle =>
      'Bescherm instellingen met een hoofdwachtwoord';

  @override
  String get settingsProtectSubtitle =>
      'Wachtwoord vereisen om toegang te krijgen tot de instellingen';

  @override
  String get chatLockSetPinSubtitle =>
      'Tik om uw eigen pincode voor deze chat in te stellen';

  @override
  String get premiumTileTitle => 'Ontvang levenslange Premium';

  @override
  String get premiumActiveSubtitle => 'Premium is ingeschakeld voor uw account';

  @override
  String get premiumPendingSubtitle =>
      'Wachten tot een beheerder uw screenshot beoordeelt';

  @override
  String get premiumHowItWorks => 'Hoe premium werkt';

  @override
  String get reportProblemTitle => 'Meld een probleem';

  @override
  String get reportProblemSubtitle => 'Bugs, misbruik of spam';

  @override
  String get adminAccessTitle => 'Beheerderstoegang';

  @override
  String get adminAccessSubtitle =>
      'Voer uw beheerderscode in om het paneel te openen';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — eigen code, alleen deze chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount één keer met uw Lightning-portemonnee en stuur vervolgens een screenshot';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Je screenshot is binnen. Een beheerder controleert het en premium wordt binnen voor je account ingeschakeld $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Betalen $amount met $method, of $wallet.\n2. Maak een screenshot van de betalingsbevestiging.\n3. Verstuur het vanaf Betalingsbewijs indienen.\n4. Premium wordt ingeschakeld en blijft levenslang actief.\n\nCRYPT is gebouwd door een solo-ontwikkelaar en dit is het hele aanbod: één betaling, geen abonnement.';
  }

  @override
  String get reportIntro =>
      'Vertel ons wat er is gebeurd. Als u een andere persoon rapporteert, voeg dan de gebruikersnaam toe, zodat we actie kunnen ondernemen op het juiste account.';

  @override
  String get reportSent => 'Rapport verzonden. Bedankt.';

  @override
  String get reportSendFailed => 'Kan het rapport niet verzenden.';

  @override
  String get reportTypeLabel => 'Type rapport';

  @override
  String get reportCategoryBug => 'Fout';

  @override
  String get reportCategoryAbuse => 'Misbruik';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Anders';

  @override
  String get reportUsernameLabel => 'Hun gebruikersnaam (optioneel)';

  @override
  String get reportUsernameHint => 'bijv. iemand_jij_wil_gerapporteerd hebben';

  @override
  String get reportDetailsLabel => 'Wat is er gebeurd?';

  @override
  String get reportScreenshotsLabel => 'Schermafbeeldingen';

  @override
  String get reportAddScreenshot => 'Voeg schermafbeelding toe';

  @override
  String get reportSendButton => 'Rapport verzenden';

  @override
  String get reportPrivacyNote =>
      'Rapporten worden beoordeeld door een beheerder. Schermafbeeldingen worden privé opgeslagen en zijn alleen zichtbaar voor moderators.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount eenmaal, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Geen abonnement en niets om te verlengen. Betaal met $method, stuur een screenshot van de bevestiging en premium wordt binnen ingeschakeld $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT is gebouwd door een solo-ontwikkelaar. Premium zorgt ervoor dat het advertentievrij blijft en actief wordt onderhouden.';

  @override
  String get premiumStepPay => 'Betaal met uw portemonnee';

  @override
  String get premiumLightningAddressLabel => 'Lightning-adres';

  @override
  String get premiumOpenWallet => 'Portemonnee openen';

  @override
  String get premiumCopyAddress => 'Kopieer adres';

  @override
  String get premiumWorksWith =>
      'Werkt met Phoenix en elke andere Lightning-portemonnee.';

  @override
  String get premiumStepScreenshot => 'Stuur uw schermafbeelding';

  @override
  String get premiumScreenshotHint =>
      'Maak een screenshot van de betalingsbevestiging in uw Lightning-portemonnee en voeg deze hieronder toe.';

  @override
  String get premiumAttachScreenshot => 'Schermafbeelding bijvoegen';

  @override
  String get premiumReplaceScreenshot => 'Schermafbeelding vervangen';

  @override
  String get premiumStepAmount => 'Bevestig het bedrag';

  @override
  String get premiumAmountLabel => 'Bedrag dat u heeft betaald (USD)';

  @override
  String get premiumNoteLabel => 'Opmerking (optioneel)';

  @override
  String get premiumSendProof => 'Stuur mijn bewijs';

  @override
  String get premiumAddressCopied => 'Lightning-adres gekopieerd.';

  @override
  String get premiumAttachConfirmation =>
      'Voeg een screenshot toe van uw betalingsbevestiging.';

  @override
  String get premiumSendProofFailed =>
      'Kan het betalingsbewijs niet verzenden.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Minimale $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Activering duurt $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Bewijs ontvangen. Premium is binnen ingeschakeld $window.';
  }

  @override
  String get premiumTableFeature => 'Functie';

  @override
  String get premiumTableFree => 'Gratis';

  @override
  String get premiumTablePremium => 'Premie';

  @override
  String get premiumTableEncrypted => 'Gecodeerde peer-to-peer-berichten';

  @override
  String get premiumTableMessagesStay =>
      'Berichten blijven op uw apparaten staan';

  @override
  String get premiumTableChatLocks => 'Chats vergrendeld met uw eigen pincode';

  @override
  String get premiumTableFingerprint =>
      'Ontgrendel met vingerafdruk of gezicht';

  @override
  String get premiumTablePrice => 'Prijs';

  @override
  String get premiumTableAccess => 'Toegang';

  @override
  String get premiumTableIncluded => 'Inbegrepen';

  @override
  String get premiumTableOneChat => '1 gesprek';

  @override
  String get premiumTableUnlimited => 'Onbeperkt';

  @override
  String get premiumTableNotIncluded => 'Niet inbegrepen';

  @override
  String get premiumTableFreeValue => 'Gratis';

  @override
  String get premiumTableWhileFree => 'Terwijl de app gratis is';

  @override
  String get premiumTableLifetime => 'Levenslang';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Eén betaling van $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Eén betaling van $amount en de Premium is van jou voor het leven. Er is geen abonnement en er hoeft niets te worden verlengd.';
  }

  @override
  String get settingsSaveFailed =>
      'Kan die instelling niet opslaan. Probeer het opnieuw.';

  @override
  String get settingsLockFailed =>
      'Kan deze chat niet vergrendelen. Probeer het opnieuw.';

  @override
  String get settingsUnlockFailed =>
      'Kan deze chat niet ontgrendelen. Probeer het opnieuw.';

  @override
  String pinSetTitle(String chat) {
    return 'Stel een pincode in voor $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Bevestig de pincode voor $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Deze pincode wordt geopend $chat alleen. Elke chat heeft zijn eigen pincode, door jou gekozen. Er is geen enkele code voor de app.';
  }

  @override
  String get pinMismatch =>
      'De pincodes kwamen niet overeen. Vergrendeling niet ingeschakeld.';

  @override
  String get biometricNotSetUp =>
      'Er is geen vingerafdruk of gezichtsontgrendeling ingesteld op dit apparaat.';

  @override
  String get biometricVerifyFailed =>
      'Kan niet verifiëren dat jij het bent op dit apparaat.';

  @override
  String get lightningAddressCopied =>
      'Lightning-adres gekopieerd. Plak het in een portemonnee om te betalen.';

  @override
  String get accountSuspended => 'Account opgeschort';

  @override
  String get premiumLifetimeAccess => 'Levenslange premiumtoegang';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Betalen $amount van $method naar het Lightning-adres hierboven.';
  }

  @override
  String get premiumActivationStep2 =>
      'Maak een screenshot van de betalingsbevestiging en stuur deze mee als betalingsbewijs.';

  @override
  String get pinFourDigits => 'Voer precies 4 cijfers in.';

  @override
  String get scanOwnCode =>
      'Dat is je eigen code. Scan de CRYPT-code van iemand anders om een ​​chat met hem/haar te starten.';

  @override
  String get couldNotGenerateQrImage => 'Kon geen QR-afbeelding genereren';

  @override
  String get conversationUpdateFailed =>
      'Gespreksupdate mislukt. Probeer het opnieuw.';

  @override
  String get conversationCreationFailed =>
      'Het maken van een gesprek is mislukt. Probeer het opnieuw.';

  @override
  String get accountSuspendedByAdmin =>
      'Dit account is opgeschort door een beheerder.';

  @override
  String get conversationRequestFailedTitle => 'Kan geen verbinding maken';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Je account heeft geen gebruikersnaam. Log uit en weer in en probeer het opnieuw.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Je eigen versleutelingssleutel ontbreekt. Log uit en weer in en probeer het opnieuw.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Die code hoort niet bij deze verbinding. Scan de code opnieuw vanaf hun identiteitspagina.';

  @override
  String get conversationRequestFailedSignaling =>
      'De server was niet bereikbaar om dit verzoek te accepteren. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get premiumYourLightningWallet => 'uw Lightning-portemonnee';

  @override
  String get premiumActivationWindow => '24-48 uur (exclusief weekenden)';

  @override
  String get premiumLockLimitMessage =>
      'Je gratis account vergrendelt al één chat. Premium vergrendelt elke chat die je hebt en laat elke chat openen met je vingerafdruk of gezicht in plaats van met een pincode.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Betaal $amount met uw portemonnee';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Tik om het Lightning-adres te kopiëren';

  @override
  String get fingerprintPremiumNote =>
      'Ontgrendeling met vingerafdruk is een premiumfunctie. Hoe dan ook, de code die je instelt, hoort alleen bij deze ene chat.';

  @override
  String get thisChat => 'dit praatje';

  @override
  String get directP2pEncrypted => 'Directe P2P · end-to-end gecodeerd';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Directe P2P · gestopt bij stap $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Directe P2P · stap $step van $total';
  }

  @override
  String get handshakeStepIdentity => 'Identiteit';

  @override
  String get handshakeStepPeer => 'Gesprekspartner';

  @override
  String get handshakeStepOffer => 'Aanbieding';

  @override
  String get handshakeStepAnswer => 'Antwoord';

  @override
  String get handshakeStepIce => 'IJS';

  @override
  String get handshakeStepSecure => 'Veilig';

  @override
  String get traceIdentityReady => 'identiteit klaar';

  @override
  String get tracePeerReady => 'peer-verbinding gereed';

  @override
  String get traceChannelOpen => 'DATAKANAAL OPEN';

  @override
  String traceOfferSent(String username) {
    return 'aanbieding verzonden naar $username';
  }

  @override
  String get traceHandshakeFailed => 'handdruk mislukt, wederopbouw';

  @override
  String get traceOfferReceived => 'aanbod ontvangen';

  @override
  String get traceAnswerSent => 'antwoord verzonden';

  @override
  String get traceAnswerApplying => 'antwoord ontvangen en toegepast';

  @override
  String get traceAnswerApplied => 'antwoord toegepast';

  @override
  String get traceCandidateReceived => 'kandidaat ontvangen';

  @override
  String get reportValidationTooShort =>
      'Beschrijf het probleem in minimaal 10 tekens.';

  @override
  String get reportValidationTooLong =>
      'Houd de beschrijving onder de 4000 tekens.';

  @override
  String get reportValidationInvalidUsername =>
      'Die gebruikersnaam bevat tekens die niet zijn toegestaan.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Je kunt maximaal 4 screenshots bijvoegen.';

  @override
  String get reportValidationEmpty => 'Niets te melden.';

  @override
  String get proofValidationEmpty => 'Niets om in te dienen.';

  @override
  String get proofValidationAmountMissing =>
      'Voer het bedrag in dat u heeft betaald.';

  @override
  String get proofValidationAmountBelowMin =>
      'De minimale betaling is \$ 5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Dat bedrag is te groot.';

  @override
  String get proofValidationAmountInvalid => 'Dat bedrag is geen geldig getal.';

  @override
  String get proofValidationMethodMissing => 'Kies hoe u betaald heeft.';

  @override
  String get proofValidationReferenceMissing =>
      'Voer de transactiereferentie uit uw kassabon in.';

  @override
  String get proofValidationReferenceTooLong => 'Die verwijzing is te lang.';

  @override
  String get proofValidationNoteTooLong =>
      'Houd de notitie kleiner dan 500 tekens.';

  @override
  String get chatLockBiometricFailed =>
      'Deze chat is vergrendeld met je vingerafdruk of gezichtsontgrendeling, en die controle is niet geslaagd. Schakel het slot uit in Instellingen als u zonder slot naar binnen wilt.';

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

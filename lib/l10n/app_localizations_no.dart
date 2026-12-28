// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian (`no`).
class AppLocalizationsNo extends AppLocalizations {
  AppLocalizationsNo([String locale = 'no']) : super(locale);

  @override
  String get appName => 'KRYPT';

  @override
  String get termsAndConditions => 'Vilkår og betingelser';

  @override
  String get settingsTermsAndConditions => 'Vilkår og betingelser';

  @override
  String get termsIntro =>
      'CRYPT er en tidlig applikasjon for å koble folk direkte til samtaler. Du er ansvarlig for å bruke applikasjonen riktig og for å holde kontoen din sikker.';

  @override
  String get termsConnectivity =>
      'CRYPT bruker elektroniske tjenester for å hjelpe enheter med å oppdage og etablere tilkoblinger. Tilgjengelighet og tilkoblingsatferd kan endres etter hvert som applikasjonen utvikler seg. Vennligst ikke stol på CRYPT som ditt eneste kommunikasjonsmiddel.';

  @override
  String get termsAgreement =>
      'Ved å fortsette bekrefter du at du har lest og godtar å bruke CRYPT under disse vilkårene.';

  @override
  String get agreeTerms => 'Jeg godtar vilkårene og betingelsene';

  @override
  String get agreeAndContinue => 'Enig og fortsett';

  @override
  String get beforeYouStart => 'Før du begynner';

  @override
  String get connected => 'Tilkoblet';

  @override
  String get connectFirstThenChat => 'Koble til først, deretter chat';

  @override
  String get betaIntro =>
      'CRYPT er en tidlig betaversjon, så opplevelsen kan forbedres i fremtidige versjoner.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT fungerer som en walkie-talkie: begge personer må være online og ha CRYPT åpen samtidig for å etablere forbindelsen.';

  @override
  String get howToUseCrypt =>
      'Slik bruker du CRYPT:\n1. Skann den andre personens CRYPT QR-kode.\n2. Begge trenger CRYPT åpen og online.\n3. Vent mens CRYPT oppretter P2P-tilkoblingen.\n4. Vent til \"Connecting...\"-tilstanden forsvinner og tilkoblingen er opprettet.\n5. Når du er koblet til, kan du begynne å chatte.';

  @override
  String get messageStorageExplanation =>
      'Meldingene dine er laget for å reise direkte mellom tilkoblede enheter. CRYPT lagrer ikke chat-meldingene dine på våre servere. Serveren hjelper for øyeblikket med tilkobling og signalering, og chat-historikken lagres ikke på serveren. Hvis den andre personen er frakoblet, kan ikke gjeldende P2P-tilkobling opprettes.';

  @override
  String get settingsAndSupportExplanation =>
      'Gå til Innstillinger for å tilpasse CRYPT-opplevelsen. Flere tilpasningsalternativer kommer snart.\n\nVil du støtte CRYPT? Du finner donasjonsalternativet i Innstillinger.';

  @override
  String get saving => 'Lagrer...';

  @override
  String get continueToCrypt => 'Fortsett til CRYPT';

  @override
  String get showSplashScreen => 'Vis velkomstskjerm';

  @override
  String get retry => 'Prøv på nytt';

  @override
  String get connectionFailed => 'Tilkobling mislyktes';

  @override
  String get connectionFailedDetails =>
      'Tilkobling mislyktes. Begge enhetene må være online med CRYPT åpen for å koble til.';

  @override
  String get gallery => 'Galleri';

  @override
  String get alignQrCode => 'JUSTERE QR-KODE';

  @override
  String get scanFromGallery => 'SKANN FRA GALLERI';

  @override
  String get couldNotScanImage => 'Kunne ikke skanne bildet.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Kunne ikke dele QR-koden: $error';
  }

  @override
  String newContact(String username) {
    return 'Ny kontakt: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Den offentlige krypteringsnøkkelen din mangler.';

  @override
  String get contactEncryptionKeyMissing => 'Kontaktkrypteringsnøkkel mangler.';

  @override
  String get localEncryptionKeyMissing => 'Lokal krypteringsnøkkel mangler.';

  @override
  String get noQrCodeFound => 'Ingen QR-kode funnet i dette bildet.';

  @override
  String get shareQrCode => 'Del QR-kode';

  @override
  String get welcome => 'Velkommen';

  @override
  String get login => 'Logg inn';

  @override
  String get signup => 'Registrer deg';

  @override
  String get settings => 'Innstillinger';

  @override
  String get chats => 'Chatter';

  @override
  String get typeMessage => 'Skriv inn en melding...';

  @override
  String get send => 'Send';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Kobler til...';

  @override
  String get connectingP2p => 'Kobler til P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P ikke klar.';

  @override
  String get searchLanguage => 'Søk etter språk...';

  @override
  String get language => 'Språk';

  @override
  String get forceEscapeSignOutTitle => 'Tvangsavlogging?';

  @override
  String get forceEscapeSignOutContent =>
      'ADVARSEL: Alle enhetsdata vil bli slettet.';

  @override
  String get cancel => 'Avbryt';

  @override
  String get wipeDevice => 'TØRK ENHETEN';

  @override
  String get accountDestructionAlertTitle => 'KONTOSLETTING';

  @override
  String get accountDestructionWarning =>
      'ADVARSEL: Enhetsdata og eksterne meldinger vil bli slettet.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITISK: Feil koder låser systemet. Bruk kontopassordet ditt eller Emergency Escape.';

  @override
  String verificationSecurityKey(String code) {
    return 'Sikkerhetsnøkkel: $code';
  }

  @override
  String get copyDigitsHint => 'Kopier de 5 sifrene';

  @override
  String get codeMismatchNotice =>
      'Koden samsvarer ikke. Skriv inn hovedpassordet ditt eller vent 10 minutter.';

  @override
  String get accountPasswordLabel => 'Kontopassord';

  @override
  String get deleteEverythingPermanently => 'SLETT ALT';

  @override
  String get escapeAndPurgeDeviceData => 'Escape & Slett data';

  @override
  String get addContact => 'Legg til kontakt';

  @override
  String get addContactConfirmation => 'Vil du legge til denne kontakten?';

  @override
  String get noMessagesYet => 'Ingen meldinger ennå';

  @override
  String get addNewContact => 'Ny kontakt';

  @override
  String get usernameLabel => 'Brukernavn';

  @override
  String get nicknameOptionalLabel => 'Kallenavn (valgfritt)';

  @override
  String get add => 'Legg til';

  @override
  String get usernameCannotBeEmpty => 'Brukernavn kreves';

  @override
  String contactAlreadyExists(String name) {
    return 'Kontakten \'$name\' eksisterer allerede.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Bruker \'$name\' ikke funnet. Delt hemmelighet utilgjengelig.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Lagt til $name!';
  }

  @override
  String get contacts => 'Kontakter';

  @override
  String get noContactsYet => 'Ingen kontakter ennå';

  @override
  String get securityLockoutActive => 'Sikkerhetssperre';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'For mange forsøk. Låst i $minutes min.';
  }

  @override
  String get acknowledge => 'Bekreft';

  @override
  String get accessBlocked => 'Tilgang blokkert';

  @override
  String accessSuspended(int minutes) {
    return '5 mislykkede kamper. Suspendert i $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Lås opp: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Forsøk igjen: $count';
  }

  @override
  String get secureKeyPasscode => 'Sikkerhetspassord';

  @override
  String get warningHardwareLockout =>
      'ADVARSEL: Neste feil låser sikkerheten.';

  @override
  String get abort => 'Avbryt';

  @override
  String get authenticate => 'Autentiser';

  @override
  String get searchPipelinesHint => 'Søk etter sikre tilkoblinger...';

  @override
  String get zeroPipelinesDiscovered => 'Ingen tilkoblinger funnet.';

  @override
  String get processingDecryption => 'Dekrypterer...';

  @override
  String get decrypting => 'Dekrypterer...';

  @override
  String get decryptionError => '[Dekrypteringsfeil]';

  @override
  String get cryptContainerSecure => 'CRYPT CONTAINER SIKKER';

  @override
  String get connectAnAccount => 'Koble til konto';

  @override
  String get username => 'Brukernavn';

  @override
  String get password => 'Passord';

  @override
  String get enterMasterSecurityPassword => 'Skriv inn hovedpassordet ditt';

  @override
  String get pleaseFillAllFields => 'Fyll ut alle feltene';

  @override
  String get wrongUsernameOrPassword => 'Feil brukernavn eller passord';

  @override
  String loginError(String error) {
    return 'Påloggingsfeil: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Ingen konto? Registrer deg';

  @override
  String get myIdentity => 'Min identitet';

  @override
  String get scanToAddMe => 'Skann for å legge meg til';

  @override
  String get shareProfileLink => 'Del profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Legg meg til på CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Skann QR';

  @override
  String get invalidCryptQrFormat => 'Ugyldig CRYPT QR-kode.';

  @override
  String get userScanned => 'Bruker skannet!';

  @override
  String addingUser(String username) {
    return 'Legger til $username...';
  }

  @override
  String get defaultUser => 'Bruker';

  @override
  String get createAccount => 'Opprett konto';

  @override
  String get keepPasswordSecureHint =>
      'Hold det trygt. Passord kan ikke endres.';

  @override
  String get pleaseFillInAllFields => 'Fyll ut alle feltene';

  @override
  String get usernameExceedsLimit => 'Brukernavn maks: 20 tegn';

  @override
  String get invalidUsernameCharacters =>
      'Bruk kun bokstaver, tall, _ eller -.';

  @override
  String get weakPasswordNotice => 'Bruk 8+ tegn, 1 tall, 1 stor bokstav.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Kunne ikke generere et unikt brukernavn.';

  @override
  String get accountCreated => 'Konto opprettet';

  @override
  String yourUsernameIs(String username) {
    return 'Ditt brukernavn:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Brukernavnet \'$chosen\' er tatt.\n\nDitt brukernavn:\n\n$assigned\n\nBehold den for pålogging.';
  }

  @override
  String get continueText => 'Fortsett';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Identitetsoppretting mislyktes: $error';
  }

  @override
  String get welcomeToCrypt => 'Velkommen til CRYPT';

  @override
  String get signupDescription =>
      'Opprett et brukernavn og passord for å generere P2P-nøkler.';

  @override
  String get chooseAUsername => 'Velg et brukernavn';

  @override
  String get usernameHelperText =>
      'Ikke bruk ditt virkelige navn. Et suffiks legges til hvis tatt.';

  @override
  String get masterAuthenticationRequired => 'Master Autentisering';

  @override
  String get verify => 'Bekreft';

  @override
  String get darkThemeMode => 'Mørkt tema';

  @override
  String get secureConversations => 'Sikre samtaler';

  @override
  String get noActiveConversations =>
      'Ingen aktive chatter. Start en for å aktivere låser.';

  @override
  String get logout => 'Logg ut';

  @override
  String get wipeDeviceAndEscape => 'TØRK ENHETEN';

  @override
  String get falsePassword => 'Feil passord';

  @override
  String accessSuspendedTimer(String time) {
    return 'Tilgang suspendert. Prøv igjen i $time.';
  }

  @override
  String get selectSecureLockMethod => 'Velg Låsemetode';

  @override
  String get selectSecureLockDescription =>
      'Lås med fingeravtrykk eller 4-sifret PIN-kode?';

  @override
  String get fourDigitPin => '4-sifret PIN-kode';

  @override
  String get fingerprintUnlock => 'Fingeravtrykk 🔓';

  @override
  String get supportSoloDeveloper => 'Støtteutvikler';

  @override
  String get supportIntro =>
      'Hei! 👋 Jeg er en soloutvikler som jobber hardt med CRYPT. Jeg har ikke budsjett eller bedriftsfinansiering. Jeg stoler helt på din ærlighet og empati for å fortsette å forbedre appen og garantere INGEN ANNONSER FOR EVIGT.';

  @override
  String get chooseSupportAmount => 'Velg pris (skyv for å støtte):';

  @override
  String get poorGang => 'Jeg er en stakkars gjeng 🥀✌️';

  @override
  String get launchOfferMinimum => 'Minimum lanseringstilbud 🚀';

  @override
  String get buyMeCoffee => 'Kjøp meg en kaffe ☕';

  @override
  String get superSupporter => 'Supersupporter 🔥';

  @override
  String get feature => 'Funksjon';

  @override
  String get freeTier => 'Gratis lag';

  @override
  String get premium => 'Premium';

  @override
  String get chatLocks => 'Chat låser';

  @override
  String get maxOneRoom => 'Maks 1 rom';

  @override
  String get unlimited => 'Ubegrenset';

  @override
  String get biometrics => 'Biometri';

  @override
  String get disabled => '🚫 Deaktivert';

  @override
  String supportWithSats(String amount) {
    return 'Støtte med $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ BOLT12 betalingstilbud • Trykk for å kopiere';

  @override
  String get boltOfferCopied => 'BOLT12 betalingstilbud kopiert';

  @override
  String get tapToCopyBoltOffer => 'Trykk for å kopiere BOLT12 betalingstilbud';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Enkle instruksjoner for å låse opp:';

  @override
  String unlockInstructions(String username) {
    return '1. Betal med Phoenix Wallet på Android (minimum 7500 for å låse opp – mer settes alltid pris på).\n2. Ta et skjermbilde av bekreftelsesskjermen for vellykket transaksjon.\n3. Send skjermbildet på e-post til jounaidnadirmed@gmail.com og fortell meg ditt unike brukernavn for kontoen: \'$username\' slik at jeg vet hvem som betalte.\n4. Skriv inn hva som helst i boksen nedenfor for å lagre forespørselen din på denne enheten:';
  }

  @override
  String get supportRequestHint =>
      'Skriv inn navn eller transaksjonsinformasjon her...';

  @override
  String get maybeLater => 'Kanskje senere';

  @override
  String get submitProof => 'Send inn bevis';

  @override
  String get couldNotOpenWallet =>
      'Lommeboken kunne ikke åpnes. Kopier koden nedenfor.';

  @override
  String get proofSubmittedSnackbar =>
      'Bevis sendt inn. Manuell gjennomgang: 24–48 timer (ekskludert helger).';

  @override
  String get loadingChats => 'Laster inn chatter ...';

  @override
  String get noChatsYetTitle => 'Ingen chatter ennå';

  @override
  String get noChatsYetHint =>
      'En chat starter når du skanner den andre personens CRYPT QR-kode. Åpne identitetssiden din for å dele din slik at de kan skanne den.';

  @override
  String get scanQrToStartChat => 'Skann en QR-kode';

  @override
  String get noChatsMatchSearch => 'Ingen chatter samsvarer med søket ditt';

  @override
  String get noChatsMatchSearchHint =>
      'Prøv et annet navn, eller tøm søket for å se hver chat.';

  @override
  String get requestSentTitle => 'Forespørsel sendt';

  @override
  String requestSentBody(String username) {
    return 'Forespørselen din gikk til $username. Vennligst vent mens de godtar det.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chatten åpner så snart de godtar. Hold CRYPT åpen på denne enheten slik at du ikke går glipp av den.';

  @override
  String get requestSentGotIt => 'Skjønner det';

  @override
  String get scanCouldNotReadCode =>
      'Den koden kunne ikke leses. Skann en CRYPT QR-kode.';

  @override
  String get scanMissingTheirIdentity =>
      'Den koden mangler personens identitet. Skann koden fra deres identitetsside.';

  @override
  String get scanOwnIdentityMissing =>
      'Din egen krypteringsnøkkel mangler. Logg av og på igjen, og skann på nytt.';

  @override
  String get noLightningWalletFound =>
      'Ingen Lightning-lommebok funnet. Installer en, eller kopier adressen og lim den inn i en lommebok.';

  @override
  String get settingsSectionAppearance => 'Utseende';

  @override
  String get settingsSectionPrivacy => 'Personvern og sikkerhet';

  @override
  String get settingsSectionPremium => 'Premium';

  @override
  String get settingsSectionHelp => 'Hjelp og lov';

  @override
  String get settingsSectionAdministration => 'Administrasjon';

  @override
  String get settingsSectionAccount => 'Konto';

  @override
  String get settingsProtectTitle => 'Beskytt innstillinger med hovedpassord';

  @override
  String get settingsProtectSubtitle =>
      'Krev passord for å få tilgang til innstillingene';

  @override
  String get chatLockSetPinSubtitle =>
      'Trykk for å angi din egen PIN-kode for denne chatten';

  @override
  String get premiumTileTitle => 'Få Lifetime Premium';

  @override
  String get premiumActiveSubtitle => 'Premium er på for kontoen din';

  @override
  String get premiumPendingSubtitle =>
      'Venter på at en administrator skal vurdere skjermbildet ditt';

  @override
  String get premiumHowItWorks => 'Slik fungerer premium';

  @override
  String get reportProblemTitle => 'Rapporter et problem';

  @override
  String get reportProblemSubtitle => 'Bugs, misbruk eller spam';

  @override
  String get adminAccessTitle => 'Administratortilgang';

  @override
  String get adminAccessSubtitle =>
      'Skriv inn administratorkoden din for å åpne panelet';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — egen kode, kun denne chatten';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount én gang med Lightning-lommeboken, og send deretter et skjermbilde';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Skjermbildet ditt er inne. En administrator sjekker det og premium slås på for kontoen din innen $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Betal $amount med $method, eller $wallet.\n2. Skjermbilde betalingsbekreftelsen.\n3. Send den fra Send inn betalingsbevis.\n4. Premium slås på og forblir på hele livet.\n\nCRYPT er bygget av en soloutvikler, og dette er hele tilbudet: én betaling, ingen abonnement.';
  }

  @override
  String get reportIntro =>
      'Fortell oss hva som skjedde. Hvis du rapporterer en annen person, legg til brukernavnet deres slik at vi kan handle på riktig konto.';

  @override
  String get reportSent => 'Rapport sendt. Takk.';

  @override
  String get reportSendFailed => 'Kunne ikke sende rapporten.';

  @override
  String get reportTypeLabel => 'Type rapport';

  @override
  String get reportCategoryBug => 'Bug';

  @override
  String get reportCategoryAbuse => 'Misbruk';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Annet';

  @override
  String get reportUsernameLabel => 'Brukernavnet deres (valgfritt)';

  @override
  String get reportUsernameHint => 'f.eks. noen_du_ønsker_rapportert';

  @override
  String get reportDetailsLabel => 'Hva skjedde?';

  @override
  String get reportScreenshotsLabel => 'Skjermbilder';

  @override
  String get reportAddScreenshot => 'Legg til skjermbilde';

  @override
  String get reportSendButton => 'Send rapport';

  @override
  String get reportPrivacyNote =>
      'Rapporter gjennomgås av en administrator. Skjermbilder lagres privat og er kun synlige for moderatorer.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount én gang, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Ingen abonnement og ingenting å fornye. Betal med $method, send et skjermbilde av bekreftelsen, og premium slås på innen $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT er bygget av en soloutvikler. Premium er det som holder den annonsefri og aktivt vedlikeholdt.';

  @override
  String get premiumStepPay => 'Betal med lommeboken';

  @override
  String get premiumLightningAddressLabel => 'Lynadresse';

  @override
  String get premiumOpenWallet => 'Åpne lommeboken';

  @override
  String get premiumCopyAddress => 'Kopier adresse';

  @override
  String get premiumWorksWith =>
      'Fungerer med Phoenix og enhver annen Lightning-lommebok.';

  @override
  String get premiumStepScreenshot => 'Send skjermbildet ditt';

  @override
  String get premiumScreenshotHint =>
      'Ta et skjermbilde av betalingsbekreftelsen i Lightning-lommeboken din og legg den ved nedenfor.';

  @override
  String get premiumAttachScreenshot => 'Legg ved skjermbilde';

  @override
  String get premiumReplaceScreenshot => 'Erstatt skjermbilde';

  @override
  String get premiumStepAmount => 'Bekreft beløpet';

  @override
  String get premiumAmountLabel => 'Beløp du betalte (USD)';

  @override
  String get premiumNoteLabel => 'Merknad (valgfritt)';

  @override
  String get premiumSendProof => 'Send beviset mitt';

  @override
  String get premiumAddressCopied => 'Lightning-adressen er kopiert.';

  @override
  String get premiumAttachConfirmation =>
      'Legg ved et skjermbilde av betalingsbekreftelsen.';

  @override
  String get premiumSendProofFailed => 'Kunne ikke sende betalingsbeviset.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Minimum $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktivering tar $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Bevis mottatt. Premium er slått på innen $window.';
  }

  @override
  String get premiumTableFeature => 'Funksjon';

  @override
  String get premiumTableFree => 'Gratis';

  @override
  String get premiumTablePremium => 'Premium';

  @override
  String get premiumTableEncrypted => 'Kryptert peer-to-peer-meldinger';

  @override
  String get premiumTableMessagesStay =>
      'Meldinger blir liggende på enhetene dine';

  @override
  String get premiumTableChatLocks => 'Chat låst med din egen PIN-kode';

  @override
  String get premiumTableFingerprint =>
      'Lås opp med fingeravtrykk eller ansikt';

  @override
  String get premiumTablePrice => 'Pris';

  @override
  String get premiumTableAccess => 'Tilgang';

  @override
  String get premiumTableIncluded => 'Inkludert';

  @override
  String get premiumTableOneChat => '1 samtale';

  @override
  String get premiumTableUnlimited => 'Ubegrenset';

  @override
  String get premiumTableNotIncluded => 'Ikke inkludert';

  @override
  String get premiumTableFreeValue => 'Gratis';

  @override
  String get premiumTableWhileFree => 'Mens appen er gratis';

  @override
  String get premiumTableLifetime => 'Levetid';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Én betaling på $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Én betaling på $amount og premium er din for livet. Det er ikke noe abonnement og ingenting å fornye.';
  }

  @override
  String get settingsSaveFailed =>
      'Kunne ikke lagre den innstillingen. Prøv igjen.';

  @override
  String get settingsLockFailed => 'Kunne ikke låse denne chatten. Prøv igjen.';

  @override
  String get settingsUnlockFailed =>
      'Kunne ikke låse opp denne chatten. Prøv igjen.';

  @override
  String pinSetTitle(String chat) {
    return 'Angi en PIN-kode for $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Bekreft PIN-koden for $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Denne PIN-koden åpner kun $chat. Hver chat har sin egen PIN-kode, valgt av deg. Det er ingen enkelt kode for appen.';
  }

  @override
  String get pinMismatch => 'PIN-kodene stemte ikke. Lås ikke aktivert.';

  @override
  String get biometricNotSetUp =>
      'Ingen fingeravtrykk eller ansiktslås er konfigurert på denne enheten.';

  @override
  String get biometricVerifyFailed =>
      'Kunne ikke bekrefte at det er deg på denne enheten.';

  @override
  String get lightningAddressCopied =>
      'Lightning-adressen er kopiert. Lim den inn i en lommebok for å betale.';

  @override
  String get accountSuspended => 'Kontoen er suspendert';

  @override
  String get premiumLifetimeAccess => 'Livstids Premium-tilgang';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Betal $amount fra $method til Lightning-adressen ovenfor.';
  }

  @override
  String get premiumActivationStep2 =>
      'Ta et skjermbilde av betalingsbekreftelsen og send den inn som betalingsbevis.';

  @override
  String get pinFourDigits => 'Skriv inn nøyaktig 4 sifre.';

  @override
  String get scanOwnCode =>
      'Det er din egen kode. Skann andres CRYPT-kode for å starte en chat med dem.';

  @override
  String get couldNotGenerateQrImage => 'Kunne ikke generere QR-bilde';

  @override
  String get conversationUpdateFailed =>
      'Samtaleoppdatering mislyktes. Prøv igjen.';

  @override
  String get conversationCreationFailed =>
      'Samtaleoppretting mislyktes. Prøv igjen.';

  @override
  String get accountSuspendedByAdmin =>
      'Denne kontoen er suspendert av en administrator.';

  @override
  String get conversationRequestFailedTitle => 'Kunne ikke koble til';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Kontoen din mangler et brukernavn. Logg av og på igjen, og prøv på nytt.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Din egen krypteringsnøkkel mangler. Logg av og på igjen, og prøv på nytt.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Den koden samsvarer ikke med denne tilkoblingen. Skann koden fra identitetssiden deres på nytt.';

  @override
  String get conversationRequestFailedSignaling =>
      'Kunne ikke nå serveren for å godta denne forespørselen. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get premiumYourLightningWallet => 'Lightning-lommeboken din';

  @override
  String get premiumActivationWindow => '24-48 timer (unntatt helger)';

  @override
  String get premiumLockLimitMessage =>
      'Din gratiskonto låser allerede én chat. Premium låser hver chat du har, og lar hver enkelt åpnes med ditt fingeravtrykk eller ansikt i stedet for en PIN-kode.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Betal $amount med lommeboken';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Trykk for å kopiere Lightning-adressen';

  @override
  String get fingerprintPremiumNote =>
      'Låse opp fingeravtrykk er en førsteklasses funksjon. Uansett, koden du angir, tilhører kun denne ene chatten.';

  @override
  String get thisChat => 'denne chatten';

  @override
  String get directP2pEncrypted => 'Direkte P2P · ende-til-ende kryptert';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Direkte P2P · stoppet ved trinn $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Direkte P2P · trinn $step av $total';
  }

  @override
  String get handshakeStepIdentity => 'Identitet';

  @override
  String get handshakeStepPeer => 'Partner';

  @override
  String get handshakeStepOffer => 'Tilbud';

  @override
  String get handshakeStepAnswer => 'Svar';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => 'Sikker';

  @override
  String get traceIdentityReady => 'identitet klar';

  @override
  String get tracePeerReady => 'Peer-tilkobling klar';

  @override
  String get traceChannelOpen => 'DATAKANAL ÅPEN';

  @override
  String traceOfferSent(String username) {
    return 'tilbud sendt til $username';
  }

  @override
  String get traceHandshakeFailed => 'håndtrykk mislyktes, gjenoppbygging';

  @override
  String get traceOfferReceived => 'tilbud mottatt';

  @override
  String get traceAnswerSent => 'svar sendt';

  @override
  String get traceAnswerApplying => 'svar mottatt og blir brukt';

  @override
  String get traceAnswerApplied => 'svar brukt';

  @override
  String get traceCandidateReceived => 'kandidat mottatt';

  @override
  String get reportValidationTooShort =>
      'Vennligst beskriv problemet med minst 10 tegn.';

  @override
  String get reportValidationTooLong =>
      'Vennligst hold beskrivelsen under 4000 tegn.';

  @override
  String get reportValidationInvalidUsername =>
      'Det brukernavnet inneholder tegn som ikke er tillatt.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Du kan legge ved maksimalt 4 skjermbilder.';

  @override
  String get reportValidationEmpty => 'Ingenting å rapportere.';

  @override
  String get proofValidationEmpty => 'Ingenting å sende inn.';

  @override
  String get proofValidationAmountMissing => 'Skriv inn beløpet du har betalt.';

  @override
  String get proofValidationAmountBelowMin => 'Minimumsbetalingen er \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Det beløpet er for stort.';

  @override
  String get proofValidationAmountInvalid =>
      'Dette beløpet er ikke et gyldig tall.';

  @override
  String get proofValidationMethodMissing => 'Velg hvordan du betalte.';

  @override
  String get proofValidationReferenceMissing =>
      'Skriv inn transaksjonsreferansen fra kvitteringen.';

  @override
  String get proofValidationReferenceTooLong => 'Den referansen er for lang.';

  @override
  String get proofValidationNoteTooLong =>
      'Vennligst hold lappen under 500 tegn.';

  @override
  String get chatLockBiometricFailed =>
      'Denne chatten er låst med ditt fingeravtrykk eller ansiktslås, og den sjekken besto ikke. Slå av låsen i Innstillinger hvis du trenger å komme deg inn uten den.';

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

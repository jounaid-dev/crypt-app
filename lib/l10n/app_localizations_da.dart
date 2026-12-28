// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Vilkår og betingelser';

  @override
  String get settingsTermsAndConditions => 'Vilkår og betingelser';

  @override
  String get termsIntro =>
      'CRYPT er en tidlig applikation til at forbinde mennesker direkte til samtaler. Du er ansvarlig for at bruge applikationen korrekt og for at holde dine kontooplysninger sikre.';

  @override
  String get termsConnectivity =>
      'CRYPT bruger onlinetjenester til at hjælpe enheder med at opdage og etablere forbindelser. Tilgængelighed og forbindelsesadfærd kan ændre sig, efterhånden som applikationen udvikler sig. Stol ikke på CRYPT som dit eneste kommunikationsmiddel.';

  @override
  String get termsAgreement =>
      'Ved at fortsætte bekræfter du, at du har læst og accepterer at bruge CRYPT under disse vilkår.';

  @override
  String get agreeTerms => 'Jeg accepterer vilkårene og betingelserne';

  @override
  String get agreeAndContinue => 'Enig og fortsæt';

  @override
  String get beforeYouStart => 'Før du starter';

  @override
  String get connected => 'Forbundet';

  @override
  String get connectFirstThenChat =>
      'Opret forbindelse først, og chat derefter';

  @override
  String get betaIntro =>
      'CRYPT er en tidlig betaversion, så oplevelsen kan forbedres i fremtidige versioner.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT fungerer som en walkie-talkie: begge personer skal være online og have CRYPT åben på samme tid for at etablere forbindelsen.';

  @override
  String get howToUseCrypt =>
      'Sådan bruger du CRYPT:\n1. Scan den anden persons CRYPT QR-kode.\n2. Begge personer har brug for CRYPT åben og online.\n3. Vent, mens CRYPT etablerer P2P-forbindelsen.\n4. Vent på, at tilstanden \"Forbinder...\" forsvinder, og forbindelsen er etableret.\n5. Når du er tilsluttet, kan du begynde at chatte.';

  @override
  String get messageStorageExplanation =>
      'Dine beskeder er designet til at rejse direkte mellem tilsluttede enheder. CRYPT gemmer ikke dine chatbeskeder på vores servere. Serveren hjælper i øjeblikket med forbindelse og signalering, og chathistorik gemmes ikke på serveren. Hvis den anden person er offline, kan den aktuelle P2P-forbindelse ikke etableres.';

  @override
  String get settingsAndSupportExplanation =>
      'Besøg Indstillinger for at tilpasse din CRYPT-oplevelse. Flere tilpasningsmuligheder kommer snart.\n\nVil du støtte CRYPT? Du kan finde donationsmuligheden i Indstillinger.';

  @override
  String get saving => 'Gemmer...';

  @override
  String get continueToCrypt => 'Fortsæt til CRYPT';

  @override
  String get showSplashScreen => 'Vis startskærm';

  @override
  String get retry => 'Prøv igen';

  @override
  String get connectionFailed => 'Forbindelsen mislykkedes';

  @override
  String get connectionFailedDetails =>
      'Forbindelsen mislykkedes. Begge enheder skal være online med CRYPT åben for at oprette forbindelse.';

  @override
  String get gallery => 'Galleri';

  @override
  String get alignQrCode => 'JUSTERE QR-KODE';

  @override
  String get scanFromGallery => 'SCAN FRA GALLERI';

  @override
  String get couldNotScanImage => 'Billedet kunne ikke scannes.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Kunne ikke dele QR-kode: $error';
  }

  @override
  String newContact(String username) {
    return 'Ny kontakt: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Din offentlige krypteringsnøgle mangler.';

  @override
  String get contactEncryptionKeyMissing => 'Kontaktkrypteringsnøgle mangler.';

  @override
  String get localEncryptionKeyMissing => 'Lokal krypteringsnøgle mangler.';

  @override
  String get noQrCodeFound => 'Ingen QR-kode fundet i dette billede.';

  @override
  String get shareQrCode => 'Del QR-kode';

  @override
  String get welcome => 'Velkommen';

  @override
  String get login => 'Log ind';

  @override
  String get signup => 'Tilmeld dig';

  @override
  String get settings => 'Indstillinger';

  @override
  String get chats => 'Chats';

  @override
  String get typeMessage => 'Skriv en besked...';

  @override
  String get send => 'Send';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Opretter forbindelse...';

  @override
  String get connectingP2p => 'Opretter forbindelse til P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P ikke klar.';

  @override
  String get searchLanguage => 'Søg sprog...';

  @override
  String get language => 'Sprog';

  @override
  String get forceEscapeSignOutTitle => 'TVANGE LOG UD?';

  @override
  String get forceEscapeSignOutContent =>
      'ADVARSEL: Alle enhedsdata vil blive slettet.';

  @override
  String get cancel => 'Annuller';

  @override
  String get wipeDevice => 'TØR ENHEDEN';

  @override
  String get accountDestructionAlertTitle => 'KONTOSLETTELSE';

  @override
  String get accountDestructionWarning =>
      'ADVARSEL: Enhedsdata og fjernbeskeder vil blive slettet.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITISK: Forkerte koder låser systemet. Brug din kontoadgangskode eller Emergency Escape.';

  @override
  String verificationSecurityKey(String code) {
    return 'Sikkerhedsnøgle: $code';
  }

  @override
  String get copyDigitsHint => 'Kopier de 5 cifre';

  @override
  String get codeMismatchNotice =>
      'Kode uoverensstemmelse. Indtast din hovedadgangskode eller vent 10 minutter.';

  @override
  String get accountPasswordLabel => 'Konto adgangskode';

  @override
  String get deleteEverythingPermanently => 'SLET ALT';

  @override
  String get escapeAndPurgeDeviceData => 'Undslip og slet data';

  @override
  String get addContact => 'Tilføj kontakt';

  @override
  String get addContactConfirmation => 'Vil du tilføje denne kontakt?';

  @override
  String get noMessagesYet => 'Ingen beskeder endnu';

  @override
  String get addNewContact => 'Ny kontakt';

  @override
  String get usernameLabel => 'Brugernavn';

  @override
  String get nicknameOptionalLabel => 'Kaldenavn (valgfrit)';

  @override
  String get add => 'Tilføj';

  @override
  String get usernameCannotBeEmpty => 'Brugernavn påkrævet';

  @override
  String contactAlreadyExists(String name) {
    return 'Kontakten \'$name\' findes allerede.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Bruger \'$name\' blev ikke fundet. Delt hemmelighed er ikke tilgængelig.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Tilføjet $name!';
  }

  @override
  String get contacts => 'Kontaktpersoner';

  @override
  String get noContactsYet => 'Ingen kontakter endnu';

  @override
  String get securityLockoutActive => 'Sikkerhedslåsning';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'For mange forsøg. Låst i $minutes min.';
  }

  @override
  String get acknowledge => 'Anerkend';

  @override
  String get accessBlocked => 'Adgang blokeret';

  @override
  String accessSuspended(int minutes) {
    return '5 mislykkede kampe. Suspenderet i $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Lås op: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Forsøg tilbage: $count';
  }

  @override
  String get secureKeyPasscode => 'Sikkerhedsadgangskode';

  @override
  String get warningHardwareLockout =>
      'ADVARSEL: Næste fejl låser sikkerheden.';

  @override
  String get abort => 'Afbryd';

  @override
  String get authenticate => 'Godkend';

  @override
  String get searchPipelinesHint => 'Søg i sikre forbindelser...';

  @override
  String get zeroPipelinesDiscovered => 'Ingen forbindelser fundet.';

  @override
  String get processingDecryption => 'Dekrypterer...';

  @override
  String get decrypting => 'Dekrypterer...';

  @override
  String get decryptionError => '[Dekrypteringsfejl]';

  @override
  String get cryptContainerSecure => 'CRYPT CONTAINER SIKKER';

  @override
  String get connectAnAccount => 'Tilslut konto';

  @override
  String get username => 'Brugernavn';

  @override
  String get password => 'Adgangskode';

  @override
  String get enterMasterSecurityPassword => 'Indtast din hovedadgangskode';

  @override
  String get pleaseFillAllFields => 'Udfyld alle felter';

  @override
  String get wrongUsernameOrPassword => 'Forkert brugernavn eller adgangskode';

  @override
  String loginError(String error) {
    return 'Login fejl: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Ingen konto? Tilmeld dig';

  @override
  String get myIdentity => 'Min identitet';

  @override
  String get scanToAddMe => 'Scan for at tilføje mig';

  @override
  String get shareProfileLink => 'Del profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Tilføj mig på CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Scan QR-kode';

  @override
  String get invalidCryptQrFormat => 'Ugyldig CRYPT QR-kode.';

  @override
  String get userScanned => 'Bruger scannet!';

  @override
  String addingUser(String username) {
    return 'Tilføjer $username...';
  }

  @override
  String get defaultUser => 'Bruger';

  @override
  String get createAccount => 'Opret konto';

  @override
  String get keepPasswordSecureHint =>
      'Hold det sikkert. Adgangskoden kan ikke ændres.';

  @override
  String get pleaseFillInAllFields => 'Udfyld alle felter';

  @override
  String get usernameExceedsLimit => 'Brugernavn max: 20 tegn';

  @override
  String get invalidUsernameCharacters => 'Brug kun bogstaver, tal, _ eller -.';

  @override
  String get weakPasswordNotice => 'Brug 8+ tegn, 1 tal, 1 stort bogstav.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Kunne ikke generere et unikt brugernavn.';

  @override
  String get accountCreated => 'Konto oprettet';

  @override
  String yourUsernameIs(String username) {
    return 'Dit brugernavn:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Brugernavnet \'$chosen\' er taget.\n\nDit brugernavn:\n\n$assigned\n\nGem det til login.';
  }

  @override
  String get continueText => 'Fortsæt';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Identitetsoprettelse mislykkedes: $error';
  }

  @override
  String get welcomeToCrypt => 'Velkommen til CRYPT';

  @override
  String get signupDescription =>
      'Opret et brugernavn og en adgangskode for at generere P2P-nøgler.';

  @override
  String get chooseAUsername => 'Vælg et brugernavn';

  @override
  String get usernameHelperText =>
      'Brug ikke dit rigtige navn. Et suffiks tilføjes, hvis det tages.';

  @override
  String get masterAuthenticationRequired => 'Hovedgodkendelse';

  @override
  String get verify => 'Bekræft';

  @override
  String get darkThemeMode => 'Mørkt tema';

  @override
  String get secureConversations => 'Sikre samtaler';

  @override
  String get noActiveConversations =>
      'Ingen aktive chats. Start en for at aktivere låse.';

  @override
  String get logout => 'Log ud';

  @override
  String get wipeDeviceAndEscape => 'TØR ENHEDEN';

  @override
  String get falsePassword => 'Forkert adgangskode';

  @override
  String accessSuspendedTimer(String time) {
    return 'Adgang suspenderet. Prøv igen i $time.';
  }

  @override
  String get selectSecureLockMethod => 'Vælg Låsemetode';

  @override
  String get selectSecureLockDescription =>
      'Lås med fingeraftryk eller 4-cifret pinkode?';

  @override
  String get fourDigitPin => '4-cifret pinkode';

  @override
  String get fingerprintUnlock => 'Fingeraftryk 🔓';

  @override
  String get supportSoloDeveloper => 'Support udvikler';

  @override
  String get supportIntro =>
      'Hej! 👋 Jeg er en solo-udvikler, der arbejder hårdt på CRYPT. Jeg har ikke et budget eller virksomhedsfinansiering. Jeg stoler helt på din ærlighed og empati for at blive ved med at forbedre appen og garantere INGEN ANNONCER FOR ALTID.';

  @override
  String get chooseSupportAmount => 'Vælg din pris (skyd for at understøtte):';

  @override
  String get poorGang => 'Jeg er en stakkels bande 🥀✌️';

  @override
  String get launchOfferMinimum => 'Minimum lanceringstilbud 🚀';

  @override
  String get buyMeCoffee => 'Køb mig en kaffe ☕';

  @override
  String get superSupporter => 'Superstøtte 🔥';

  @override
  String get feature => 'Feature';

  @override
  String get freeTier => 'Gratis niveau';

  @override
  String get premium => 'Præmie';

  @override
  String get chatLocks => 'Chat låse';

  @override
  String get maxOneRoom => 'Max 1 værelse';

  @override
  String get unlimited => 'Ubegrænset';

  @override
  String get biometrics => 'Biometri';

  @override
  String get disabled => '🚫 Deaktiveret';

  @override
  String supportWithSats(String amount) {
    return 'Support med $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ BOLT12 betalingstilbud • Tryk for at kopiere';

  @override
  String get boltOfferCopied => 'BOLT12 betalingstilbud kopieret';

  @override
  String get tapToCopyBoltOffer => 'Tryk for at kopiere BOLT12 betalingstilbud';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Enkle instruktioner til at låse op:';

  @override
  String unlockInstructions(String username) {
    return '1. Betal med Phoenix Wallet på Android (minimum 7.500 for at låse op - mere er altid værdsat).\n2. Tag et skærmbillede af din bekræftede transaktionsskærm.\n3. E-mail det skærmbillede til jounaidnadirmed@gmail.com og fortæl mig dit unikke kontobrugernavn: \'$username\', så jeg ved, hvem der har betalt.\n4. Indtast hvad som helst i feltet nedenfor for at gemme din anmodning på denne enhed:';
  }

  @override
  String get supportRequestHint =>
      'Indtast dit navn eller transaktionsoplysninger her...';

  @override
  String get maybeLater => 'Måske senere';

  @override
  String get submitProof => 'Indsend bevis';

  @override
  String get couldNotOpenWallet =>
      'Wallet kunne ikke åbnes. Kopier koden nedenfor.';

  @override
  String get proofSubmittedSnackbar =>
      'Bevis fremlagt. Manuel gennemgang: 24–48 timer (ekskl. weekender).';

  @override
  String get loadingChats => 'Indlæser chats...';

  @override
  String get noChatsYetTitle => 'Ingen chats endnu';

  @override
  String get noChatsYetHint =>
      'En chat starter, når du scanner den anden persons CRYPT QR-kode. Åbn din identitetsside for at dele din, så de kan scanne den.';

  @override
  String get scanQrToStartChat => 'Scan en QR-kode';

  @override
  String get noChatsMatchSearch => 'Ingen chats matcher din søgning';

  @override
  String get noChatsMatchSearchHint =>
      'Prøv et andet navn, eller ryd søgningen for at se hver chat.';

  @override
  String get requestSentTitle => 'Forespørgsel sendt';

  @override
  String requestSentBody(String username) {
    return 'Din anmodning gik til $username. Vent venligst, mens de accepterer det.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chatten åbner, så snart de accepterer. Hold CRYPT åben på denne enhed, så du ikke går glip af den.';

  @override
  String get requestSentGotIt => 'Forstår det';

  @override
  String get scanCouldNotReadCode =>
      'Den kode kunne ikke læses. Scan en CRYPT QR-kode.';

  @override
  String get scanMissingTheirIdentity =>
      'Den kode mangler personens identitet. Scan koden fra deres identitetsside.';

  @override
  String get scanOwnIdentityMissing =>
      'Din egen krypteringsnøgle mangler. Log ud og ind igen, og scan derefter igen.';

  @override
  String get noLightningWalletFound =>
      'Ingen Lightning-pung fundet. Installer en, eller kopier adressen og indsæt den i en tegnebog.';

  @override
  String get settingsSectionAppearance => 'Udseende';

  @override
  String get settingsSectionPrivacy => 'Privatliv og sikkerhed';

  @override
  String get settingsSectionPremium => 'Præmie';

  @override
  String get settingsSectionHelp => 'Hjælp og lovlig';

  @override
  String get settingsSectionAdministration => 'Administration';

  @override
  String get settingsSectionAccount => 'Konto';

  @override
  String get settingsProtectTitle =>
      'Beskyt indstillinger med hovedadgangskode';

  @override
  String get settingsProtectSubtitle =>
      'Kræv adgangskode for at få adgang til indstillinger';

  @override
  String get chatLockSetPinSubtitle =>
      'Tryk for at indstille din egen pinkode til denne chat';

  @override
  String get premiumTileTitle => 'Få Lifetime Premium';

  @override
  String get premiumActiveSubtitle => 'Premium er slået til for din konto';

  @override
  String get premiumPendingSubtitle =>
      'Venter på, at en administrator gennemgår dit skærmbillede';

  @override
  String get premiumHowItWorks => 'Sådan fungerer premium';

  @override
  String get reportProblemTitle => 'Rapporter et problem';

  @override
  String get reportProblemSubtitle => 'Bugs, misbrug eller spam';

  @override
  String get adminAccessTitle => 'Admin adgang';

  @override
  String get adminAccessSubtitle =>
      'Indtast din administratorkode for at åbne panelet';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — egen kode, kun denne chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount én gang med din Lightning-pung, og send derefter et skærmbillede';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Dit skærmbillede er i. En administrator tjekker det, og premium tænder for din konto inden for $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Betal $amount med $method eller $wallet.\n2. Skærmbillede af betalingsbekræftelsen.\n3. Send det fra Indsend betalingsbevis.\n4. Premium tænder og forbliver tændt hele livet.\n\nCRYPT er bygget af en solo-udvikler, og dette er hele tilbuddet: én betaling, intet abonnement.';
  }

  @override
  String get reportIntro =>
      'Fortæl os, hvad der skete. Hvis du rapporterer en anden person, skal du tilføje vedkommendes brugernavn, så vi kan handle på den rigtige konto.';

  @override
  String get reportSent => 'Rapport sendt. Tak.';

  @override
  String get reportSendFailed => 'Rapporten kunne ikke sendes.';

  @override
  String get reportTypeLabel => 'Type rapport';

  @override
  String get reportCategoryBug => 'Bug';

  @override
  String get reportCategoryAbuse => 'Misbrug';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Andet';

  @override
  String get reportUsernameLabel => 'Deres brugernavn (valgfrit)';

  @override
  String get reportUsernameHint => 'f.eks. nogen_du_vil_anmeldes';

  @override
  String get reportDetailsLabel => 'Hvad skete der?';

  @override
  String get reportScreenshotsLabel => 'Skærmbilleder';

  @override
  String get reportAddScreenshot => 'Tilføj skærmbillede';

  @override
  String get reportSendButton => 'Send rapport';

  @override
  String get reportPrivacyNote =>
      'Rapporter gennemgås af en administrator. Skærmbilleder gemmes privat og er kun synlige for moderatorer.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount én gang, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Intet abonnement og intet at forny. Betal med $method, send et skærmbillede af bekræftelsen, og premium slås til inden for $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT er bygget af en solo-udvikler. Premium er det, der holder den reklamefri og aktivt vedligeholdt.';

  @override
  String get premiumStepPay => 'Betal med din pung';

  @override
  String get premiumLightningAddressLabel => 'Lynadresse';

  @override
  String get premiumOpenWallet => 'Åben tegnebog';

  @override
  String get premiumCopyAddress => 'Kopiér adresse';

  @override
  String get premiumWorksWith =>
      'Fungerer med Phoenix og enhver anden Lightning-pung.';

  @override
  String get premiumStepScreenshot => 'Send dit skærmbillede';

  @override
  String get premiumScreenshotHint =>
      'Tag et skærmbillede af betalingsbekræftelsen i din Lightning-pung og vedhæft det nedenfor.';

  @override
  String get premiumAttachScreenshot => 'Vedhæft skærmbillede';

  @override
  String get premiumReplaceScreenshot => 'Udskift skærmbillede';

  @override
  String get premiumStepAmount => 'Bekræft beløbet';

  @override
  String get premiumAmountLabel => 'Beløb, du har betalt (USD)';

  @override
  String get premiumNoteLabel => 'Bemærk (valgfrit)';

  @override
  String get premiumSendProof => 'Send mit bevis';

  @override
  String get premiumAddressCopied => 'Lightning-adressen er kopieret.';

  @override
  String get premiumAttachConfirmation =>
      'Vedhæft et skærmbillede af din betalingsbekræftelse.';

  @override
  String get premiumSendProofFailed => 'Kunne ikke sende betalingsbeviset.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Mindst $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktivering tager $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Bevis modtaget. Premium er slået til inden for $window.';
  }

  @override
  String get premiumTableFeature => 'Feature';

  @override
  String get premiumTableFree => 'Gratis';

  @override
  String get premiumTablePremium => 'Præmie';

  @override
  String get premiumTableEncrypted => 'Krypteret peer-to-peer-meddelelser';

  @override
  String get premiumTableMessagesStay => 'Beskeder bliver på dine enheder';

  @override
  String get premiumTableChatLocks => 'Chats låst med din egen pinkode';

  @override
  String get premiumTableFingerprint => 'Lås op med fingeraftryk eller ansigt';

  @override
  String get premiumTablePrice => 'Pris';

  @override
  String get premiumTableAccess => 'Adgang';

  @override
  String get premiumTableIncluded => 'Inkluderet';

  @override
  String get premiumTableOneChat => '1 samtale';

  @override
  String get premiumTableUnlimited => 'Ubegrænset';

  @override
  String get premiumTableNotIncluded => 'Ikke inkluderet';

  @override
  String get premiumTableFreeValue => 'Gratis';

  @override
  String get premiumTableWhileFree => 'Mens appen er gratis';

  @override
  String get premiumTableLifetime => 'Livstid';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Én betaling på $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Én betaling på $amount og præmie er din for livet. Der er intet abonnement og intet at forny.';
  }

  @override
  String get settingsSaveFailed =>
      'Kunne ikke gemme denne indstilling. Prøv igen.';

  @override
  String get settingsLockFailed => 'Kunne ikke låse denne chat. Prøv igen.';

  @override
  String get settingsUnlockFailed =>
      'Kunne ikke låse denne chat op. Prøv igen.';

  @override
  String pinSetTitle(String chat) {
    return 'Indstil en pinkode til $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Bekræft PIN-koden for $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Denne PIN-kode åbner kun $chat. Hver chat har sin egen PIN-kode, valgt af dig. Der er ingen enkelt kode til appen.';
  }

  @override
  String get pinMismatch => 'PIN-koden matchede ikke. Lås ikke aktiveret.';

  @override
  String get biometricNotSetUp =>
      'Der er ikke konfigureret noget fingeraftryk eller ansigtslås på denne enhed.';

  @override
  String get biometricVerifyFailed =>
      'Kunne ikke bekræfte, at det er dig på denne enhed.';

  @override
  String get lightningAddressCopied =>
      'Lightning-adressen er kopieret. Indsæt det i en pung for at betale.';

  @override
  String get accountSuspended => 'Konto suspenderet';

  @override
  String get premiumLifetimeAccess => 'Livstid Premium Adgang';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Betal $amount fra $method til Lightning-adressen ovenfor.';
  }

  @override
  String get premiumActivationStep2 =>
      'Tag et skærmbillede af betalingsbekræftelsen og send den ind som dit betalingsbevis.';

  @override
  String get pinFourDigits => 'Indtast præcis 4 cifre.';

  @override
  String get scanOwnCode =>
      'Det er din egen kode. Scan en andens CRYPT-kode for at starte en chat med vedkommende.';

  @override
  String get couldNotGenerateQrImage => 'Kunne ikke generere QR-billede';

  @override
  String get conversationUpdateFailed =>
      'Samtaleopdatering mislykkedes. Prøv igen.';

  @override
  String get conversationCreationFailed =>
      'Samtaleoprettelse mislykkedes. Prøv igen.';

  @override
  String get accountSuspendedByAdmin =>
      'Denne konto er blevet suspenderet af en administrator.';

  @override
  String get conversationRequestFailedTitle => 'Kunne ikke oprette forbindelse';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Din konto mangler et brugernavn. Log ud og ind igen, og prøv derefter igen.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Din egen krypteringsnøgle mangler. Log ud og ind igen, og prøv derefter igen.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Den kode matcher ikke denne forbindelse. Scan koden fra deres identitetsside igen.';

  @override
  String get conversationRequestFailedSignaling =>
      'Kunne ikke nå serveren for at acceptere denne anmodning. Tjek din forbindelse, og prøv igen.';

  @override
  String get premiumYourLightningWallet => 'din Lightning-pung';

  @override
  String get premiumActivationWindow => '24-48 timer (ekskl. weekender)';

  @override
  String get premiumLockLimitMessage =>
      'Din gratis konto låser allerede én chat. Premium låser hver chat, du har, og lader hver enkelt åbne med dit fingeraftryk eller ansigt i stedet for en pinkode.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Betal $amount med din pung';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Tryk for at kopiere Lightning-adressen';

  @override
  String get fingerprintPremiumNote =>
      'Oplåsning af fingeraftryk er en førsteklasses funktion. Uanset hvad, hører den kode, du har angivet, kun til denne ene chat.';

  @override
  String get thisChat => 'denne chat';

  @override
  String get directP2pEncrypted => 'Direkte P2P · end-to-end krypteret';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Direkte P2P · stoppede ved trin $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Direkte P2P · trin $step af $total';
  }

  @override
  String get handshakeStepIdentity => 'Identitet';

  @override
  String get handshakeStepPeer => 'Partnere';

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
  String get tracePeerReady => 'peer-forbindelse klar';

  @override
  String get traceChannelOpen => 'DATAKANAL ÅBEN';

  @override
  String traceOfferSent(String username) {
    return 'tilbud sendt til $username';
  }

  @override
  String get traceHandshakeFailed => 'håndtryk mislykkedes, genopbygning';

  @override
  String get traceOfferReceived => 'tilbud modtaget';

  @override
  String get traceAnswerSent => 'svar sendt';

  @override
  String get traceAnswerApplying => 'svar modtaget og anvendt';

  @override
  String get traceAnswerApplied => 'svar anvendt';

  @override
  String get traceCandidateReceived => 'kandidat modtaget';

  @override
  String get reportValidationTooShort =>
      'Beskriv venligst problemet med mindst 10 tegn.';

  @override
  String get reportValidationTooLong =>
      'Hold venligst beskrivelsen under 4000 tegn.';

  @override
  String get reportValidationInvalidUsername =>
      'Det brugernavn indeholder tegn, der ikke er tilladt.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Du kan højst vedhæfte 4 skærmbilleder.';

  @override
  String get reportValidationEmpty => 'Intet at rapportere.';

  @override
  String get proofValidationEmpty => 'Intet at indsende.';

  @override
  String get proofValidationAmountMissing =>
      'Indtast det beløb, du har betalt.';

  @override
  String get proofValidationAmountBelowMin => 'Minimumsbetalingen er \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Det beløb er for stort.';

  @override
  String get proofValidationAmountInvalid =>
      'Det beløb er ikke et gyldigt tal.';

  @override
  String get proofValidationMethodMissing => 'Vælg, hvordan du har betalt.';

  @override
  String get proofValidationReferenceMissing =>
      'Indtast transaktionsreferencen fra din kvittering.';

  @override
  String get proofValidationReferenceTooLong => 'Den reference er for lang.';

  @override
  String get proofValidationNoteTooLong =>
      'Hold venligst noten under 500 tegn.';

  @override
  String get chatLockBiometricFailed =>
      'Denne chat er låst med dit fingeraftryk eller ansigtslås, og denne kontrol bestod ikke. Slå låsen fra i Indstillinger, hvis du har brug for at komme ind uden den.';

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

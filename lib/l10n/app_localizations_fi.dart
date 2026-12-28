// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Ehdot';

  @override
  String get settingsTermsAndConditions => 'Ehdot';

  @override
  String get termsIntro =>
      'CRYPT on varhaisen vaiheen sovellus, joka yhdistää ihmiset suoraan keskusteluihin. Olet vastuussa sovelluksen asianmukaisesta käytöstä ja tilisi kirjautumistietojen turvaamisesta.';

  @override
  String get termsConnectivity =>
      'CRYPT käyttää online-palveluita auttaakseen laitteita löytämään ja muodostamaan yhteyksiä. Saatavuus ja yhteyden käyttäytyminen voivat muuttua sovelluksen kehittyessä. Älä luota CRYPTiin ainoana viestintävälineenäsi.';

  @override
  String get termsAgreement =>
      'Jatkamalla vahvistat, että olet lukenut ja hyväksyt CRYPTin käytön näiden ehtojen mukaisesti.';

  @override
  String get agreeTerms => 'Hyväksyn käyttöehdot';

  @override
  String get agreeAndContinue => 'Samaa mieltä ja jatka';

  @override
  String get beforeYouStart => 'Ennen kuin aloitat';

  @override
  String get connected => 'Yhdistetty';

  @override
  String get connectFirstThenChat => 'Yhdistä ensin ja keskustele sitten';

  @override
  String get betaIntro =>
      'CRYPT on varhainen beta-versio, joten kokemus saattaa parantua tulevissa versioissa.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT toimii kuin radiopuhelin: molempien on oltava online-tilassa ja CRYPT avoinna samanaikaisesti yhteyden muodostamiseksi.';

  @override
  String get howToUseCrypt =>
      'Kuinka käyttää CRYPTiä:\n1. Skannaa toisen henkilön CRYPT QR-koodi.\n2. Molemmat ihmiset tarvitsevat CRYPTin avoimen ja online-tilassa.\n3. Odota, kun CRYPT muodostaa P2P-yhteyden.\n4. Odota, että \"Yhdistetään...\"-tila katoaa ja yhteys on muodostettu.\n5. Kun yhteys on muodostettu, voit aloittaa keskustelun.';

  @override
  String get messageStorageExplanation =>
      'Viestisi on suunniteltu kulkemaan suoraan yhdistettyjen laitteiden välillä. CRYPT ei tallenna chat-viestejäsi palvelimillemme. Palvelin auttaa tällä hetkellä yhteyden ja signaloinnin kanssa, eikä chat-historiaa tallenneta palvelimelle. Jos toinen henkilö on offline-tilassa, nykyistä P2P-yhteyttä ei voida muodostaa.';

  @override
  String get settingsAndSupportExplanation =>
      'Vieraile asetuksissa muokataksesi CRYPT-kokemustasi. Lisää mukautusvaihtoehtoja on tulossa pian.\n\nHaluatko tukea CRYPTiä? Lahjoitusvaihtoehdon löydät asetuksista.';

  @override
  String get saving => 'Tallennetaan...';

  @override
  String get continueToCrypt => 'Jatka CRYPTiin';

  @override
  String get showSplashScreen => 'Näytä aloitusnäyttö';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get connectionFailed => 'Yhteys epäonnistui';

  @override
  String get connectionFailedDetails =>
      'Yhteys epäonnistui. Molempien laitteiden on oltava online-tilassa ja CRYPT on avoinna yhteyden muodostamiseksi.';

  @override
  String get gallery => 'Galleria';

  @override
  String get alignQrCode => 'TAHDISTA QR-KOODI';

  @override
  String get scanFromGallery => 'SKANNA GALLERIASTA';

  @override
  String get couldNotScanImage => 'Kuvaa ei voitu skannata.';

  @override
  String couldNotShareQrCode(String error) {
    return 'QR-koodia ei voitu jakaa: $error';
  }

  @override
  String newContact(String username) {
    return 'Uusi yhteystieto: $username';
  }

  @override
  String get publicEncryptionKeyMissing => 'Julkinen salausavaimesi puuttuu.';

  @override
  String get contactEncryptionKeyMissing =>
      'Yhteystietojen salausavain puuttuu.';

  @override
  String get localEncryptionKeyMissing => 'Paikallinen salausavain puuttuu.';

  @override
  String get noQrCodeFound => 'Tästä kuvasta ei löydy QR-koodia.';

  @override
  String get shareQrCode => 'Jaa QR-koodi';

  @override
  String get welcome => 'Tervetuloa';

  @override
  String get login => 'Kirjaudu sisään';

  @override
  String get signup => 'Rekisteröidy';

  @override
  String get settings => 'Asetukset';

  @override
  String get chats => 'Chatit';

  @override
  String get typeMessage => 'Kirjoita viesti...';

  @override
  String get send => 'Lähetä';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Yhdistetään...';

  @override
  String get connectingP2p => 'Yhdistetään P2P:hen...';

  @override
  String get p2pConnectionNotReady => 'P2P ei ole valmis.';

  @override
  String get searchLanguage => 'Hae kieli...';

  @override
  String get language => 'Kieli';

  @override
  String get forceEscapeSignOutTitle => 'PAKKO KIRJAUDU ULOS?';

  @override
  String get forceEscapeSignOutContent =>
      'VAROITUS: Kaikki laitteen tiedot poistetaan.';

  @override
  String get cancel => 'Peruuta';

  @override
  String get wipeDevice => 'PYYHI LAITE';

  @override
  String get accountDestructionAlertTitle => 'TILIN POISTAMINEN';

  @override
  String get accountDestructionWarning =>
      'VAROITUS: Laitteen tiedot ja etäviestit poistetaan.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRIITTINEN: Väärät koodit lukitsevat järjestelmän. Käytä tilisi salasanaa tai Emergency Escapea.';

  @override
  String verificationSecurityKey(String code) {
    return 'Suojausavain: $code';
  }

  @override
  String get copyDigitsHint => 'Kopioi 5 numeroa';

  @override
  String get codeMismatchNotice =>
      'Koodi ei täsmää. Anna pääsalasanasi tai odota 10 minuuttia.';

  @override
  String get accountPasswordLabel => 'Tilin salasana';

  @override
  String get deleteEverythingPermanently => 'POISTA KAIKKI';

  @override
  String get escapeAndPurgeDeviceData => 'Paeta ja poista tiedot';

  @override
  String get addContact => 'Lisää yhteystieto';

  @override
  String get addContactConfirmation => 'Lisätäänkö tämä yhteystieto?';

  @override
  String get noMessagesYet => 'Ei viestejä vielä';

  @override
  String get addNewContact => 'Uusi yhteystieto';

  @override
  String get usernameLabel => 'Käyttäjätunnus';

  @override
  String get nicknameOptionalLabel => 'Lempinimi (valinnainen)';

  @override
  String get add => 'Lisää';

  @override
  String get usernameCannotBeEmpty => 'Käyttäjätunnus vaaditaan';

  @override
  String contactAlreadyExists(String name) {
    return 'Yhteystieto \'$name\' on jo olemassa.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Käyttäjää \'$name\' ei löydy. Jaettu salaisuus ei ole käytettävissä.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Lisätty $name!';
  }

  @override
  String get contacts => 'Yhteystiedot';

  @override
  String get noContactsYet => 'Ei vielä yhteystietoja';

  @override
  String get securityLockoutActive => 'Turvalukitus';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Liikaa yrityksiä. Lukittu $minutes min.';
  }

  @override
  String get acknowledge => 'Tunnusta';

  @override
  String get accessBlocked => 'Pääsy Estetty';

  @override
  String accessSuspended(int minutes) {
    return '5 epäonnistunutta ottelua. Keskeytetty $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Avaa lukitus: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Yrityksiä jäljellä: $count';
  }

  @override
  String get secureKeyPasscode => 'Turvallisuussalasana';

  @override
  String get warningHardwareLockout =>
      'VAROITUS: Seuraava vika lukitsee suojauksen.';

  @override
  String get abort => 'Keskeytä';

  @override
  String get authenticate => 'Todentaa';

  @override
  String get searchPipelinesHint => 'Etsi suojattuja yhteyksiä...';

  @override
  String get zeroPipelinesDiscovered => 'Yhteyksiä ei löytynyt.';

  @override
  String get processingDecryption => 'Puretaan salausta...';

  @override
  String get decrypting => 'Puretaan salausta...';

  @override
  String get decryptionError => '[Salauksen purkuvirhe]';

  @override
  String get cryptContainerSecure => 'CRYPT SÄILIÖ TURVALLINEN';

  @override
  String get connectAnAccount => 'Yhdistä tili';

  @override
  String get username => 'Käyttäjätunnus';

  @override
  String get password => 'Salasana';

  @override
  String get enterMasterSecurityPassword => 'Anna pääsalasanasi';

  @override
  String get pleaseFillAllFields => 'Täytä kaikki kentät';

  @override
  String get wrongUsernameOrPassword => 'Väärä käyttäjätunnus tai salasana';

  @override
  String loginError(String error) {
    return 'Kirjautumisvirhe: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Ei tiliä? Rekisteröidy';

  @override
  String get myIdentity => 'Minun Identiteettini';

  @override
  String get scanToAddMe => 'Skannaa lisätäksesi minut';

  @override
  String get shareProfileLink => 'Jaa profiili';

  @override
  String addMeOnCrypt(String link) {
    return 'Lisää minut CRYPTiin!\n\n$link';
  }

  @override
  String get scanQr => 'Skannaa QR';

  @override
  String get invalidCryptQrFormat => 'Virheellinen CRYPT QR-koodi.';

  @override
  String get userScanned => 'Käyttäjä skannattu!';

  @override
  String addingUser(String username) {
    return 'Lisätään $username...';
  }

  @override
  String get defaultUser => 'Käyttäjä';

  @override
  String get createAccount => 'Luo tili';

  @override
  String get keepPasswordSecureHint =>
      'Pidä se turvassa. Salasanaa ei voi vaihtaa.';

  @override
  String get pleaseFillInAllFields => 'Täytä kaikki kentät';

  @override
  String get usernameExceedsLimit => 'Käyttäjätunnus max: 20 merkkiä';

  @override
  String get invalidUsernameCharacters =>
      'Käytä vain kirjaimia, numeroita, _ tai -.';

  @override
  String get weakPasswordNotice =>
      'Käytä yli 8 merkkiä, 1 numeroa, 1 isoa kirjainta.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Yksilöllistä käyttäjätunnusta ei voitu luoda.';

  @override
  String get accountCreated => 'Tili luotu';

  @override
  String yourUsernameIs(String username) {
    return 'Käyttäjätunnuksesi:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Käyttäjätunnus \'$chosen\' on varattu.\n\nKäyttäjätunnuksesi:\n\n$assigned\n\nSäilytä se kirjautumista varten.';
  }

  @override
  String get continueText => 'Jatka';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Identiteetin luominen epäonnistui: $error';
  }

  @override
  String get welcomeToCrypt => 'Tervetuloa CRYPTiin';

  @override
  String get signupDescription =>
      'Luo käyttäjätunnus ja salasana P2P-avainten luomiseksi.';

  @override
  String get chooseAUsername => 'Valitse käyttäjätunnus';

  @override
  String get usernameHelperText =>
      'Älä käytä oikeaa nimeäsi. Lisätään pääte, jos se otetaan.';

  @override
  String get masterAuthenticationRequired => 'Päätunnistautuminen';

  @override
  String get verify => 'Vahvista';

  @override
  String get darkThemeMode => 'Tumma teema';

  @override
  String get secureConversations => 'Turvalliset keskustelut';

  @override
  String get noActiveConversations =>
      'Ei aktiivisia keskusteluja. Käynnistä yksi ottaaksesi lukitukset käyttöön.';

  @override
  String get logout => 'Kirjaudu ulos';

  @override
  String get wipeDeviceAndEscape => 'PYYHI LAITE';

  @override
  String get falsePassword => 'Väärä salasana';

  @override
  String accessSuspendedTimer(String time) {
    return 'Pääsy keskeytetty. Yritä uudelleen $time:ssä.';
  }

  @override
  String get selectSecureLockMethod => 'Valitse Lukitustapa';

  @override
  String get selectSecureLockDescription =>
      'Lukitaanko sormenjäljellä tai 4-numeroisella PIN-koodilla?';

  @override
  String get fourDigitPin => '4-numeroinen PIN-koodi';

  @override
  String get fingerprintUnlock => 'Sormenjälki 🔓';

  @override
  String get supportSoloDeveloper => 'Tuki kehittäjä';

  @override
  String get supportIntro =>
      'Hei! 👋 Olen yksin kehittäjä, joka työskentelee lujasti CRYPT:n parissa. Minulla ei ole budjettia tai yritysrahoitusta. Luotan täysin rehellisyytesi ja empatiaasi jatkaaksesi sovelluksen parantamista ja takaan, että EI MAINOKSIA IKÄIN.';

  @override
  String get chooseSupportAmount => 'Valitse hintasi (liukumalla tukeen):';

  @override
  String get poorGang => 'Olen köyhä porukka 🥀✌️';

  @override
  String get launchOfferMinimum => 'Aloitustarjouksen vähimmäismäärä 🚀';

  @override
  String get buyMeCoffee => 'Osta minulle kahvia ☕';

  @override
  String get superSupporter => 'Super tukija 🔥';

  @override
  String get feature => 'Ominaisuus';

  @override
  String get freeTier => 'Ilmainen taso';

  @override
  String get premium => 'Premium';

  @override
  String get chatLocks => 'Chatin lukot';

  @override
  String get maxOneRoom => 'Max 1 huone';

  @override
  String get unlimited => 'Rajoittamaton';

  @override
  String get biometrics => 'Biometriset tiedot';

  @override
  String get disabled => '🚫 Estetty';

  @override
  String supportWithSats(String amount) {
    return 'Tuki $amount satsilla (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ BOLT12-maksutarjous • Kopioi napauttamalla';

  @override
  String get boltOfferCopied => 'BOLT12 maksutarjous kopioitu';

  @override
  String get tapToCopyBoltOffer => 'Kopioi BOLT12-maksutarjous napauttamalla';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Yksinkertaiset ohjeet lukituksen avaamiseen:';

  @override
  String unlockInstructions(String username) {
    return '1. Maksa Phoenix Walletilla Androidissa (vähintään 7 500 lukituksen avaamiseen – lisää arvostetaan aina).\n2. Ota kuvakaappaus onnistuneen tapahtuman vahvistusnäytöstä.\n3. Lähetä kuvakaappaus sähköpostitse osoitteeseen jounaidnadirmed@gmail.com ja kerro minulle yksilöllinen tilisi käyttäjänimi: $username, jotta tiedän, kuka maksoi.\n4. Kirjoita mitä tahansa alla olevaan kenttään tallentaaksesi pyyntösi tälle laitteelle:';
  }

  @override
  String get supportRequestHint =>
      'Kirjoita nimesi tai tapahtumatietosi tähän...';

  @override
  String get maybeLater => 'Ehkä myöhemmin';

  @override
  String get submitProof => 'Lähetä todiste';

  @override
  String get couldNotOpenWallet =>
      'Lompakkoa ei voitu avata. Kopioi alla oleva koodi.';

  @override
  String get proofSubmittedSnackbar =>
      'Todiste toimitettu. Manuaalinen tarkistus: 24–48 tuntia (ei viikonloppuisin).';

  @override
  String get loadingChats => 'Ladataan keskusteluja...';

  @override
  String get noChatsYetTitle => 'Ei vielä keskusteluja';

  @override
  String get noChatsYetHint =>
      'Chat alkaa, kun skannaat toisen henkilön CRYPT QR-koodin. Avaa henkilöllisyyssivusi jakaaksesi omasi, jotta he voivat skannata sen.';

  @override
  String get scanQrToStartChat => 'Skannaa QR-koodi';

  @override
  String get noChatsMatchSearch => 'Yksikään chat ei vastaa hakuasi';

  @override
  String get noChatsMatchSearchHint =>
      'Kokeile toista nimeä tai tyhjennä haku nähdäksesi kaikki keskustelut.';

  @override
  String get requestSentTitle => 'Pyyntö lähetetty';

  @override
  String requestSentBody(String username) {
    return 'Pyyntösi meni $username:lle. Odota, kun he hyväksyvät sen.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chat avautuu heti, kun he hyväksyvät. Pidä CRYPT auki tällä laitteella, jotta et menetä sitä.';

  @override
  String get requestSentGotIt => 'Selvä';

  @override
  String get scanCouldNotReadCode =>
      'Tätä koodia ei voitu lukea. Skannaa CRYPT QR-koodi.';

  @override
  String get scanMissingTheirIdentity =>
      'Tästä koodista puuttuu henkilön henkilöllisyys. Skannaa koodi heidän henkilöllisyyssivultaan.';

  @override
  String get scanOwnIdentityMissing =>
      'Oma salausavaimesi puuttuu. Kirjaudu ulos ja takaisin sisään ja skannaa sitten uudelleen.';

  @override
  String get noLightningWalletFound =>
      'Lightning-lompakkoa ei löytynyt. Asenna sellainen tai kopioi osoite ja liitä se lompakkoon.';

  @override
  String get settingsSectionAppearance => 'Ulkonäkö';

  @override
  String get settingsSectionPrivacy => 'Yksityisyys ja turvallisuus';

  @override
  String get settingsSectionPremium => 'Premium';

  @override
  String get settingsSectionHelp => 'Apua ja lakia';

  @override
  String get settingsSectionAdministration => 'Hallinto';

  @override
  String get settingsSectionAccount => 'Tili';

  @override
  String get settingsProtectTitle => 'Suojaa asetukset pääsalasanalla';

  @override
  String get settingsProtectSubtitle => 'Vaadi salasana päästäksesi asetuksiin';

  @override
  String get chatLockSetPinSubtitle =>
      'Napauta asettaaksesi oman PIN-koodisi tälle chatille';

  @override
  String get premiumTileTitle => 'Hanki Lifetime Premium';

  @override
  String get premiumActiveSubtitle => 'Premium on käytössä tililläsi';

  @override
  String get premiumPendingSubtitle =>
      'Odotetaan, että järjestelmänvalvoja tarkistaa kuvakaappauksesi';

  @override
  String get premiumHowItWorks => 'Kuinka premium toimii';

  @override
  String get reportProblemTitle => 'Ilmoita ongelmasta';

  @override
  String get reportProblemSubtitle => 'Virheitä, väärinkäyttöä tai roskapostia';

  @override
  String get adminAccessTitle => 'Järjestelmänvalvojan käyttöoikeudet';

  @override
  String get adminAccessSubtitle =>
      'Avaa paneeli antamalla järjestelmänvalvojakoodisi';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — oma koodi, vain tämä chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount kerran Lightning-lompakollasi ja lähetä sitten kuvakaappaus';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Kuvakaappaus on saapunut. Järjestelmänvalvoja tarkistaa sen ja Premium kytkeytyy päälle tilillesi $window:n sisällä.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Maksa $amount $method:llä tai $wallet:llä.\n2. Kuvakaappaus maksuvahvistuksesta.\n3. Lähetä se Lähetä maksutositteesta.\n4. Premium kytkeytyy päälle ja pysyy päällä koko elämän.\n\nCRYPT on yksin kehittäjä, ja tämä on koko tarjous: yksi maksu, ei tilausta.';
  }

  @override
  String get reportIntro =>
      'Kerro meille mitä tapahtui. Jos ilmoitat toisesta henkilöstä, lisää hänen käyttäjätunnuksensa, jotta voimme toimia oikean tilin suhteen.';

  @override
  String get reportSent => 'Raportti lähetetty. Kiitos.';

  @override
  String get reportSendFailed => 'Raporttia ei voitu lähettää.';

  @override
  String get reportTypeLabel => 'Raportin tyyppi';

  @override
  String get reportCategoryBug => 'Bug';

  @override
  String get reportCategoryAbuse => 'Väärinkäyttö';

  @override
  String get reportCategorySpam => 'Roskaposti';

  @override
  String get reportCategoryOther => 'Muut';

  @override
  String get reportUsernameLabel => 'Heidän käyttäjätunnuksensa (valinnainen)';

  @override
  String get reportUsernameHint => 'esim. joku_haluat_ilmoitti';

  @override
  String get reportDetailsLabel => 'Mitä tapahtui?';

  @override
  String get reportScreenshotsLabel => 'Kuvakaappauksia';

  @override
  String get reportAddScreenshot => 'Lisää kuvakaappaus';

  @override
  String get reportSendButton => 'Lähetä raportti';

  @override
  String get reportPrivacyNote =>
      'Ylläpitäjä tarkistaa raportit. Kuvakaappaukset tallennetaan yksityisesti, ja ne näkyvät vain valvojille.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount kerran, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Ei tilausta eikä uusittavaa. Maksa $method:llä, lähetä kuvakaappaus vahvistuksesta, ja premium kytketään päälle $window:n sisällä.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT on yksin kehittäjä. Premium pitää sen ilman mainoksia ja sitä ylläpidetään aktiivisesti.';

  @override
  String get premiumStepPay => 'Maksa lompakollasi';

  @override
  String get premiumLightningAddressLabel => 'Salaman osoite';

  @override
  String get premiumOpenWallet => 'Avaa lompakko';

  @override
  String get premiumCopyAddress => 'Kopioi osoite';

  @override
  String get premiumWorksWith =>
      'Toimii Phoenixin ja muiden Lightning-lompakoiden kanssa.';

  @override
  String get premiumStepScreenshot => 'Lähetä kuvakaappaus';

  @override
  String get premiumScreenshotHint =>
      'Ota kuvakaappaus maksuvahvistuksesta Lightning-lompakossasi ja liitä se alle.';

  @override
  String get premiumAttachScreenshot => 'Liitä kuvakaappaus';

  @override
  String get premiumReplaceScreenshot => 'Vaihda kuvakaappaus';

  @override
  String get premiumStepAmount => 'Vahvista summa';

  @override
  String get premiumAmountLabel => 'Maksamasi summa (USD)';

  @override
  String get premiumNoteLabel => 'Huomautus (valinnainen)';

  @override
  String get premiumSendProof => 'Lähetä todisteeni';

  @override
  String get premiumAddressCopied => 'Lightning-osoite kopioitu.';

  @override
  String get premiumAttachConfirmation =>
      'Liitä kuvakaappaus maksuvahvistuksestasi.';

  @override
  String get premiumSendProofFailed => 'Maksutodistusta ei voitu lähettää.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Vähintään $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktivointi kestää $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Todistus vastaanotettu. Premium kytketään päälle $window:n sisällä.';
  }

  @override
  String get premiumTableFeature => 'Ominaisuus';

  @override
  String get premiumTableFree => 'Ilmainen';

  @override
  String get premiumTablePremium => 'Premium';

  @override
  String get premiumTableEncrypted => 'Salattu vertaisviestintä';

  @override
  String get premiumTableMessagesStay => 'Viestit pysyvät laitteillasi';

  @override
  String get premiumTableChatLocks => 'Chatit lukittu omalla PIN-koodillasi';

  @override
  String get premiumTableFingerprint =>
      'Avaa lukitus sormenjäljellä tai kasvoilla';

  @override
  String get premiumTablePrice => 'Hinta';

  @override
  String get premiumTableAccess => 'Pääsy';

  @override
  String get premiumTableIncluded => 'Mukana';

  @override
  String get premiumTableOneChat => '1 keskustelu';

  @override
  String get premiumTableUnlimited => 'Rajoittamaton';

  @override
  String get premiumTableNotIncluded => 'Ei sisälly';

  @override
  String get premiumTableFreeValue => 'Ilmainen';

  @override
  String get premiumTableWhileFree => 'Kun sovellus on ilmainen';

  @override
  String get premiumTableLifetime => 'Elinikäinen';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Yksi maksu $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Yksi maksu $amount ja palkkio on sinun koko elämäsi. Tilausta ei ole eikä uusittavaa ole.';
  }

  @override
  String get settingsSaveFailed =>
      'Asetusta ei voitu tallentaa. Yritä uudelleen.';

  @override
  String get settingsLockFailed =>
      'Tätä keskustelua ei voitu lukita. Yritä uudelleen.';

  @override
  String get settingsUnlockFailed =>
      'Tätä keskustelua ei voitu avata. Yritä uudelleen.';

  @override
  String pinSetTitle(String chat) {
    return 'Aseta PIN-koodi $chat:lle';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Vahvista $chat:n PIN-koodi';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Tämä PIN-koodi avaa vain $chat:n. Jokaisella chatilla on oma PIN-koodi, jonka voit valita itse. Sovelluksella ei ole yhtä koodia.';
  }

  @override
  String get pinMismatch =>
      'PIN-koodit eivät täsmänneet. Lukitus ei ole käytössä.';

  @override
  String get biometricNotSetUp =>
      'Tälle laitteelle ei ole määritetty sormenjälkeä tai kasvojentunnistusta.';

  @override
  String get biometricVerifyFailed =>
      'Ei voitu vahvistaa henkilöllisyyttäsi tällä laitteella.';

  @override
  String get lightningAddressCopied =>
      'Lightning-osoite kopioitu. Liitä se lompakkoon maksaaksesi.';

  @override
  String get accountSuspended => 'Tili jäädytetty';

  @override
  String get premiumLifetimeAccess => 'Elinikäinen Premium-käyttö';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Maksa $amount $method:stä yllä olevaan Lightning-osoitteeseen.';
  }

  @override
  String get premiumActivationStep2 =>
      'Ota kuvakaappaus maksuvahvistuksesta ja lähetä se maksutositteeksi.';

  @override
  String get pinFourDigits => 'Syötä täsmälleen 4 numeroa.';

  @override
  String get scanOwnCode =>
      'Se on sinun oma koodisi. Skannaa jonkun toisen CRYPT-koodi aloittaaksesi keskustelun hänen kanssaan.';

  @override
  String get couldNotGenerateQrImage => 'QR-kuvaa ei voitu luoda';

  @override
  String get conversationUpdateFailed =>
      'Keskustelun päivitys epäonnistui. Yritä uudelleen.';

  @override
  String get conversationCreationFailed =>
      'Keskustelun luominen epäonnistui. Yritä uudelleen.';

  @override
  String get accountSuspendedByAdmin =>
      'Järjestelmänvalvoja on jäädyttänyt tämän tilin.';

  @override
  String get conversationRequestFailedTitle => 'Yhteyttä ei voitu muodostaa';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Tililtäsi puuttuu käyttäjänimi. Kirjaudu ulos ja takaisin sisään ja yritä sitten uudelleen.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Oma salausavaimesi puuttuu. Kirjaudu ulos ja takaisin sisään ja yritä sitten uudelleen.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Tämä koodi ei vastaa tätä yhteyttä. Skannaa koodi heidän henkilöllisyyssivultaan uudelleen.';

  @override
  String get conversationRequestFailedSignaling =>
      'Ei saatu yhteyttä palvelimeen tämän pyynnön hyväksymiseksi. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get premiumYourLightningWallet => 'Lightning-lompakkosi';

  @override
  String get premiumActivationWindow =>
      '24-48 tuntia (pois lukien viikonloput)';

  @override
  String get premiumLockLimitMessage =>
      'Ilmainen tilisi lukitsee jo yhden chatin. Premium lukitsee jokaisen keskustelusi ja antaa jokaisen avautua sormenjäljelläsi tai kasvoillasi PIN-koodin sijaan.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Maksa $amount lompakollasi';
  }

  @override
  String get premiumTapToCopyAddress => 'Kopioi Lightning-osoite napauttamalla';

  @override
  String get fingerprintPremiumNote =>
      'Sormenjälkilukitus on premium-ominaisuus. Joka tapauksessa määrittämäsi koodi kuuluu vain tähän yhteen keskusteluun.';

  @override
  String get thisChat => 'tämä chatti';

  @override
  String get directP2pEncrypted => 'Suora P2P · päästä päähän -salattu';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Suora P2P · pysähtyi vaiheessa $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Suora P2P · vaihe $step / $total';
  }

  @override
  String get handshakeStepIdentity => 'Identiteetti';

  @override
  String get handshakeStepPeer => 'Kumppani';

  @override
  String get handshakeStepOffer => 'Tarjoa';

  @override
  String get handshakeStepAnswer => 'Vastaa';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => 'Turvallinen';

  @override
  String get traceIdentityReady => 'identiteetti valmiina';

  @override
  String get tracePeerReady => 'vertaisyhteys valmis';

  @override
  String get traceChannelOpen => 'TIETOKANAVA AUKI';

  @override
  String traceOfferSent(String username) {
    return 'tarjous lähetetty numeroon $username';
  }

  @override
  String get traceHandshakeFailed =>
      'kädenpuristus epäonnistui, uudelleenrakentaminen';

  @override
  String get traceOfferReceived => 'tarjous vastaanotettu';

  @override
  String get traceAnswerSent => 'vastaus lähetetty';

  @override
  String get traceAnswerApplying => 'vastaus saatu ja sitä sovelletaan';

  @override
  String get traceAnswerApplied => 'vastaus sovellettu';

  @override
  String get traceCandidateReceived => 'ehdokas vastaanotettu';

  @override
  String get reportValidationTooShort =>
      'Kuvaile ongelmaa vähintään 10 merkillä.';

  @override
  String get reportValidationTooLong =>
      'Pidä kuvaus alle 4000 merkin pituisena.';

  @override
  String get reportValidationInvalidUsername =>
      'Tämä käyttäjätunnus sisältää merkkejä, jotka eivät ole sallittuja.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Voit liittää enintään 4 kuvakaappausta.';

  @override
  String get reportValidationEmpty => 'Ei mitään raportoitavaa.';

  @override
  String get proofValidationEmpty => 'Ei mitään annettavaa.';

  @override
  String get proofValidationAmountMissing => 'Syötä maksamasi summa.';

  @override
  String get proofValidationAmountBelowMin => 'Vähimmäismaksu on \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Se määrä on liian suuri.';

  @override
  String get proofValidationAmountInvalid =>
      'Tämä summa ei ole kelvollinen luku.';

  @override
  String get proofValidationMethodMissing => 'Valitse maksutapa.';

  @override
  String get proofValidationReferenceMissing =>
      'Syötä kuitistasi oleva tapahtumaviite.';

  @override
  String get proofValidationReferenceTooLong => 'Tuo viittaus on liian pitkä.';

  @override
  String get proofValidationNoteTooLong =>
      'Pidä huomautus alle 500 merkin pituisena.';

  @override
  String get chatLockBiometricFailed =>
      'Tämä chat on lukittu sormenjäljelläsi tai kasvojentunnistusavauksella, eikä tarkistus läpäissyt. Kytke lukko pois päältä asetuksista, jos haluat päästä sisään ilman sitä.';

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

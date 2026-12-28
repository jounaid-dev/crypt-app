// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Általános Szerződési Feltételek';

  @override
  String get settingsTermsAndConditions => 'Általános Szerződési Feltételek';

  @override
  String get termsIntro =>
      'A CRYPT egy korai stádiumú alkalmazás az emberek közvetlen beszélgetéshez való összekapcsolására. Ön felelős az alkalmazás megfelelő használatáért és fiókja hitelesítő adatainak biztonságáért.';

  @override
  String get termsConnectivity =>
      'A CRYPT online szolgáltatásokat használ, hogy segítse az eszközöket a kapcsolatok felfedezésében és létrehozásában. Az elérhetőség és a kapcsolat viselkedése változhat az alkalmazás fejlődésével. Kérjük, ne hagyatkozzon a CRYPT-re, mint az egyetlen kommunikációs eszközére.';

  @override
  String get termsAgreement =>
      'A folytatással megerősíti, hogy elolvasta és elfogadja a CRYPT használatát ezen feltételek szerint.';

  @override
  String get agreeTerms => 'Elfogadom az Általános Szerződési Feltételeket';

  @override
  String get agreeAndContinue => 'Egyetért és folytassa';

  @override
  String get beforeYouStart => 'Mielőtt elkezdené';

  @override
  String get connected => 'Csatlakozva';

  @override
  String get connectFirstThenChat => 'Először csatlakozzon, majd csevegjen';

  @override
  String get betaIntro =>
      'A CRYPT egy korai bétaverzió, így a későbbi verziókban javulhat az élmény.';

  @override
  String get walkieTalkieExplanation =>
      'A CRYPT úgy működik, mint egy walkie-talkie: mindkét embernek online kell lennie, és egyidejűleg nyitva kell lennie a CRYPT-nek a kapcsolat létrehozásához.';

  @override
  String get howToUseCrypt =>
      'A CRYPT használata:\n1. Olvassa be a másik személy CRYPT QR-kódját.\n2. Mindkét embernek nyílt és online CRYPT-re van szüksége.\n3. Várjon, amíg a CRYPT létrehozza a P2P kapcsolatot.\n4. Várja meg, amíg a „Csatlakozás...” állapot eltűnik, és a kapcsolat létrejön.\n5. A csatlakozás után megkezdheti a csevegést.';

  @override
  String get messageStorageExplanation =>
      'Üzeneteit úgy tervezték, hogy közvetlenül a csatlakoztatott eszközök között utazzanak. A CRYPT nem tárolja a chat üzeneteit a szervereinken. A szerver jelenleg segít a csatlakozásban és a jelzésekben, a chatelőzmények pedig nem tárolódnak a szerveren. Ha a másik személy offline állapotban van, az aktuális P2P kapcsolat nem hozható létre.';

  @override
  String get settingsAndSupportExplanation =>
      'Látogassa meg a Beállításokat a CRYPT élmény testreszabásához. További testreszabási lehetőségek hamarosan elérhetők.\n\nTámogatni szeretnéd a CRYPT-et? Az adományozási lehetőséget a Beállításokban találja.';

  @override
  String get saving => 'Mentés...';

  @override
  String get continueToCrypt => 'Tovább a CRYPT-re';

  @override
  String get showSplashScreen => 'Splash screen megjelenítése';

  @override
  String get retry => 'Próbálja újra';

  @override
  String get connectionFailed => 'A csatlakozás sikertelen';

  @override
  String get connectionFailedDetails =>
      'A csatlakozás sikertelen. A csatlakozáshoz mindkét eszköznek online kell lennie, és nyitva kell lennie a CRYPT-nek.';

  @override
  String get gallery => 'Galéria';

  @override
  String get alignQrCode => 'A QR-KÓD IGAZÍTÁSA';

  @override
  String get scanFromGallery => 'SZKENNELÉS A GALÉRIÁBÓL';

  @override
  String get couldNotScanImage => 'Nem sikerült beolvasni a képet.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Nem sikerült megosztani a QR-kódot: $error';
  }

  @override
  String newContact(String username) {
    return 'Új kapcsolattartó: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Hiányzik a nyilvános titkosítási kulcsa.';

  @override
  String get contactEncryptionKeyMissing =>
      'Hiányzik a kapcsolattartó titkosítási kulcsa.';

  @override
  String get localEncryptionKeyMissing => 'Hiányzik a helyi titkosítási kulcs.';

  @override
  String get noQrCodeFound => 'A képen nem található QR-kód.';

  @override
  String get shareQrCode => 'Ossza meg a QR-kódot';

  @override
  String get welcome => 'Üdvözöljük';

  @override
  String get login => 'Bejelentkezés';

  @override
  String get signup => 'Regisztráljon';

  @override
  String get settings => 'Beállítások elemre';

  @override
  String get chats => 'Csevegés';

  @override
  String get typeMessage => 'Írjon be egy üzenetet...';

  @override
  String get send => 'Küldés';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Csatlakozás...';

  @override
  String get connectingP2p => 'Csatlakozás a P2P-hez...';

  @override
  String get p2pConnectionNotReady => 'A P2P nincs készen.';

  @override
  String get searchLanguage => 'Nyelv keresése...';

  @override
  String get language => 'Nyelv';

  @override
  String get forceEscapeSignOutTitle => 'KÉNYSZERÍTETT KIJELENTKEZÉST?';

  @override
  String get forceEscapeSignOutContent =>
      'FIGYELMEZTETÉS: Az eszköz összes adata törlődik.';

  @override
  String get cancel => 'Mégsem';

  @override
  String get wipeDevice => 'TÖRLÉS KÉSZÜLÉK';

  @override
  String get accountDestructionAlertTitle => 'FIÓK TÖRLÉSE';

  @override
  String get accountDestructionWarning =>
      'FIGYELMEZTETÉS: Az eszköz adatai és a távoli üzenetek törlődnek.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITIKUS: A rossz kódok zárolják a rendszert. Használja a fiók jelszavát vagy az Emergency Escape-et.';

  @override
  String verificationSecurityKey(String code) {
    return 'Biztonsági kulcs: $code';
  }

  @override
  String get copyDigitsHint => 'Másolja ki az 5 számjegyet';

  @override
  String get codeMismatchNotice =>
      'Kód eltérés. Adja meg fő jelszavát, vagy várjon 10 percet.';

  @override
  String get accountPasswordLabel => 'Fiók jelszava';

  @override
  String get deleteEverythingPermanently => 'MINDENT TÖRLÉS';

  @override
  String get escapeAndPurgeDeviceData => 'Kilépés és adatok törlése';

  @override
  String get addContact => 'Névjegy hozzáadása elemre';

  @override
  String get addContactConfirmation => 'Hozzáadja ezt a névjegyet?';

  @override
  String get noMessagesYet => 'Még nincsenek üzenetek';

  @override
  String get addNewContact => 'Új kapcsolattartó';

  @override
  String get usernameLabel => 'Felhasználónév';

  @override
  String get nicknameOptionalLabel => 'Becenév (nem kötelező)';

  @override
  String get add => 'Hozzáadás';

  @override
  String get usernameCannotBeEmpty => 'Felhasználónév szükséges';

  @override
  String contactAlreadyExists(String name) {
    return 'A \'$name\' névjegy már létezik.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'A \'$name\' felhasználó nem található. A megosztott titok nem érhető el.';
  }

  @override
  String successfullyAddedContact(String name) {
    return '$name hozzáadva!';
  }

  @override
  String get contacts => 'Kapcsolatok';

  @override
  String get noContactsYet => 'Még nincsenek elérhetőségek';

  @override
  String get securityLockoutActive => 'Biztonsági zárolás';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Túl sok próbálkozás. Zárva $minutes min.';
  }

  @override
  String get acknowledge => 'Elismerés';

  @override
  String get accessBlocked => 'Hozzáférés blokkolva';

  @override
  String accessSuspended(int minutes) {
    return '5 sikertelen meccs. Felfüggesztve $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Feloldás: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Maradt próbálkozások: $count';
  }

  @override
  String get secureKeyPasscode => 'Biztonsági jelszó';

  @override
  String get warningHardwareLockout =>
      'FIGYELMEZTETÉS: A következő hiba zárolja a biztonságot.';

  @override
  String get abort => 'Megszakítás';

  @override
  String get authenticate => 'Hitelesítés';

  @override
  String get searchPipelinesHint => 'Biztonságos kapcsolatok keresése...';

  @override
  String get zeroPipelinesDiscovered => 'Nem találhatók kapcsolatok.';

  @override
  String get processingDecryption => 'Dekódolás...';

  @override
  String get decrypting => 'Dekódolás...';

  @override
  String get decryptionError => '[Dekódolási hiba]';

  @override
  String get cryptContainerSecure => 'BIZTONSÁGOS TIJTÓTARTÁLY';

  @override
  String get connectAnAccount => 'Fiók csatlakoztatása';

  @override
  String get username => 'Felhasználónév';

  @override
  String get password => 'Jelszó';

  @override
  String get enterMasterSecurityPassword => 'Adja meg mester jelszavát';

  @override
  String get pleaseFillAllFields => 'Töltse ki az összes mezőt';

  @override
  String get wrongUsernameOrPassword => 'Hibás felhasználónév vagy jelszó';

  @override
  String loginError(String error) {
    return 'Bejelentkezési hiba: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Nincs fiók? Regisztráljon';

  @override
  String get myIdentity => 'Az én identitásom';

  @override
  String get scanToAddMe => 'Szkennelje be, hogy hozzáadjon engem';

  @override
  String get shareProfileLink => 'Profil megosztása';

  @override
  String addMeOnCrypt(String link) {
    return 'Adj hozzá a CRYPT-hez!\n\n$link';
  }

  @override
  String get scanQr => 'QR-kód beolvasása';

  @override
  String get invalidCryptQrFormat => 'Érvénytelen CRYPT QR-kód.';

  @override
  String get userScanned => 'Felhasználó beolvasva!';

  @override
  String addingUser(String username) {
    return '$username hozzáadása...';
  }

  @override
  String get defaultUser => 'Felhasználó';

  @override
  String get createAccount => 'Fiók létrehozása';

  @override
  String get keepPasswordSecureHint =>
      'Tartsa biztonságban. A jelszó nem módosítható.';

  @override
  String get pleaseFillInAllFields => 'Töltse ki az összes mezőt';

  @override
  String get usernameExceedsLimit => 'Felhasználónév maximum: 20 karakter';

  @override
  String get invalidUsernameCharacters =>
      'Csak betűket, számokat, _ vagy - jelet használjon.';

  @override
  String get weakPasswordNotice =>
      'Használjon 8+ karaktert, 1 számot, 1 nagybetűt.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Nem sikerült egyedi felhasználónevet létrehozni.';

  @override
  String get accountCreated => 'Fiók létrehozva';

  @override
  String yourUsernameIs(String username) {
    return 'Az Ön felhasználóneve:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'A \'$chosen\' felhasználónév foglalt.\n\nAz Ön felhasználóneve:\n\n$assigned\n\nTartsa meg a bejelentkezéshez.';
  }

  @override
  String get continueText => 'Folytatás';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Az identitás létrehozása nem sikerült: $error';
  }

  @override
  String get welcomeToCrypt => 'Üdvözöljük a CRYPT-ben';

  @override
  String get signupDescription =>
      'Hozzon létre egy felhasználónevet és jelszót a P2P kulcsok létrehozásához.';

  @override
  String get chooseAUsername => 'Válasszon felhasználónevet';

  @override
  String get usernameHelperText =>
      'Ne használja az igazi nevét. Utótag kerül hozzáadásra, ha figyelembe veszi.';

  @override
  String get masterAuthenticationRequired => 'Mester hitelesítés';

  @override
  String get verify => 'Ellenőrizze';

  @override
  String get darkThemeMode => 'Sötét téma';

  @override
  String get secureConversations => 'Biztonságos beszélgetések';

  @override
  String get noActiveConversations =>
      'Nincs aktív csevegés. Indítson el egyet a zárak engedélyezéséhez.';

  @override
  String get logout => 'Kijelentkezés';

  @override
  String get wipeDeviceAndEscape => 'TÖRLÉS KÉSZÜLÉK';

  @override
  String get falsePassword => 'Hibás jelszó';

  @override
  String accessSuspendedTimer(String time) {
    return 'A hozzáférés felfüggesztve. Próbálja újra a $time-ben.';
  }

  @override
  String get selectSecureLockMethod => 'Válassza a Zárolási mód lehetőséget';

  @override
  String get selectSecureLockDescription =>
      'Ujjlenyomattal vagy 4 számjegyű PIN-kóddal zárol?';

  @override
  String get fourDigitPin => '4 számjegyű PIN kód';

  @override
  String get fingerprintUnlock => 'Ujjlenyomat 🔓';

  @override
  String get supportSoloDeveloper => 'Támogatás Fejlesztő';

  @override
  String get supportIntro =>
      'Hé! 👋 Egyedülálló fejlesztő vagyok, és keményen dolgozom a CRYPT-en. Nincs költségvetésem vagy vállalati finanszírozásom. Teljes mértékben az Ön őszinteségére és empátiájára hagyatkozom az alkalmazás folyamatos fejlesztésében, és garantálom, hogy ÖRÖKRE NINCS HIRDETÉS.';

  @override
  String get chooseSupportAmount =>
      'Válassza ki az árat (csúsztassa a támogatáshoz):';

  @override
  String get poorGang => 'Szegény banda vagyok 🥀✌️';

  @override
  String get launchOfferMinimum => 'Minimum indítási ajánlat 🚀';

  @override
  String get buyMeCoffee => 'Vegyél nekem egy kávét ☕';

  @override
  String get superSupporter => 'Szuper támogató 🔥';

  @override
  String get feature => 'Funkció';

  @override
  String get freeTier => 'Ingyenes szint';

  @override
  String get premium => 'Prémium';

  @override
  String get chatLocks => 'Chat zárak';

  @override
  String get maxOneRoom => 'Max 1 szoba';

  @override
  String get unlimited => 'Korlátlan';

  @override
  String get biometrics => 'Biometrikus adatok';

  @override
  String get disabled => '🚫 Letiltva';

  @override
  String supportWithSats(String amount) {
    return '$amount sat támogatás (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ BOLT12 fizetési ajánlat • Koppintson a másoláshoz';

  @override
  String get boltOfferCopied => 'BOLT12 fizetési ajánlat másolva';

  @override
  String get tapToCopyBoltOffer =>
      'Koppintson a BOLT12 fizetési ajánlat másolásához';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Egyszerű utasítások a feloldáshoz:';

  @override
  String unlockInstructions(String username) {
    return '1. Fizessen a Phoenix Wallet használatával Androidon (minimum 7500 a feloldáshoz – mindig nagyra értékeljük a továbbiakat).\n2. Készítsen képernyőképet a sikeres tranzakciót megerősítő képernyőről.\n3. Küldje el a képernyőképet e-mailben a jounaidnadirmed@gmail.com címre, és adja meg egyedi fiókjának felhasználónevét: „$username”, hogy tudjam, ki fizette.\n4. Írjon be bármit az alábbi mezőbe a kérés mentéséhez ezen az eszközön:';
  }

  @override
  String get supportRequestHint =>
      'Ide írja be nevét vagy tranzakciós adatait...';

  @override
  String get maybeLater => 'Talán később';

  @override
  String get submitProof => 'Bizonyíték benyújtása';

  @override
  String get couldNotOpenWallet =>
      'A pénztárcát nem lehetett kinyitni. Másolja ki az alábbi kódot.';

  @override
  String get proofSubmittedSnackbar =>
      'Bizonyíték benyújtva. Kézi ellenőrzés: 24-48 óra (hétvégék nélkül).';

  @override
  String get loadingChats => 'Csevegések betöltése...';

  @override
  String get noChatsYetTitle => 'Még nincs csevegés';

  @override
  String get noChatsYetHint =>
      'A csevegés akkor kezdődik, amikor beolvassa a másik személy CRYPT QR-kódját. Nyissa meg személyazonossági oldalát, és ossza meg a sajátját, hogy beszkennelhessék.';

  @override
  String get scanQrToStartChat => 'QR-kód beolvasása';

  @override
  String get noChatsMatchSearch =>
      'Egyetlen csevegés sem felel meg a keresésnek';

  @override
  String get noChatsMatchSearchHint =>
      'Próbálkozzon másik névvel, vagy törölje a keresést az összes csevegés megtekintéséhez.';

  @override
  String get requestSentTitle => 'Kérés elküldve';

  @override
  String requestSentBody(String username) {
    return 'Kérése a következőhöz érkezett: $username. Kérjük, várjon, amíg elfogadják.';
  }

  @override
  String get requestSentKeepOpen =>
      'A csevegés azonnal megnyílik, amint elfogadják. Tartsa nyitva a CRYPT-et ezen az eszközön, hogy ne maradjon le róla.';

  @override
  String get requestSentGotIt => 'Értem';

  @override
  String get scanCouldNotReadCode =>
      'Ez a kód nem olvasható. Olvass be egy CRYPT QR-kódot.';

  @override
  String get scanMissingTheirIdentity =>
      'A kódból hiányzik az illető személyazonossága. Olvassa be a kódot az azonosító oldaláról.';

  @override
  String get scanOwnIdentityMissing =>
      'Hiányzik a saját titkosítási kulcsa. Jelentkezzen ki, majd vissza, majd szkenneljen újra.';

  @override
  String get noLightningWalletFound =>
      'Nem található Lightning pénztárca. Telepítsen egyet, vagy másolja ki a címet, és illessze be a tárcába.';

  @override
  String get settingsSectionAppearance => 'Megjelenés';

  @override
  String get settingsSectionPrivacy => 'Adatvédelem és biztonság';

  @override
  String get settingsSectionPremium => 'Prémium';

  @override
  String get settingsSectionHelp => 'Segítség és jogi';

  @override
  String get settingsSectionAdministration => 'Adminisztráció';

  @override
  String get settingsSectionAccount => 'fiók';

  @override
  String get settingsProtectTitle => 'Védje a beállításokat fő jelszóval';

  @override
  String get settingsProtectSubtitle =>
      'A beállítások eléréséhez jelszó szükséges';

  @override
  String get chatLockSetPinSubtitle =>
      'Koppintson a saját PIN-kód beállításához ehhez a csevegéshez';

  @override
  String get premiumTileTitle => 'Szerezzen életre szóló prémiumot';

  @override
  String get premiumActiveSubtitle => 'A Premium be van kapcsolva fiókjában';

  @override
  String get premiumPendingSubtitle =>
      'Várakozás egy adminisztrátorra, aki átnézi a képernyőképet';

  @override
  String get premiumHowItWorks => 'Hogyan működik a prémium';

  @override
  String get reportProblemTitle => 'Probléma bejelentése';

  @override
  String get reportProblemSubtitle => 'Hibák, visszaélések vagy spam';

  @override
  String get adminAccessTitle => 'Adminisztrátori hozzáférés';

  @override
  String get adminAccessSubtitle =>
      'A panel megnyitásához írja be a rendszergazdai kódját';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — saját kód, csak ez a chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount egyszer a Lightning pénztárcájával, majd küldjön képernyőképet';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Megérkezett a képernyőképe. Egy adminisztrátor ellenőrzi, és a $window-en belül bekapcsolja a prémium szolgáltatást a fiókjában.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Fizessen $amount-et a $method vagy $wallet segítségével.\n2. Képernyőkép a fizetési visszaigazolásról.\n3. Küldje el a Fizetési bizonylat benyújtása menüpontból.\n4. A Premium bekapcsol, és egy életen át bekapcsolva marad.\n\nA CRYPT-et egyéni fejlesztő építette, és ez a teljes ajánlat: egy fizetés, előfizetés nélkül.';
  }

  @override
  String get reportIntro =>
      'Mondd el, mi történt. Ha egy másik személyt jelent be, adja meg a felhasználónevét, hogy a megfelelő fiókkal járhassunk.';

  @override
  String get reportSent => 'Jelentés elküldve. Köszönöm.';

  @override
  String get reportSendFailed => 'Nem sikerült elküldeni a jelentést.';

  @override
  String get reportTypeLabel => 'A jelentés típusa';

  @override
  String get reportCategoryBug => 'Bogár';

  @override
  String get reportCategoryAbuse => 'Visszaélés';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Egyéb';

  @override
  String get reportUsernameLabel => 'a felhasználónevük (nem kötelező)';

  @override
  String get reportUsernameHint => 'pl. valaki_akarsz_jelenteni';

  @override
  String get reportDetailsLabel => 'Mi történt?';

  @override
  String get reportScreenshotsLabel => 'Képernyőképek';

  @override
  String get reportAddScreenshot => 'Képernyőkép hozzáadása';

  @override
  String get reportSendButton => 'Jelentés küldése';

  @override
  String get reportPrivacyNote =>
      'A jelentéseket az adminisztrátor nézi át. A képernyőképeket privát módon tároljuk, és csak a moderátorok láthatják.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount egyszer, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Nincs előfizetés és nincs megújítandó. Fizessen $method-szel, küldjön képernyőképet a megerősítésről, és a prémium bekapcsolódik a $window-en belül.';
  }

  @override
  String get premiumSoloNote =>
      'A CRYPT-et egyéni fejlesztő építette. A Premium az, ami reklámmentesen és aktívan karbantartja.';

  @override
  String get premiumStepPay => 'Fizessen a pénztárcájával';

  @override
  String get premiumLightningAddressLabel => 'Villámcím';

  @override
  String get premiumOpenWallet => 'Nyitott pénztárca';

  @override
  String get premiumCopyAddress => 'Cím másolása';

  @override
  String get premiumWorksWith =>
      'Működik a Phoenix-szel és bármely más Lightning pénztárcával.';

  @override
  String get premiumStepScreenshot => 'Küldje el a képernyőképet';

  @override
  String get premiumScreenshotHint =>
      'Készítsen képernyőképet a fizetési visszaigazolásról a Lightning pénztárcájában, és csatolja alább.';

  @override
  String get premiumAttachScreenshot => 'Képernyőkép csatolása';

  @override
  String get premiumReplaceScreenshot => 'Cserélje ki a képernyőképet';

  @override
  String get premiumStepAmount => 'Erősítse meg az összeget';

  @override
  String get premiumAmountLabel => 'Fizetett összeg (USD)';

  @override
  String get premiumNoteLabel => 'Megjegyzés (nem kötelező)';

  @override
  String get premiumSendProof => 'Küldd el a bizonyítékomat';

  @override
  String get premiumAddressCopied => 'Villámcím másolva.';

  @override
  String get premiumAttachConfirmation =>
      'Csatoljon képernyőképet a fizetési visszaigazolásról.';

  @override
  String get premiumSendProofFailed =>
      'Nem sikerült elküldeni a fizetési bizonylatot.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Legalább $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Az aktiválás $window-et vesz igénybe.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Bizonyíték érkezett. A prémium $window-en belül van bekapcsolva.';
  }

  @override
  String get premiumTableFeature => 'Funkció';

  @override
  String get premiumTableFree => 'Ingyenes';

  @override
  String get premiumTablePremium => 'Prémium';

  @override
  String get premiumTableEncrypted => 'Titkosított peer-to-peer üzenetküldés';

  @override
  String get premiumTableMessagesStay => 'Az üzenetek az eszközökön maradnak';

  @override
  String get premiumTableChatLocks => 'Saját PIN kóddal zárt csevegés';

  @override
  String get premiumTableFingerprint => 'Feloldás ujjlenyomattal vagy arccal';

  @override
  String get premiumTablePrice => 'Ár';

  @override
  String get premiumTableAccess => 'Hozzáférés';

  @override
  String get premiumTableIncluded => 'Beleértve';

  @override
  String get premiumTableOneChat => '1 beszélgetés';

  @override
  String get premiumTableUnlimited => 'Korlátlan';

  @override
  String get premiumTableNotIncluded => 'Nem tartalmazza';

  @override
  String get premiumTableFreeValue => 'Ingyenes';

  @override
  String get premiumTableWhileFree => 'Amíg az alkalmazás ingyenes';

  @override
  String get premiumTableLifetime => 'Élettartam';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Egy fizetés $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'A $amount és a prémium egy kifizetése az Öné egy életre. Nincs előfizetés és nincs mit megújítani.';
  }

  @override
  String get settingsSaveFailed =>
      'Nem sikerült menteni a beállítást. Próbáld újra.';

  @override
  String get settingsLockFailed =>
      'Nem sikerült lezárni ezt a csevegést. Próbáld újra.';

  @override
  String get settingsUnlockFailed =>
      'Nem sikerült feloldani ezt a csevegést. Próbáld újra.';

  @override
  String pinSetTitle(String chat) {
    return 'Állítson be PIN-kódot a $chat számára';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Erősítse meg a $chat PIN-kódját';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Ez a PIN-kód csak a $chat-et nyitja meg. Minden csevegésnek saját PIN-kódja van, amelyet Ön választ ki. Az alkalmazáshoz nincs egyetlen kód.';
  }

  @override
  String get pinMismatch =>
      'A PIN-kódok nem egyeztek. A zár nincs engedélyezve.';

  @override
  String get biometricNotSetUp =>
      'Ezen az eszközön nincs beállítva ujjlenyomat vagy arcalapú feloldás.';

  @override
  String get biometricVerifyFailed =>
      'Nem sikerült ellenőrizni, hogy Ön az eszközön.';

  @override
  String get lightningAddressCopied =>
      'Villámcím másolva. Illessze be a pénztárcába a fizetéshez.';

  @override
  String get accountSuspended => 'Fiók felfüggesztve';

  @override
  String get premiumLifetimeAccess => 'Életre szóló prémium hozzáférés';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Fizessen $amount-et $method-ről a fenti Lightning-címre.';
  }

  @override
  String get premiumActivationStep2 =>
      'Készítsen képernyőképet a fizetési visszaigazolásról, és küldje el fizetési igazolásként.';

  @override
  String get pinFourDigits => 'Írjon be pontosan 4 számjegyet.';

  @override
  String get scanOwnCode =>
      'Ez a saját kódod. Olvassa be valaki más CRYPT kódját, hogy csevegést kezdjen vele.';

  @override
  String get couldNotGenerateQrImage => 'Nem sikerült létrehozni a QR-képet';

  @override
  String get conversationUpdateFailed =>
      'A beszélgetés frissítése nem sikerült. Próbáld újra.';

  @override
  String get conversationCreationFailed =>
      'A beszélgetés létrehozása nem sikerült. Próbáld újra.';

  @override
  String get accountSuspendedByAdmin =>
      'Ezt a fiókot egy rendszergazda felfüggesztette.';

  @override
  String get conversationRequestFailedTitle => 'Nem sikerült csatlakozni';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Fiókjából hiányzik a felhasználónév. Jelentkezzen ki, majd jelentkezzen be, majd próbálja újra.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Hiányzik a saját titkosítási kulcsa. Jelentkezzen ki, majd jelentkezzen be, majd próbálja újra.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Ez a kód nem egyezik ezzel a kapcsolattal. Olvassa be újra a kódot az azonosító oldaláról.';

  @override
  String get conversationRequestFailedSignaling =>
      'Nem sikerült elérni a szervert a kérés elfogadásához. Ellenőrizze a kapcsolatot, és próbálja újra.';

  @override
  String get premiumYourLightningWallet => 'a Villámtárcádat';

  @override
  String get premiumActivationWindow => '24-48 óra (hétvégék kivételével)';

  @override
  String get premiumLockLimitMessage =>
      'Ingyenes fiókja már zárol egy csevegést. A Premium zárol minden csevegést, és lehetővé teszi, hogy PIN kód helyett ujjlenyomatával vagy arcával nyíljon meg.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Fizessen $amount-et a pénztárcájával';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Érintse meg a Lightning cím másolásához';

  @override
  String get fingerprintPremiumNote =>
      'Az ujjlenyomatos feloldás prémium szolgáltatás. Akárhogy is, a beállított kód csak ehhez az egy csevegéshez tartozik.';

  @override
  String get thisChat => 'ez a chat';

  @override
  String get directP2pEncrypted =>
      'Közvetlen P2P · végpontok közötti titkosítás';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Közvetlen P2P · leállt a $step lépésnél';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Közvetlen P2P · $total $step lépése';
  }

  @override
  String get handshakeStepIdentity => 'Identitás';

  @override
  String get handshakeStepPeer => 'Partner';

  @override
  String get handshakeStepOffer => 'Ajánlat';

  @override
  String get handshakeStepAnswer => 'Válasz';

  @override
  String get handshakeStepIce => 'JÉG';

  @override
  String get handshakeStepSecure => 'Biztonságos';

  @override
  String get traceIdentityReady => 'identitás kész';

  @override
  String get tracePeerReady => 'peer kapcsolat készen áll';

  @override
  String get traceChannelOpen => 'ADATCSATORNA MEGNYITVA';

  @override
  String traceOfferSent(String username) {
    return 'ajánlat elküldve a $username címre';
  }

  @override
  String get traceHandshakeFailed => 'kézfogás sikertelen, újraépítés';

  @override
  String get traceOfferReceived => 'ajánlat érkezett';

  @override
  String get traceAnswerSent => 'válasz elküldve';

  @override
  String get traceAnswerApplying => 'válasz érkezett és alkalmazásra kerül';

  @override
  String get traceAnswerApplied => 'válasz alkalmazva';

  @override
  String get traceCandidateReceived => 'jelölt megkapta';

  @override
  String get reportValidationTooShort =>
      'Kérjük, írja le a problémát legalább 10 karakterben.';

  @override
  String get reportValidationTooLong =>
      'Kérjük, a leírás ne haladja meg a 4000 karaktert.';

  @override
  String get reportValidationInvalidUsername =>
      'Ez a felhasználónév nem megengedett karaktereket tartalmaz.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Legfeljebb 4 képernyőképet csatolhat.';

  @override
  String get reportValidationEmpty => 'Nincs mit jelenteni.';

  @override
  String get proofValidationEmpty => 'Nincs mit benyújtani.';

  @override
  String get proofValidationAmountMissing => 'Adja meg a befizetett összeget.';

  @override
  String get proofValidationAmountBelowMin => 'A minimális fizetés 5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Ez az összeg túl nagy.';

  @override
  String get proofValidationAmountInvalid => 'Ez az összeg nem érvényes szám.';

  @override
  String get proofValidationMethodMissing => 'Válassza ki a fizetés módját.';

  @override
  String get proofValidationReferenceMissing =>
      'Adja meg a tranzakció hivatkozását a nyugtáról.';

  @override
  String get proofValidationReferenceTooLong => 'Ez a hivatkozás túl hosszú.';

  @override
  String get proofValidationNoteTooLong =>
      'Kérjük, a megjegyzést tartsa 500 karakternél rövidebb.';

  @override
  String get chatLockBiometricFailed =>
      'Ez a csevegés ujjlenyomattal vagy arcalapú feloldással van zárva, és az ellenőrzés nem felelt meg. Kapcsolja ki a zárat a Beállításokban, ha anélkül kell bejutnia.';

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

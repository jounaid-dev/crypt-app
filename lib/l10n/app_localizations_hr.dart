// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appName => 'KRIPT';

  @override
  String get termsAndConditions => 'Odredbe i uvjeti';

  @override
  String get settingsTermsAndConditions => 'Odredbe i uvjeti';

  @override
  String get termsIntro =>
      'CRYPT je aplikacija u ranoj fazi za izravno povezivanje ljudi za razgovore. Vi ste odgovorni za korištenje aplikacije na odgovarajući način i za čuvanje vjerodajnica vašeg računa sigurnim.';

  @override
  String get termsConnectivity =>
      'CRYPT koristi online usluge kako bi pomogao uređajima da otkriju i uspostave veze. Dostupnost i ponašanje veze mogu se promijeniti kako se aplikacija razvija. Nemojte se oslanjati na CRYPT kao jedino sredstvo komunikacije.';

  @override
  String get termsAgreement =>
      'Nastavkom potvrđujete da ste pročitali i da se slažete s korištenjem CRYPT-a pod ovim uvjetima.';

  @override
  String get agreeTerms => 'Slažem se s odredbama i uvjetima';

  @override
  String get agreeAndContinue => 'Složite se i nastavite';

  @override
  String get beforeYouStart => 'Prije nego počnete';

  @override
  String get connected => 'Povezan';

  @override
  String get connectFirstThenChat => 'Prvo se povežite, a zatim razgovarajte';

  @override
  String get betaIntro =>
      'CRYPT je rana beta verzija, tako da bi se iskustvo moglo poboljšati u budućim verzijama.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT radi kao walkie-talkie: obje osobe moraju biti na mreži i imati CRYPT otvoren u isto vrijeme kako bi se uspostavila veza.';

  @override
  String get howToUseCrypt =>
      'Kako koristiti CRYPT:\n1. Skenirajte CRYPT QR kod druge osobe.\n2. Obje osobe trebaju CRYPT otvoren i online.\n3. Pričekajte dok CRYPT uspostavi P2P vezu.\n4. Pričekajte da stanje \"Povezivanje...\" nestane i da se veza uspostavi.\n5. Nakon što se povežete, možete početi razgovarati.';

  @override
  String get messageStorageExplanation =>
      'Vaše poruke dizajnirane su za izravno putovanje između povezanih uređaja. CRYPT ne pohranjuje vaše chat poruke na našim poslužiteljima. Poslužitelj trenutno pomaže pri povezivanju i signalizaciji, a povijest razgovora nije pohranjena na poslužitelju. Ako je druga osoba izvan mreže, trenutna P2P veza ne može se uspostaviti.';

  @override
  String get settingsAndSupportExplanation =>
      'Posjetite Postavke kako biste prilagodili svoje CRYPT iskustvo. Više mogućnosti prilagodbe stižu uskoro.\n\nŽelite podržati CRYPT? Opciju donacije možete pronaći u Postavkama.';

  @override
  String get saving => 'Spremanje...';

  @override
  String get continueToCrypt => 'Nastavite do CRYPT';

  @override
  String get showSplashScreen => 'Prikaži početni zaslon';

  @override
  String get retry => 'Pokušaj ponovo';

  @override
  String get connectionFailed => 'Povezivanje nije uspjelo';

  @override
  String get connectionFailedDetails =>
      'Povezivanje nije uspjelo. Oba uređaja moraju biti online s otvorenim CRYPT-om za povezivanje.';

  @override
  String get gallery => 'Galerija';

  @override
  String get alignQrCode => 'PORAVNAJ QR KOD';

  @override
  String get scanFromGallery => 'SKENIRAJTE IZ GALERIJE';

  @override
  String get couldNotScanImage => 'Nije moguće skenirati sliku.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Nije moguće podijeliti QR kod: $error';
  }

  @override
  String newContact(String username) {
    return 'Novi kontakt: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Nedostaje vaš javni ključ za šifriranje.';

  @override
  String get contactEncryptionKeyMissing =>
      'Nedostaje ključ za šifriranje kontakta.';

  @override
  String get localEncryptionKeyMissing =>
      'Nedostaje lokalni ključ za šifriranje.';

  @override
  String get noQrCodeFound => 'Na ovoj slici nije pronađen QR kod.';

  @override
  String get shareQrCode => 'Podijelite QR kod';

  @override
  String get welcome => 'dobrodošli';

  @override
  String get login => 'Prijavite se';

  @override
  String get signup => 'Prijavite se';

  @override
  String get settings => 'postavke';

  @override
  String get chats => 'Chatovi';

  @override
  String get typeMessage => 'Upišite poruku...';

  @override
  String get send => 'poslati';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Povezivanje...';

  @override
  String get connectingP2p => 'Povezivanje na P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P nije spreman.';

  @override
  String get searchLanguage => 'Jezik pretraživanja...';

  @override
  String get language => 'Jezik';

  @override
  String get forceEscapeSignOutTitle => 'PRISILNO SE ODJAVITI?';

  @override
  String get forceEscapeSignOutContent =>
      'UPOZORENJE: Svi podaci uređaja bit će izbrisani.';

  @override
  String get cancel => 'Odustani';

  @override
  String get wipeDevice => 'OBRIŠI UREĐAJ';

  @override
  String get accountDestructionAlertTitle => 'BRISANJE RAČUNA';

  @override
  String get accountDestructionWarning =>
      'UPOZORENJE: Podaci uređaja i daljinske poruke bit će izbrisani.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITIČNO: Pogrešni kodovi zaključavaju sustav. Upotrijebite zaporku računa ili bijeg u hitnim slučajevima.';

  @override
  String verificationSecurityKey(String code) {
    return 'Sigurnosni ključ: $code';
  }

  @override
  String get copyDigitsHint => 'Kopirajte 5 znamenki';

  @override
  String get codeMismatchNotice =>
      'Neusklađenost koda. Unesite svoju glavnu lozinku ili pričekajte 10 minuta.';

  @override
  String get accountPasswordLabel => 'Lozinka računa';

  @override
  String get deleteEverythingPermanently => 'IZBRIŠI SVE';

  @override
  String get escapeAndPurgeDeviceData => 'Pobjeći i izbrisati podatke';

  @override
  String get addContact => 'Dodaj kontakt';

  @override
  String get addContactConfirmation => 'Dodati ovaj kontakt?';

  @override
  String get noMessagesYet => 'Još nema poruka';

  @override
  String get addNewContact => 'Novi kontakt';

  @override
  String get usernameLabel => 'Korisničko ime';

  @override
  String get nicknameOptionalLabel => 'Nadimak (neobavezno)';

  @override
  String get add => 'Dodaj';

  @override
  String get usernameCannotBeEmpty => 'Potrebno korisničko ime';

  @override
  String contactAlreadyExists(String name) {
    return 'Kontakt \'$name\' već postoji.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Korisnik \'$name\' nije pronađen. Dijeljena tajna nije dostupna.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Dodan $name!';
  }

  @override
  String get contacts => 'Kontakti';

  @override
  String get noContactsYet => 'Još nema kontakata';

  @override
  String get securityLockoutActive => 'Sigurnosno zaključavanje';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Previše pokušaja. Zaključano na $minutes min.';
  }

  @override
  String get acknowledge => 'Priznaj';

  @override
  String get accessBlocked => 'Pristup blokiran';

  @override
  String accessSuspended(int minutes) {
    return '5 neuspjelih utakmica. Suspendiran na $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Otključaj: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Preostali pokušaji: $count';
  }

  @override
  String get secureKeyPasscode => 'Sigurnosna lozinka';

  @override
  String get warningHardwareLockout =>
      'UPOZORENJE: Sljedeći kvar zaključava sigurnost.';

  @override
  String get abort => 'Prekini';

  @override
  String get authenticate => 'Autentificirati';

  @override
  String get searchPipelinesHint => 'Traži sigurne veze...';

  @override
  String get zeroPipelinesDiscovered => 'Nema pronađenih veza.';

  @override
  String get processingDecryption => 'Dešifriranje...';

  @override
  String get decrypting => 'Dešifriranje...';

  @override
  String get decryptionError => '[Pogreška dešifriranja]';

  @override
  String get cryptContainerSecure => 'SIGURAN SPREMNIK ZA KRIPTU';

  @override
  String get connectAnAccount => 'Poveži račun';

  @override
  String get username => 'Korisničko ime';

  @override
  String get password => 'Lozinka';

  @override
  String get enterMasterSecurityPassword => 'Unesite svoju glavnu lozinku';

  @override
  String get pleaseFillAllFields => 'Ispunite sva polja';

  @override
  String get wrongUsernameOrPassword => 'Pogrešno korisničko ime ili lozinka';

  @override
  String loginError(String error) {
    return 'Pogreška pri prijavi: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Nemate račun? Prijavite se';

  @override
  String get myIdentity => 'Moj identitet';

  @override
  String get scanToAddMe => 'Skeniraj da me dodaš';

  @override
  String get shareProfileLink => 'Podijelite profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Dodajte me na CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Skeniraj QR';

  @override
  String get invalidCryptQrFormat => 'Nevažeći CRYPT QR kod.';

  @override
  String get userScanned => 'Korisnik skenirao!';

  @override
  String addingUser(String username) {
    return 'Dodavanje $username...';
  }

  @override
  String get defaultUser => 'Korisnik';

  @override
  String get createAccount => 'Napravi račun';

  @override
  String get keepPasswordSecureHint =>
      'Čuvajte ga na sigurnom. Lozinka se ne može promijeniti.';

  @override
  String get pleaseFillInAllFields => 'Ispunite sva polja';

  @override
  String get usernameExceedsLimit => 'Maksimalno korisničko ime: 20 znakova';

  @override
  String get invalidUsernameCharacters =>
      'Koristite samo slova, brojke, _ ili -.';

  @override
  String get weakPasswordNotice =>
      'Koristite 8+ znakova, 1 broj, 1 veliko slovo.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Nije moguće generirati jedinstveno korisničko ime.';

  @override
  String get accountCreated => 'Račun stvoren';

  @override
  String yourUsernameIs(String username) {
    return 'Vaše korisničko ime:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Korisničko ime \'$chosen\' je zauzeto.\n\nVaše korisničko ime:\n\n$assigned\n\nSačuvajte ga za prijavu.';
  }

  @override
  String get continueText => 'nastavi';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Stvaranje identiteta nije uspjelo: $error';
  }

  @override
  String get welcomeToCrypt => 'Dobrodošli u CRYPT';

  @override
  String get signupDescription =>
      'Stvorite korisničko ime i lozinku za generiranje P2P ključeva.';

  @override
  String get chooseAUsername => 'Odaberite korisničko ime';

  @override
  String get usernameHelperText =>
      'Ne koristi svoje pravo ime. Sufiks se dodaje ako se uzme.';

  @override
  String get masterAuthenticationRequired => 'Glavna provjera autentičnosti';

  @override
  String get verify => 'Potvrdi';

  @override
  String get darkThemeMode => 'Tamna tema';

  @override
  String get secureConversations => 'Sigurni razgovori';

  @override
  String get noActiveConversations =>
      'Nema aktivnih razgovora. Pokrenite jedan da biste omogućili zaključavanje.';

  @override
  String get logout => 'Odjava';

  @override
  String get wipeDeviceAndEscape => 'OBRIŠI UREĐAJ';

  @override
  String get falsePassword => 'Pogrešna lozinka';

  @override
  String accessSuspendedTimer(String time) {
    return 'Pristup obustavljen. Pokušajte ponovo u $time.';
  }

  @override
  String get selectSecureLockMethod => 'Odaberite način zaključavanja';

  @override
  String get selectSecureLockDescription =>
      'Zaključavanje otiskom prsta ili 4-znamenkastim PIN-om?';

  @override
  String get fourDigitPin => '4-znamenkasti PIN';

  @override
  String get fingerprintUnlock => 'Otisak prsta 🔓';

  @override
  String get supportSoloDeveloper => 'Razvojni programer podrške';

  @override
  String get supportIntro =>
      'hej 👋 Ja sam solo programer koji marljivo radi na CRYPT-u. Nemam proračun niti korporativno financiranje. U potpunosti se oslanjam na vaše poštenje i empatiju kako biste nastavili poboljšavati aplikaciju i jamčili BEZ REKLAMA ZAUVIJEK.';

  @override
  String get chooseSupportAmount =>
      'Odaberite svoju cijenu (kliznite za podršku):';

  @override
  String get poorGang => 'Ja sam jadna družina 🥀✌️';

  @override
  String get launchOfferMinimum => 'Minimalna ponuda za pokretanje 🚀';

  @override
  String get buyMeCoffee => 'Kupi mi kavu ☕';

  @override
  String get superSupporter => 'Super podrška 🔥';

  @override
  String get feature => 'Značajka';

  @override
  String get freeTier => 'Besplatna razina';

  @override
  String get premium => 'Premija';

  @override
  String get chatLocks => 'Brave za razgovor';

  @override
  String get maxOneRoom => 'Max 1 soba';

  @override
  String get unlimited => 'Neograničeno';

  @override
  String get biometrics => 'Biometrija';

  @override
  String get disabled => '🚫 Onemogućeno';

  @override
  String supportWithSats(String amount) {
    return 'Podrška s $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ Ponuda plaćanja BOLT12 • Dodirnite za kopiranje';

  @override
  String get boltOfferCopied => 'Ponuda plaćanja BOLT12 kopirana';

  @override
  String get tapToCopyBoltOffer =>
      'Dodirnite za kopiranje ponude plaćanja BOLT12';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Jednostavne upute za otključavanje:';

  @override
  String unlockInstructions(String username) {
    return '1. Platite koristeći Phoenix Wallet na Androidu (minimalno 7500 za otključavanje — više se uvijek cijeni).\n2. Napravite snimku zaslona za potvrdu uspješne transakcije.\n3. Pošaljite tu snimku zaslona e-poštom na jounaidnadirmed@gmail.com i recite mi svoje jedinstveno korisničko ime računa: \'$username\' da znam tko je platio.\n4. Unesite bilo što u donji okvir da biste spremili svoj zahtjev na ovaj uređaj:';
  }

  @override
  String get supportRequestHint =>
      'Ovdje upišite svoje ime ili podatke o transakciji...';

  @override
  String get maybeLater => 'Možda kasnije';

  @override
  String get submitProof => 'Pošaljite dokaz';

  @override
  String get couldNotOpenWallet =>
      'Novčanik se nije mogao otvoriti. Kopirajte kod ispod.';

  @override
  String get proofSubmittedSnackbar =>
      'Dokaz je dostavljen. Ručni pregled: 24–48 sati (vikendi nisu uključeni).';

  @override
  String get loadingChats => 'Učitavanje razgovora...';

  @override
  String get noChatsYetTitle => 'Još nema razgovora';

  @override
  String get noChatsYetHint =>
      'Chat počinje kada skenirate CRYPT QR kod druge osobe. Otvorite stranicu sa svojim identitetom da biste podijelili svoj kako bi ga oni mogli skenirati.';

  @override
  String get scanQrToStartChat => 'Skenirajte QR kod';

  @override
  String get noChatsMatchSearch =>
      'Nijedan razgovor ne odgovara vašem pretraživanju';

  @override
  String get noChatsMatchSearchHint =>
      'Pokušajte s drugim imenom ili poništite pretraživanje da biste vidjeli svaki chat.';

  @override
  String get requestSentTitle => 'Zahtjev poslan';

  @override
  String requestSentBody(String username) {
    return 'Vaš zahtjev je otišao na $username. Molimo pričekajte dok ga prihvate.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chat se otvara čim prihvate. Držite CRYPT otvoren na ovom uređaju kako ga ne biste propustili.';

  @override
  String get requestSentGotIt => 'shvaćam';

  @override
  String get scanCouldNotReadCode =>
      'Taj se kod nije mogao pročitati. Skenirajte CRYPT QR kod.';

  @override
  String get scanMissingTheirIdentity =>
      'Tom kodu nedostaje identitet osobe. Skenirajte kod s njihove stranice identiteta.';

  @override
  String get scanOwnIdentityMissing =>
      'Nedostaje vaš vlastiti ključ za šifriranje. Odjavite se i ponovno prijavite, a zatim ponovno skenirajte.';

  @override
  String get noLightningWalletFound =>
      'Nije pronađen Lightning novčanik. Instalirajte jedan ili kopirajte adresu i zalijepite je u novčanik.';

  @override
  String get settingsSectionAppearance => 'Izgled';

  @override
  String get settingsSectionPrivacy => 'Privatnost i sigurnost';

  @override
  String get settingsSectionPremium => 'Premija';

  @override
  String get settingsSectionHelp => 'Pomoć i pravni';

  @override
  String get settingsSectionAdministration => 'administracija';

  @override
  String get settingsSectionAccount => 'Račun';

  @override
  String get settingsProtectTitle => 'Zaštitite postavke glavnom lozinkom';

  @override
  String get settingsProtectSubtitle =>
      'Zahtijeva lozinku za pristup postavkama';

  @override
  String get chatLockSetPinSubtitle =>
      'Dodirnite za postavljanje vlastitog PIN-a za ovaj chat';

  @override
  String get premiumTileTitle => 'Nabavite doživotni Premium';

  @override
  String get premiumActiveSubtitle => 'Premium je uključen za vaš račun';

  @override
  String get premiumPendingSubtitle =>
      'Čeka se da administrator pregleda vaš snimak zaslona';

  @override
  String get premiumHowItWorks => 'Kako funkcionira premium';

  @override
  String get reportProblemTitle => 'Prijavite problem';

  @override
  String get reportProblemSubtitle => 'Bugovi, zloupotreba ili spam';

  @override
  String get adminAccessTitle => 'Administratorski pristup';

  @override
  String get adminAccessSubtitle =>
      'Unesite svoj administratorski kod da otvorite ploču';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — vlastiti kod, samo ovaj chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount jednom sa svojim Lightning novčanikom, a zatim pošaljite snimak zaslona';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Vaša snimka zaslona je unutra. Administrator je provjerava i premium se uključuje za vaš račun unutar $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Platite $amount s $method ili $wallet.\n2. Snimite potvrdu plaćanja.\n3. Pošaljite iz Pošaljite dokaz o plaćanju.\n4. Premium se uključuje i ostaje uključen cijeli život.\n\nCRYPT je izgradio solo programer, a ovo je cijela ponuda: jedno plaćanje, bez pretplate.';
  }

  @override
  String get reportIntro =>
      'Reci nam što se dogodilo. Ako prijavljujete drugu osobu, dodajte njeno korisničko ime kako bismo mogli djelovati na pravom računu.';

  @override
  String get reportSent => 'Izvješće poslano. Hvala.';

  @override
  String get reportSendFailed => 'Nije moguće poslati izvješće.';

  @override
  String get reportTypeLabel => 'Vrsta izvješća';

  @override
  String get reportCategoryBug => 'Bug';

  @override
  String get reportCategoryAbuse => 'Zlostavljanje';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'ostalo';

  @override
  String get reportUsernameLabel => 'Njihovo korisničko ime (nije obavezno)';

  @override
  String get reportUsernameHint => 'npr. netko_koga_želiš_prijavljen';

  @override
  String get reportDetailsLabel => 'Što se dogodilo?';

  @override
  String get reportScreenshotsLabel => 'Snimke zaslona';

  @override
  String get reportAddScreenshot => 'Dodajte snimak zaslona';

  @override
  String get reportSendButton => 'Pošalji izvješće';

  @override
  String get reportPrivacyNote =>
      'Izvještaje pregledava administrator. Snimke zaslona pohranjuju se privatno i vidljive su samo moderatorima.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount jednom, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Nema pretplate i nema se što obnoviti. Plaćajte s $method, pošaljite snimku zaslona potvrde i premium je uključen unutar $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT je izgradio solo programer. Premium je ono zbog čega nema oglasa i aktivno se održava.';

  @override
  String get premiumStepPay => 'Platite svojim novčanikom';

  @override
  String get premiumLightningAddressLabel => 'Munjevita adresa';

  @override
  String get premiumOpenWallet => 'Otvoren novčanik';

  @override
  String get premiumCopyAddress => 'Kopiraj adresu';

  @override
  String get premiumWorksWith =>
      'Radi s Phoenixom i bilo kojim drugim Lightning novčanikom.';

  @override
  String get premiumStepScreenshot => 'Pošaljite svoju snimku zaslona';

  @override
  String get premiumScreenshotHint =>
      'Napravite snimku zaslona potvrde plaćanja u svom Lightning novčaniku i priložite je ispod.';

  @override
  String get premiumAttachScreenshot => 'Priložite snimak zaslona';

  @override
  String get premiumReplaceScreenshot => 'Zamijeni snimak zaslona';

  @override
  String get premiumStepAmount => 'Potvrdite iznos';

  @override
  String get premiumAmountLabel => 'Iznos koji ste platili (USD)';

  @override
  String get premiumNoteLabel => 'Napomena (nije obavezno)';

  @override
  String get premiumSendProof => 'Pošalji moj dokaz';

  @override
  String get premiumAddressCopied => 'Adresa munje je kopirana.';

  @override
  String get premiumAttachConfirmation =>
      'Priložite snimak zaslona svoje potvrde plaćanja.';

  @override
  String get premiumSendProofFailed => 'Nije moguće poslati dokaz o plaćanju.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Minimalni $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Aktivacija traje $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Dokaz primljen. Premium je uključen unutar $window.';
  }

  @override
  String get premiumTableFeature => 'Značajka';

  @override
  String get premiumTableFree => 'besplatno';

  @override
  String get premiumTablePremium => 'Premija';

  @override
  String get premiumTableEncrypted =>
      'Šifrirana razmjena poruka između ravnopravnih korisnika';

  @override
  String get premiumTableMessagesStay => 'Poruke ostaju na vašim uređajima';

  @override
  String get premiumTableChatLocks => 'Razgovori su zaključani vašim PIN-om';

  @override
  String get premiumTableFingerprint => 'Otključaj otiskom prsta ili licem';

  @override
  String get premiumTablePrice => 'Cijena';

  @override
  String get premiumTableAccess => 'Pristup';

  @override
  String get premiumTableIncluded => 'Uključeno';

  @override
  String get premiumTableOneChat => '1 razgovor';

  @override
  String get premiumTableUnlimited => 'Neograničeno';

  @override
  String get premiumTableNotIncluded => 'Nije uključeno';

  @override
  String get premiumTableFreeValue => 'besplatno';

  @override
  String get premiumTableWhileFree => 'Dok je aplikacija besplatna';

  @override
  String get premiumTableLifetime => 'Životni vijek';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Jedna uplata od $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Jedno plaćanje $amount i premije vaši su doživotno. Nema pretplate niti se što obnavlja.';
  }

  @override
  String get settingsSaveFailed =>
      'Nije moguće spremiti tu postavku. Pokušajte ponovno.';

  @override
  String get settingsLockFailed =>
      'Nije moguće zaključati ovaj chat. Pokušajte ponovno.';

  @override
  String get settingsUnlockFailed =>
      'Nije moguće otključati ovaj chat. Pokušajte ponovno.';

  @override
  String pinSetTitle(String chat) {
    return 'Postavite PIN za $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Potvrdite PIN za $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Ovaj PIN otvara samo $chat. Svaki chat ima vlastiti PIN, koji vi odaberete. Ne postoji jedinstveni kod za aplikaciju.';
  }

  @override
  String get pinMismatch =>
      'PIN-ovi se ne podudaraju. Zaključavanje nije omogućeno.';

  @override
  String get biometricNotSetUp =>
      'Na ovom uređaju nije postavljeno otključavanje otiskom prsta ili licem.';

  @override
  String get biometricVerifyFailed =>
      'Nije moguće potvrditi da ste to vi na ovom uređaju.';

  @override
  String get lightningAddressCopied =>
      'Adresa munje je kopirana. Zalijepite ga u novčanik za plaćanje.';

  @override
  String get accountSuspended => 'Račun obustavljen';

  @override
  String get premiumLifetimeAccess => 'Doživotni premium pristup';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Platite $amount od $method na gornju Lightning adresu.';
  }

  @override
  String get premiumActivationStep2 =>
      'Napravite snimku zaslona potvrde plaćanja i pošaljite je kao dokaz plaćanja.';

  @override
  String get pinFourDigits => 'Unesite točno 4 znamenke.';

  @override
  String get scanOwnCode =>
      'To je vaš vlastiti kod. Skenirajte tuđi CRYPT kod da započnete razgovor s njim.';

  @override
  String get couldNotGenerateQrImage => 'Nije moguće generirati QR sliku';

  @override
  String get conversationUpdateFailed =>
      'Ažuriranje razgovora nije uspjelo. Pokušajte ponovno.';

  @override
  String get conversationCreationFailed =>
      'Stvaranje razgovora nije uspjelo. Pokušajte ponovno.';

  @override
  String get accountSuspendedByAdmin =>
      'Administrator je suspendirao ovaj račun.';

  @override
  String get conversationRequestFailedTitle => 'Povezivanje nije uspjelo';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Vašem računu nedostaje korisničko ime. Odjavite se i ponovno prijavite, a zatim pokušajte ponovno.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Nedostaje vaš vlastiti ključ za šifriranje. Odjavite se i ponovno prijavite, a zatim pokušajte ponovno.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Taj kod ne odgovara ovoj vezi. Ponovno skenirajte kod s njihove stranice identiteta.';

  @override
  String get conversationRequestFailedSignaling =>
      'Nije moguće pristupiti poslužitelju da prihvati ovaj zahtjev. Provjerite vezu i pokušajte ponovno.';

  @override
  String get premiumYourLightningWallet => 'vaš Lightning novčanik';

  @override
  String get premiumActivationWindow => '24-48 sati (bez vikenda)';

  @override
  String get premiumLockLimitMessage =>
      'Vaš besplatni račun već zaključava jedan chat. Premium zaključava svaki vaš chat i dopušta da se svaki otvori pomoću vašeg otiska prsta ili lica umjesto PIN-a.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Platite $amount svojim novčanikom';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Dodirnite za kopiranje Lightning adrese';

  @override
  String get fingerprintPremiumNote =>
      'Otključavanje otiskom prsta vrhunska je značajka. U svakom slučaju, kod koji ste postavili pripada samo ovom jednom chatu.';

  @override
  String get thisChat => 'ovaj chat';

  @override
  String get directP2pEncrypted => 'Izravni P2P · šifrirano s kraja na kraj';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Izravni P2P · zaustavljen na koraku $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Izravni P2P · korak $step od $total';
  }

  @override
  String get handshakeStepIdentity => 'Identitet';

  @override
  String get handshakeStepPeer => 'Partner';

  @override
  String get handshakeStepOffer => 'ponuda';

  @override
  String get handshakeStepAnswer => 'odgovori';

  @override
  String get handshakeStepIce => 'LED';

  @override
  String get handshakeStepSecure => 'Sigurno';

  @override
  String get traceIdentityReady => 'identitet spreman';

  @override
  String get tracePeerReady => 'peer veza spremna';

  @override
  String get traceChannelOpen => 'PODATKOVNI KANAL OTVOREN';

  @override
  String traceOfferSent(String username) {
    return 'ponuda poslana na $username';
  }

  @override
  String get traceHandshakeFailed => 'rukovanje nije uspjelo, obnova';

  @override
  String get traceOfferReceived => 'primljena ponuda';

  @override
  String get traceAnswerSent => 'odgovor poslan';

  @override
  String get traceAnswerApplying => 'odgovor je primljen i primjenjuje se';

  @override
  String get traceAnswerApplied => 'odgovor primijenjen';

  @override
  String get traceCandidateReceived => 'kandidat dobio';

  @override
  String get reportValidationTooShort =>
      'Opišite problem u najmanje 10 znakova.';

  @override
  String get reportValidationTooLong =>
      'Molimo da opis bude kraći od 4000 znakova.';

  @override
  String get reportValidationInvalidUsername =>
      'To korisničko ime sadrži znakove koji nisu dopušteni.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Možete priložiti najviše 4 snimke zaslona.';

  @override
  String get reportValidationEmpty => 'Ništa za prijaviti.';

  @override
  String get proofValidationEmpty => 'Ništa za slanje.';

  @override
  String get proofValidationAmountMissing => 'Unesite iznos koji ste platili.';

  @override
  String get proofValidationAmountBelowMin => 'Minimalna uplata je 5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Taj iznos je prevelik.';

  @override
  String get proofValidationAmountInvalid => 'Taj iznos nije valjan broj.';

  @override
  String get proofValidationMethodMissing => 'Odaberite način plaćanja.';

  @override
  String get proofValidationReferenceMissing =>
      'Unesite referencu transakcije s računa.';

  @override
  String get proofValidationReferenceTooLong => 'Ta je referenca preduga.';

  @override
  String get proofValidationNoteTooLong =>
      'Napomena neka bude manja od 500 znakova.';

  @override
  String get chatLockBiometricFailed =>
      'Ovaj je chat zaključan vašim otiskom prsta ili otključavanjem licem i ta provjera nije prošla. Isključite zaključavanje u postavkama ako morate ući bez njega.';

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

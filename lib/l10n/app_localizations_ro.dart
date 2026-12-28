// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appName => 'CRIPTĂ';

  @override
  String get termsAndConditions => 'Termeni și condiții';

  @override
  String get settingsTermsAndConditions => 'Termeni și condiții';

  @override
  String get termsIntro =>
      'CRYPT este o aplicație în stadiu incipient pentru conectarea directă a oamenilor pentru conversații. Sunteți responsabil pentru utilizarea adecvată a aplicației și pentru păstrarea în siguranță a acreditărilor contului dvs.';

  @override
  String get termsConnectivity =>
      'CRYPT folosește servicii online pentru a ajuta dispozitivele să descopere și să stabilească conexiuni. Disponibilitatea și comportamentul conexiunii se pot schimba pe măsură ce aplicația se dezvoltă. Vă rugăm să nu vă bazați pe CRYPT ca singurul vostru mijloc de comunicare.';

  @override
  String get termsAgreement =>
      'Continuând, confirmați că ați citit și sunteți de acord să utilizați CRYPT în conformitate cu acești termeni.';

  @override
  String get agreeTerms => 'Sunt de acord cu Termenii și condițiile';

  @override
  String get agreeAndContinue => 'De acord și continuă';

  @override
  String get beforeYouStart => 'Înainte de a începe';

  @override
  String get connected => 'Conectat';

  @override
  String get connectFirstThenChat => 'Mai întâi conectează-te, apoi chat';

  @override
  String get betaIntro =>
      'CRYPT este o versiune beta timpurie, astfel încât experiența se poate îmbunătăți în versiunile viitoare.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT funcționează ca un walkie-talkie: ambii oameni trebuie să fie online și să aibă CRYPT deschis în același timp pentru a stabili conexiunea.';

  @override
  String get howToUseCrypt =>
      'Cum se utilizează CRYPT:\n1. Scanați codul QR CRYPT al celeilalte persoane.\n2. Ambii oameni au nevoie de CRYPT deschis și online.\n3. Așteptați până când CRYPT stabilește conexiunea P2P.\n4. Așteptați ca starea „Conectare...” să dispară și să fie stabilită conexiunea.\n5. Odată conectat, puteți începe să conversați.';

  @override
  String get messageStorageExplanation =>
      'Mesajele dvs. sunt concepute pentru a călători direct între dispozitivele conectate. CRYPT nu stochează mesajele dvs. de chat pe serverele noastre. Serverul ajută în prezent la conectare și semnalizare, iar istoricul chat-urilor nu este stocat pe server. Dacă cealaltă persoană este offline, conexiunea curentă P2P nu poate fi stabilită.';

  @override
  String get settingsAndSupportExplanation =>
      'Accesați Setări pentru a vă personaliza experiența CRYPT. Mai multe opțiuni de personalizare vor veni în curând.\n\nDoriți să susțineți CRYPT? Puteți găsi opțiunea de donație în Setări.';

  @override
  String get saving => 'Se salvează...';

  @override
  String get continueToCrypt => 'Continuați spre CRYPT';

  @override
  String get showSplashScreen => 'Afișează ecranul de introducere';

  @override
  String get retry => 'Reîncercați';

  @override
  String get connectionFailed => 'Conexiunea a eșuat';

  @override
  String get connectionFailedDetails =>
      'Conexiunea a eșuat. Ambele dispozitive trebuie să fie online cu CRYPT deschis pentru a se conecta.';

  @override
  String get gallery => 'Galerie';

  @override
  String get alignQrCode => 'Aliniați codul QR';

  @override
  String get scanFromGallery => 'SCANARE DIN GALERIE';

  @override
  String get couldNotScanImage => 'Nu s-a putut scana imaginea.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Codul QR nu a putut fi distribuit: $error';
  }

  @override
  String newContact(String username) {
    return 'Contact nou: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Cheia dvs. de criptare publică lipsește.';

  @override
  String get contactEncryptionKeyMissing =>
      'Cheia de criptare a contactului lipsește.';

  @override
  String get localEncryptionKeyMissing => 'Cheia de criptare locală lipsește.';

  @override
  String get noQrCodeFound => 'Nu s-a găsit niciun cod QR în această imagine.';

  @override
  String get shareQrCode => 'Partajați codul QR';

  @override
  String get welcome => 'Bun venit';

  @override
  String get login => 'Conectați-vă';

  @override
  String get signup => 'Înscrieți-vă';

  @override
  String get settings => 'Setări';

  @override
  String get chats => 'Chaturi';

  @override
  String get typeMessage => 'Tastați un mesaj...';

  @override
  String get send => 'Trimite';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Se conectează...';

  @override
  String get connectingP2p => 'Se conectează la P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P nu este gata.';

  @override
  String get searchLanguage => 'Căutați limba...';

  @override
  String get language => 'Limba';

  @override
  String get forceEscapeSignOutTitle => 'DECONECTAREA FORȚĂ?';

  @override
  String get forceEscapeSignOutContent =>
      'AVERTISMENT: Toate datele dispozitivului vor fi șterse.';

  @override
  String get cancel => 'Anulează';

  @override
  String get wipeDevice => 'DISPOZITIV DE ȘTERGERE';

  @override
  String get accountDestructionAlertTitle => 'ȘTERGEREA CONTULUI';

  @override
  String get accountDestructionWarning =>
      'AVERTISMENT: Datele dispozitivului și mesajele de la distanță vor fi șterse.';

  @override
  String get accountDestructionCriticalNotice =>
      'CRITICE: Codurile greșite blochează sistemul. Folosiți parola contului sau evacuarea de urgență.';

  @override
  String verificationSecurityKey(String code) {
    return 'Cheie de securitate: $code';
  }

  @override
  String get copyDigitsHint => 'Copiați cele 5 cifre';

  @override
  String get codeMismatchNotice =>
      'Nepotrivirea codului. Introduceți parola principală sau așteptați 10 minute.';

  @override
  String get accountPasswordLabel => 'Parola contului';

  @override
  String get deleteEverythingPermanently => 'ȘTERGE TOTUL';

  @override
  String get escapeAndPurgeDeviceData => 'Evadare și ștergere a datelor';

  @override
  String get addContact => 'Adăugați contact';

  @override
  String get addContactConfirmation => 'Adăugați această persoană de contact?';

  @override
  String get noMessagesYet => 'Încă nu există mesaje';

  @override
  String get addNewContact => 'Contact nou';

  @override
  String get usernameLabel => 'Nume de utilizator';

  @override
  String get nicknameOptionalLabel => 'Pseudonim (Opțional)';

  @override
  String get add => 'Adăugați';

  @override
  String get usernameCannotBeEmpty => 'Numele de utilizator este necesar';

  @override
  String contactAlreadyExists(String name) {
    return 'Contactul „$name” există deja.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Utilizatorul „$name” nu a fost găsit. Secret partajat indisponibil.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'S-a adăugat $name!';
  }

  @override
  String get contacts => 'Contacte';

  @override
  String get noContactsYet => 'Nicio persoană de contact încă';

  @override
  String get securityLockoutActive => 'Blocare de securitate';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Prea multe încercări. Blocat pentru $minutes min.';
  }

  @override
  String get acknowledge => 'Recunoașteți';

  @override
  String get accessBlocked => 'Acces blocat';

  @override
  String accessSuspended(int minutes) {
    return '5 meciuri ratate. Suspendat pentru $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Deblocare: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Încercări rămase: $count';
  }

  @override
  String get secureKeyPasscode => 'Cod de securitate';

  @override
  String get warningHardwareLockout =>
      'AVERTISMENT: Următoarea eroare blochează securitatea.';

  @override
  String get abort => 'Avorta';

  @override
  String get authenticate => 'Autentificați-vă';

  @override
  String get searchPipelinesHint => 'Căutați conexiuni securizate...';

  @override
  String get zeroPipelinesDiscovered => 'Nu s-au găsit conexiuni.';

  @override
  String get processingDecryption => 'Se decriptează...';

  @override
  String get decrypting => 'Se decriptează...';

  @override
  String get decryptionError => '[Eroare de decriptare]';

  @override
  String get cryptContainerSecure => 'CONTAINER DE CRIPTĂ SIGURĂ';

  @override
  String get connectAnAccount => 'Conectați contul';

  @override
  String get username => 'Nume de utilizator';

  @override
  String get password => 'Parolă';

  @override
  String get enterMasterSecurityPassword =>
      'Introduceți parola dvs. principală';

  @override
  String get pleaseFillAllFields => 'Completați toate câmpurile';

  @override
  String get wrongUsernameOrPassword => 'Nume de utilizator sau parolă greșite';

  @override
  String loginError(String error) {
    return 'Eroare de conectare: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Fără cont? Înscrie-te';

  @override
  String get myIdentity => 'Identitatea mea';

  @override
  String get scanToAddMe => 'Scanează pentru a mă adăuga';

  @override
  String get shareProfileLink => 'Partajați profilul';

  @override
  String addMeOnCrypt(String link) {
    return 'Adaugă-mă pe CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Scanați QR';

  @override
  String get invalidCryptQrFormat => 'Cod QR CRYPT nevalid.';

  @override
  String get userScanned => 'Utilizator scanat!';

  @override
  String addingUser(String username) {
    return 'Se adaugă $username...';
  }

  @override
  String get defaultUser => 'Utilizator';

  @override
  String get createAccount => 'Creați cont';

  @override
  String get keepPasswordSecureHint =>
      'Păstrați-o în siguranță. Parola nu poate fi schimbată.';

  @override
  String get pleaseFillInAllFields => 'Completați toate câmpurile';

  @override
  String get usernameExceedsLimit =>
      'Nume de utilizator maxim: 20 de caractere';

  @override
  String get invalidUsernameCharacters =>
      'Folosiți numai litere, cifre, _ sau -.';

  @override
  String get weakPasswordNotice =>
      'Folosiți 8+ caractere, 1 număr, 1 majuscule.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Nu s-a putut genera un nume de utilizator unic.';

  @override
  String get accountCreated => 'Cont creat';

  @override
  String yourUsernameIs(String username) {
    return 'Numele dvs. de utilizator:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Numele de utilizator „$chosen” este preluat.\n\nNumele dvs. de utilizator:\n\n$assigned\n\nPăstrați-l pentru autentificare.';
  }

  @override
  String get continueText => 'Continuă';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Crearea identității a eșuat: $error';
  }

  @override
  String get welcomeToCrypt => 'Bun venit la CRYPT';

  @override
  String get signupDescription =>
      'Creați un nume de utilizator și o parolă pentru a genera chei P2P.';

  @override
  String get chooseAUsername => 'Alegeți un nume de utilizator';

  @override
  String get usernameHelperText =>
      'Nu folosi numele tău real. Se adaugă un sufix dacă este luat.';

  @override
  String get masterAuthenticationRequired => 'Autentificare principală';

  @override
  String get verify => 'Verificați';

  @override
  String get darkThemeMode => 'Tema întunecată';

  @override
  String get secureConversations => 'Conversații sigure';

  @override
  String get noActiveConversations =>
      'Nu există discuții active. Porniți unul pentru a activa blocările.';

  @override
  String get logout => 'Deconectare';

  @override
  String get wipeDeviceAndEscape => 'DISPOZITIV DE ȘTERGERE';

  @override
  String get falsePassword => 'Parolă greșită';

  @override
  String accessSuspendedTimer(String time) {
    return 'Accesul suspendat. Încercați din nou în $time.';
  }

  @override
  String get selectSecureLockMethod => 'Selectați Metoda de blocare';

  @override
  String get selectSecureLockDescription =>
      'Blocare cu amprentă sau PIN din 4 cifre?';

  @override
  String get fourDigitPin => 'PIN din 4 cifre';

  @override
  String get fingerprintUnlock => 'Amprenta 🔓';

  @override
  String get supportSoloDeveloper => 'Dezvoltator de asistență';

  @override
  String get supportIntro =>
      'Hei! 👋 Sunt un dezvoltator solo care lucrează din greu la CRYPT. Nu am buget sau finanțare corporativă. Mă bazez în totalitate pe onestitatea și empatia dvs. pentru a continua îmbunătățirea aplicației și pentru a garanta NU Anunțuri pentru totdeauna.';

  @override
  String get chooseSupportAmount =>
      'Alegeți prețul dvs. (glisați pentru a susține):';

  @override
  String get poorGang => 'Sunt săraca bandă 🥀✌️';

  @override
  String get launchOfferMinimum => 'Lansați oferta minimă 🚀';

  @override
  String get buyMeCoffee => 'Cumpără-mi o cafea ☕';

  @override
  String get superSupporter => 'Super susținător 🔥';

  @override
  String get feature => 'Caracteristică';

  @override
  String get freeTier => 'Nivel gratuit';

  @override
  String get premium => 'Premium';

  @override
  String get chatLocks => 'Blocări chat';

  @override
  String get maxOneRoom => 'Max 1 camera';

  @override
  String get unlimited => 'Nelimitat';

  @override
  String get biometrics => 'Biometrie';

  @override
  String get disabled => '🚫 Dezactivat';

  @override
  String supportWithSats(String amount) {
    return 'Suport cu $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ Oferta de plată BOLT12 • Atingeți pentru a copia';

  @override
  String get boltOfferCopied => 'Oferta de plată BOLT12 copiată';

  @override
  String get tapToCopyBoltOffer =>
      'Atingeți pentru a copia oferta de plată BOLT12';

  @override
  String get simpleInstructionsToUnlock =>
      '📬 Instrucțiuni simple pentru deblocare:';

  @override
  String unlockInstructions(String username) {
    return '1. Plătiți folosind portofelul Phoenix pe Android (minimum 7.500 pentru a debloca - mai mult este întotdeauna apreciat).\n2. Faceți o captură de ecran a ecranului de confirmare a tranzacției cu succes.\n3. Trimiteți prin e-mail acea captură de ecran la jounaidnadirmed@gmail.com și spuneți-mi numele de utilizator unic al contului dvs.: „$username”, ca să știu cine a plătit.\n4. Introdu orice în caseta de mai jos pentru a salva solicitarea pe acest dispozitiv:';
  }

  @override
  String get supportRequestHint =>
      'Introdu numele sau informațiile despre tranzacție aici...';

  @override
  String get maybeLater => 'Poate Mai târziu';

  @override
  String get submitProof => 'Trimiteți dovada';

  @override
  String get couldNotOpenWallet =>
      'Portofelul nu s-a putut deschide. Copiați codul de mai jos.';

  @override
  String get proofSubmittedSnackbar =>
      'Dovada depusă. Revizuire manuală: 24–48 de ore (exclus weekend-urile).';

  @override
  String get loadingChats => 'Se încarcă chat-urile...';

  @override
  String get noChatsYetTitle => 'Încă nu există discuții';

  @override
  String get noChatsYetHint =>
      'Un chat începe atunci când scanați codul QR CRYPT al celeilalte persoane. Deschide-ți pagina de identitate pentru a o distribui pe a ta, astfel încât aceștia să o poată scana.';

  @override
  String get scanQrToStartChat => 'Scanați un cod QR';

  @override
  String get noChatsMatchSearch => 'Niciun chat nu corespunde căutării tale';

  @override
  String get noChatsMatchSearchHint =>
      'Încercați un alt nume sau ștergeți căutarea pentru a vedea fiecare chat.';

  @override
  String get requestSentTitle => 'Solicitare trimisă';

  @override
  String requestSentBody(String username) {
    return 'Solicitarea dvs. a fost trimisă la $username. Vă rugăm să așteptați până când ei îl acceptă.';
  }

  @override
  String get requestSentKeepOpen =>
      'Chatul se deschide imediat ce acceptă. Păstrați CRYPT deschis pe acest dispozitiv pentru a nu-l rata.';

  @override
  String get requestSentGotIt => 'Am înțeles';

  @override
  String get scanCouldNotReadCode =>
      'Codul respectiv nu a putut fi citit. Scanați un cod QR CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'În acel cod îi lipsește identitatea persoanei. Scanează codul de pe pagina lor de identitate.';

  @override
  String get scanOwnIdentityMissing =>
      'Lipsește propria cheie de criptare. Deconectați-vă și reconectați-vă, apoi scanați din nou.';

  @override
  String get noLightningWalletFound =>
      'Nu a fost găsit niciun portofel Lightning. Instalați unul sau copiați adresa și inserați-o într-un portofel.';

  @override
  String get settingsSectionAppearance => 'Aspectul';

  @override
  String get settingsSectionPrivacy => 'Confidențialitate și securitate';

  @override
  String get settingsSectionPremium => 'Premium';

  @override
  String get settingsSectionHelp => 'Ajutor și legal';

  @override
  String get settingsSectionAdministration => 'Administrare';

  @override
  String get settingsSectionAccount => 'Cont';

  @override
  String get settingsProtectTitle => 'Protejați setările cu parola principală';

  @override
  String get settingsProtectSubtitle =>
      'Solicitați parola pentru a accesa setările';

  @override
  String get chatLockSetPinSubtitle =>
      'Atingeți pentru a vă seta propriul PIN pentru acest chat';

  @override
  String get premiumTileTitle => 'Obțineți Premium pe viață';

  @override
  String get premiumActiveSubtitle => 'Premium este activat pentru contul dvs';

  @override
  String get premiumPendingSubtitle =>
      'Se așteaptă ca un administrator să-ți examineze captura de ecran';

  @override
  String get premiumHowItWorks => 'Cum funcționează premium';

  @override
  String get reportProblemTitle => 'Raportați o problemă';

  @override
  String get reportProblemSubtitle => 'Erori, abuz sau spam';

  @override
  String get adminAccessTitle => 'Acces de administrator';

  @override
  String get adminAccessSubtitle =>
      'Introdu codul de administrator pentru a deschide panoul';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — cod propriu, numai acest chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount o dată cu portofelul Lightning, apoi trimiteți o captură de ecran';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Captura dvs. de ecran este în. Un administrator o verifică și premium se activează pentru contul dvs. în $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Plătiți $amount cu $method sau $wallet.\n2. Captură de ecran a confirmării plății.\n3. Trimiteți-l de la Trimiteți dovada plății.\n4. Premium pornește și rămâne pe viață.\n\nCRYPT este construit de un dezvoltator solo, iar aceasta este întreaga ofertă: o singură plată, fără abonament.';
  }

  @override
  String get reportIntro =>
      'Spune-ne ce sa întâmplat. Dacă raportați o altă persoană, adăugați numele de utilizator al acesteia, astfel încât să putem acționa în contul potrivit.';

  @override
  String get reportSent => 'Raport trimis. Multumesc.';

  @override
  String get reportSendFailed => 'Nu s-a putut trimite raportul.';

  @override
  String get reportTypeLabel => 'Tipul raportului';

  @override
  String get reportCategoryBug => 'Bug';

  @override
  String get reportCategoryAbuse => 'Abuz';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Altele';

  @override
  String get reportUsernameLabel => 'Numele lor de utilizator (opțional)';

  @override
  String get reportUsernameHint => 'de ex. cineva_pe_vrei_raportat';

  @override
  String get reportDetailsLabel => 'Ce sa întâmplat?';

  @override
  String get reportScreenshotsLabel => 'Capturi de ecran';

  @override
  String get reportAddScreenshot => 'Adăugați captură de ecran';

  @override
  String get reportSendButton => 'Trimite raport';

  @override
  String get reportPrivacyNote =>
      'Rapoartele sunt examinate de un administrator. Capturile de ecran sunt stocate în mod privat și sunt vizibile numai pentru moderatori.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount o dată, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Fără abonament și nimic de reînnoit. Plătiți cu $method, trimiteți o captură de ecran a confirmării, iar premium este activat în $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT este construit de un dezvoltator solo. Premium este ceea ce îl menține fără reclame și întreținut activ.';

  @override
  String get premiumStepPay => 'Plătește cu portofelul';

  @override
  String get premiumLightningAddressLabel => 'Adresă fulger';

  @override
  String get premiumOpenWallet => 'Deschide portofelul';

  @override
  String get premiumCopyAddress => 'Copiați adresa';

  @override
  String get premiumWorksWith =>
      'Funcționează cu Phoenix și orice alt portofel Lightning.';

  @override
  String get premiumStepScreenshot => 'Trimiteți captura de ecran';

  @override
  String get premiumScreenshotHint =>
      'Faceți o captură de ecran a confirmării plății în portofelul Lightning și atașați-o mai jos.';

  @override
  String get premiumAttachScreenshot => 'Atașați captură de ecran';

  @override
  String get premiumReplaceScreenshot => 'Înlocuiește captura de ecran';

  @override
  String get premiumStepAmount => 'Confirmați suma';

  @override
  String get premiumAmountLabel => 'Suma plătită (USD)';

  @override
  String get premiumNoteLabel => 'Notă (opțional)';

  @override
  String get premiumSendProof => 'Trimite-mi dovada';

  @override
  String get premiumAddressCopied => 'Adresa fulgerului a fost copiată.';

  @override
  String get premiumAttachConfirmation =>
      'Atașați o captură de ecran a confirmării plății.';

  @override
  String get premiumSendProofFailed => 'Nu s-a putut trimite dovada plății.';

  @override
  String premiumAmountHelper(String amount) {
    return '$amount minim.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Activarea durează $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Dovada primita. Premium este activat în $window.';
  }

  @override
  String get premiumTableFeature => 'Caracteristică';

  @override
  String get premiumTableFree => 'Gratuit';

  @override
  String get premiumTablePremium => 'Premium';

  @override
  String get premiumTableEncrypted => 'Mesagerie criptată peer-to-peer';

  @override
  String get premiumTableMessagesStay => 'Mesajele rămân pe dispozitivele dvs';

  @override
  String get premiumTableChatLocks => 'Chat-uri blocate cu propriul tău PIN';

  @override
  String get premiumTableFingerprint => 'Deblocați cu amprenta sau cu fața';

  @override
  String get premiumTablePrice => 'Preț';

  @override
  String get premiumTableAccess => 'Acces';

  @override
  String get premiumTableIncluded => 'Inclus';

  @override
  String get premiumTableOneChat => '1 conversație';

  @override
  String get premiumTableUnlimited => 'Nelimitat';

  @override
  String get premiumTableNotIncluded => 'Nu este inclus';

  @override
  String get premiumTableFreeValue => 'Gratuit';

  @override
  String get premiumTableWhileFree => 'În timp ce aplicația este gratuită';

  @override
  String get premiumTableLifetime => 'Toată viața';

  @override
  String premiumTableOnePayment(String amount) {
    return 'O singură plată de $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'O singură plată de $amount și premium este a ta pe viață. Nu există abonament și nimic de reînnoit.';
  }

  @override
  String get settingsSaveFailed =>
      'Nu s-a putut salva acea setare. Încearcă din nou.';

  @override
  String get settingsLockFailed =>
      'Nu s-a putut bloca acest chat. Încearcă din nou.';

  @override
  String get settingsUnlockFailed =>
      'Nu s-a putut debloca acest chat. Încearcă din nou.';

  @override
  String pinSetTitle(String chat) {
    return 'Setați un PIN pentru $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Confirmați codul PIN pentru $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Acest PIN deschide numai $chat. Fiecare chat are propriul PIN, ales de tine. Nu există un singur cod pentru aplicație.';
  }

  @override
  String get pinMismatch =>
      'Codurile PIN nu se potriveau. Blocarea nu este activată.';

  @override
  String get biometricNotSetUp =>
      'Nu este configurată nicio amprentă digitală sau deblocare facială pe acest dispozitiv.';

  @override
  String get biometricVerifyFailed =>
      'Nu s-a putut verifica dacă sunteți dvs. pe acest dispozitiv.';

  @override
  String get lightningAddressCopied =>
      'Adresa fulgerului a fost copiată. Lipiți-l într-un portofel pentru a plăti.';

  @override
  String get accountSuspended => 'Cont suspendat';

  @override
  String get premiumLifetimeAccess => 'Acces Premium pe viață';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Plătiți $amount de la $method la adresa Lightning de mai sus.';
  }

  @override
  String get premiumActivationStep2 =>
      'Faceți o captură de ecran a confirmării plății și trimiteți-o ca dovadă a plății.';

  @override
  String get pinFourDigits => 'Introduceți exact 4 cifre.';

  @override
  String get scanOwnCode =>
      'Acesta este propriul tău cod. Scanează codul CRYPT al altcuiva pentru a începe o conversație cu el.';

  @override
  String get couldNotGenerateQrImage => 'Nu s-a putut genera imaginea QR';

  @override
  String get conversationUpdateFailed =>
      'Actualizarea conversației a eșuat. Încearcă din nou.';

  @override
  String get conversationCreationFailed =>
      'Crearea conversației a eșuat. Încearcă din nou.';

  @override
  String get accountSuspendedByAdmin =>
      'Acest cont a fost suspendat de un administrator.';

  @override
  String get conversationRequestFailedTitle => 'Nu s-a putut conecta';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Contului tău lipsește un nume de utilizator. Deconectați-vă și reconectați-vă, apoi încercați din nou.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Lipsește propria cheie de criptare. Deconectați-vă și reconectați-vă, apoi încercați din nou.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Codul respectiv nu se potrivește cu această conexiune. Scanează din nou codul de pe pagina lor de identitate.';

  @override
  String get conversationRequestFailedSignaling =>
      'Nu s-a putut ajunge la server pentru a accepta această solicitare. Verificați conexiunea și încercați din nou.';

  @override
  String get premiumYourLightningWallet => 'portofelul tău Lightning';

  @override
  String get premiumActivationWindow => '24-48 de ore (exclusiv weekend-uri)';

  @override
  String get premiumLockLimitMessage =>
      'Contul tău gratuit blochează deja un chat. Premium blochează fiecare chat pe care îl ai și le permite să se deschidă cu amprenta digitală sau cu fața în loc de un PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Plătește $amount cu portofelul tău';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Atingeți pentru a copia adresa Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Deblocarea cu amprentă este o caracteristică premium. Oricum, codul pe care l-ați setat aparține numai acestui chat.';

  @override
  String get thisChat => 'acest chat';

  @override
  String get directP2pEncrypted => 'P2P direct · criptat end-to-end';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'P2P direct · oprit la pasul $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'P2P direct · pasul $step din $total';
  }

  @override
  String get handshakeStepIdentity => 'Identitatea';

  @override
  String get handshakeStepPeer => 'Partener';

  @override
  String get handshakeStepOffer => 'Oferta';

  @override
  String get handshakeStepAnswer => 'Raspunde';

  @override
  String get handshakeStepIce => 'gheață';

  @override
  String get handshakeStepSecure => 'Securizat';

  @override
  String get traceIdentityReady => 'identitate gata';

  @override
  String get tracePeerReady => 'conexiune peer gata';

  @override
  String get traceChannelOpen => 'CANAL DE DATE DESCHIS';

  @override
  String traceOfferSent(String username) {
    return 'oferta trimisă la $username';
  }

  @override
  String get traceHandshakeFailed =>
      'strângerea de mână a eșuat, reconstruirea';

  @override
  String get traceOfferReceived => 'oferta primita';

  @override
  String get traceAnswerSent => 'raspuns trimis';

  @override
  String get traceAnswerApplying => 'răspuns primit și în curs de aplicare';

  @override
  String get traceAnswerApplied => 'răspunsul aplicat';

  @override
  String get traceCandidateReceived => 'candidat primit';

  @override
  String get reportValidationTooShort =>
      'Vă rugăm să descrieți problema în cel puțin 10 caractere.';

  @override
  String get reportValidationTooLong =>
      'Vă rugăm să păstrați descrierea sub 4000 de caractere.';

  @override
  String get reportValidationInvalidUsername =>
      'Acest nume de utilizator conține caractere care nu sunt permise.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Puteți atașa cel mult 4 capturi de ecran.';

  @override
  String get reportValidationEmpty => 'Nimic de raportat.';

  @override
  String get proofValidationEmpty => 'Nimic de depus.';

  @override
  String get proofValidationAmountMissing => 'Introduceți suma plătită.';

  @override
  String get proofValidationAmountBelowMin => 'Plata minimă este de 5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Suma aceea este prea mare.';

  @override
  String get proofValidationAmountInvalid =>
      'Această sumă nu este un număr valid.';

  @override
  String get proofValidationMethodMissing => 'Alegeți cum ați plătit.';

  @override
  String get proofValidationReferenceMissing =>
      'Introduceți referința tranzacției din chitanța dvs.';

  @override
  String get proofValidationReferenceTooLong => 'Referința este prea lungă.';

  @override
  String get proofValidationNoteTooLong =>
      'Vă rugăm să păstrați nota sub 500 de caractere.';

  @override
  String get chatLockBiometricFailed =>
      'Acest chat este blocat cu amprenta sau cu deblocarea facială, iar verificarea nu a trecut. Dezactivați blocarea în Setări dacă trebuie să intrați fără el.';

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

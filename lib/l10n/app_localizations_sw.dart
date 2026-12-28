// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Vigezo &amp; Masharti';

  @override
  String get settingsTermsAndConditions => 'Vigezo &amp; Masharti';

  @override
  String get termsIntro =>
      'CRYPT ni programu ya hatua za mwanzo kwa ajili ya kuunganisha watu moja kwa moja kwa ajili ya mazungumzo. Una jukumu la kutumia programu ipasavyo na kuweka vitambulisho vya akaunti yako salama.';

  @override
  String get termsConnectivity =>
      'CRYPT hutumia huduma za mtandaoni kusaidia vifaa kugundua na kuanzisha muunganisho. Upatikanaji na mwenendo wa muunganisho unaweza kubadilika kadiri programu inavyoendelea. Tafadhali usitegemee CRYPT kama njia yako pekee ya mawasiliano.';

  @override
  String get termsAgreement =>
      'Kwa kuendelea, unathibitisha kwamba umesoma na unakubali kutumia fumbo chini YA masharti haya.';

  @override
  String get agreeTerms => 'Ninakubali vigezo na masharti';

  @override
  String get agreeAndContinue => 'Kubali na uendelee';

  @override
  String get beforeYouStart => 'Vidokezo kabla ya kuanza ';

  @override
  String get connected => 'Imeunganishwa';

  @override
  String get connectFirstThenChat => 'Unganisha kwanza, kisha gumzo';

  @override
  String get betaIntro =>
      'CRYPT ni toleo la awali la beta, kwa hivyo tukio linaweza kuboreshwa katika matoleo ya baadaye.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT inafanya kazi kama walkie-talkie: watu wote wawili wanahitaji kuwa mtandaoni na kuwa na CRYPT wazi wakati huo huo ili kuanzisha muunganisho.';

  @override
  String get howToUseCrypt =>
      'Jinsi ya kutumia FUMBO:\n1. Changanua msimbo wa siri wa QR WA mtu mwingine.\n2. Watu wote wawili wanahitaji FUMBO wazi na mtandaoni.\n3. Subiri wakati FUMBO linaanzisha muunganisho wa P2P.\n4. Subiri hali ya \"Kuunganisha...\" ipotee na muunganisho uanzishwe.\n5. Mara baada ya kuunganishwa, unaweza kuanza kuzungumza.';

  @override
  String get messageStorageExplanation =>
      'Ujumbe wako umeundwa kusafiri moja kwa moja kati ya vifaa vilivyounganishwa. CRYPT haihifadhi ujumbe wako wa gumzo kwenye seva zetu. Seva kwa sasa husaidia na muunganisho na ishara, na historia ya gumzo haijahifadhiwa kwenye seva. Ikiwa mtu mwingine yuko nje ya mtandao, muunganisho wa sasa wa P2P hauwezi kuanzishwa.';

  @override
  String get settingsAndSupportExplanation =>
      'Tembelea Mipangilio ili kufanya tukio lako la KISIRI liwe mahususi. Machaguo zaidi ya marekebisho yanakuja hivi karibuni.\n\nUngependa kuunga mkono USIMBUAJI? Unaweza kupata chaguo la mchango katika Mipangilio.';

  @override
  String get saving => 'Akiba';

  @override
  String get continueToCrypt => 'Endelea kupiga KELELE';

  @override
  String get showSplashScreen => 'Onyesha skrini ya kupeperusha';

  @override
  String get retry => 'Jaribu tena';

  @override
  String get connectionFailed => 'Muunganisho umeshindwa';

  @override
  String get connectionFailedDetails =>
      'Muunganisho umeshindikana. Vifaa vyote viwili lazima viwe mtandaoni na FUMBO limefunguliwa ili kuunganishwa.';

  @override
  String get gallery => 'Kihifadhi';

  @override
  String get alignQrCode => 'PANGILIA MSIMBO WA QR';

  @override
  String get scanFromGallery => 'CHANGANUA KUTOKA KWENYE NYUMBA YA SANAA';

  @override
  String get couldNotScanImage => 'Haikuweza kuchanganua picha.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Haikuweza kushiriki msimbo wa QR: $error';
  }

  @override
  String newContact(String username) {
    return 'Anwani mpya: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Ufunguo wako wa usimbaji fiche wa umma haupo.';

  @override
  String get contactEncryptionKeyMissing =>
      'Ufunguo wa usimbaji fiche wa mawasiliano haupo.';

  @override
  String get localEncryptionKeyMissing =>
      'Ufunguo wa usimbaji fiche wa eneo husika haupo.';

  @override
  String get noQrCodeFound =>
      'Hakuna msimbo wa QR unaopatikana kwenye picha hii.';

  @override
  String get shareQrCode => 'Shiriki Msimbo wa QR';

  @override
  String get welcome => 'Karibu';

  @override
  String get login => 'Ingia';

  @override
  String get signup => 'Jisajili';

  @override
  String get settings => 'Mipangilio';

  @override
  String get chats => 'Mazungumzo';

  @override
  String get typeMessage => 'Andika ujumbe...';

  @override
  String get send => 'Tuma';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Inaunganisha...';

  @override
  String get connectingP2p => 'Inaunganisha kwenye P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P haiko tayari.';

  @override
  String get searchLanguage => 'Tafuta lugha...';

  @override
  String get language => 'Lugha';

  @override
  String get forceEscapeSignOutTitle => 'LAZIMISHA KUJIONDOA KWA DHARURA?';

  @override
  String get forceEscapeSignOutContent =>
      'ONYO: Kitendo hiki kitafuta kabisa data zote kutoka kwenye kifaa hiki.';

  @override
  String get cancel => 'Ghairi';

  @override
  String get wipeDevice => 'FUTA KIFAA';

  @override
  String get accountDestructionAlertTitle => 'TAHADHARI YA KUFUTA AKAUNTI';

  @override
  String get accountDestructionWarning =>
      'ONYO: Kitendo hiki kitafuta data zako zote kutoka kwenye kifaa hiki. Baada ya kuunganishwa kwenye Intaneti, amri ya mbali ya kujiharibu itaamilishwa. Ujumbe wote uliotumwa kutoka kwa kitambulisho chako cha kipekee cha mtumiaji utafutwa kabisa kutoka kwenye kumbukumbu za vifaa vyote vya mawasiliano.';

  @override
  String get accountDestructionCriticalNotice =>
      'MUHIMU SANA: Ukiingiza nambari hizi za uthibitishaji kimakosa, mfumo utafunga kifaa. Ili kukifungua, lazima uweke Nenosiri Kuu la Akaunti au utumie njia ya dharura ya kutoroka, ambayo itafuta kabisa data kwenye kifaa hiki mara moja.';

  @override
  String verificationSecurityKey(String code) {
    return 'Ufunguo wa Usalama wa Uthibitishaji: $code';
  }

  @override
  String get copyDigitsHint => 'Nakili tarakimu 5 zilizo hapo juu';

  @override
  String get codeMismatchNotice =>
      'Msimbo haulingani. Weka Nenosiri Kuu ili kupita ulinzi au subiri dakika 10.';

  @override
  String get accountPasswordLabel => 'Nenosiri la Akaunti';

  @override
  String get deleteEverythingPermanently => 'FUTA KILA KITU KABISA';

  @override
  String get escapeAndPurgeDeviceData => 'Toka na ufute data ya kifaa';

  @override
  String get addContact => 'Ongeza anwani';

  @override
  String get addContactConfirmation => 'Ongeza anwani hii?';

  @override
  String get noMessagesYet => 'Bado hakuna ujumbe';

  @override
  String get addNewContact => 'Ongeza anwani mpya';

  @override
  String get usernameLabel => 'Jina la mtumiaji';

  @override
  String get nicknameOptionalLabel => 'Jina la utani (si lazima)';

  @override
  String get add => 'Ongeza';

  @override
  String get usernameCannotBeEmpty => 'Jina la mtumiaji haliwezi kuwa tupu';

  @override
  String contactAlreadyExists(String name) {
    return 'Anwani «$name» tayari ipo kwenye kitabu chako cha anwani.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Mtumiaji «$name» hakupatikana kwenye sajili ya mtandao. Haiwezekani kuunda siri ya pamoja.';
  }

  @override
  String successfullyAddedContact(String name) {
    return 'Anwani $name imeongezwa kwa mafanikio!';
  }

  @override
  String get contacts => 'Anwani';

  @override
  String get noContactsYet => 'Bado hakuna anwani';

  @override
  String get securityLockoutActive => 'Kufungiwa kwa usalama kumewashwa';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Majaribio mengi yasiyo sahihi. Ufikiaji umefungwa kwa dakika $minutes.';
  }

  @override
  String get acknowledge => 'Nimeelewa';

  @override
  String get accessBlocked => 'Ufikiaji umezuiwa';

  @override
  String accessSuspended(int minutes) {
    return 'Majaribio 5 ya uthibitishaji hayakufaulu. Ufikiaji umesimamishwa kwa dakika $minutes zijazo.';
  }

  @override
  String get ok => 'Sawa';

  @override
  String unlockSecureNode(String username) {
    return 'Fungua nodi salama: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Majaribio ya uthibitishaji yaliyosalia: $count';
  }

  @override
  String get secureKeyPasscode => 'Msimbo wa ufunguo wa usalama';

  @override
  String get warningHardwareLockout =>
      'ONYO: Hitilafu nyingine itasababisha mfumo wa usalama kufunga kifaa.';

  @override
  String get abort => 'Ghairi';

  @override
  String get authenticate => 'Thibitisha';

  @override
  String get searchPipelinesHint =>
      'Inatafuta miunganisho salama inayotumika...';

  @override
  String get zeroPipelinesDiscovered =>
      'Hakuna miunganisho inayolingana iliyopatikana.';

  @override
  String get processingDecryption => 'Inasimbua...';

  @override
  String get decrypting => 'Inasimbua...';

  @override
  String get decryptionError => '[Hitilafu ya usimbuaji]';

  @override
  String get cryptContainerSecure => 'KONTEINA YA CRYPT IMELINDWA';

  @override
  String get connectAnAccount => 'Unganisha akaunti';

  @override
  String get username => 'Jina la mtumiaji';

  @override
  String get password => 'Nenosiri';

  @override
  String get enterMasterSecurityPassword => 'Weka Nenosiri Kuu la Usalama';

  @override
  String get pleaseFillAllFields => 'Tafadhali jaza sehemu zote';

  @override
  String get wrongUsernameOrPassword =>
      'Jina la mtumiaji au nenosiri si sahihi';

  @override
  String loginError(String error) {
    return 'Hitilafu ya kuingia: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Huna akaunti? Jisajili';

  @override
  String get myIdentity => 'Utambulisho wangu';

  @override
  String get scanToAddMe => 'Changanua ili kuniongeza';

  @override
  String get shareProfileLink => 'Shiriki kiungo cha wasifu';

  @override
  String addMeOnCrypt(String link) {
    return 'Niongeze kwenye CRYPT!\n\n$link';
  }

  @override
  String get scanQr => 'Changanua QR';

  @override
  String get invalidCryptQrFormat =>
      'Muundo wa msimbo wa QR wa CRYPT si sahihi.';

  @override
  String get userScanned => 'Mtumiaji amechanganuliwa!';

  @override
  String addingUser(String username) {
    return 'Inaongeza $username...';
  }

  @override
  String get defaultUser => 'Mtumiaji';

  @override
  String get createAccount => 'Unda akaunti';

  @override
  String get keepPasswordSecureHint =>
      'Hifadhi nenosiri lako mahali salama. Huwezi kulibadilisha.';

  @override
  String get pleaseFillInAllFields => 'Tafadhali jaza sehemu zote';

  @override
  String get usernameExceedsLimit =>
      'Jina la mtumiaji haliwezi kuwa na zaidi ya herufi 20';

  @override
  String get invalidUsernameCharacters =>
      'Jina la mtumiaji linaweza kuwa na herufi, nambari, alama ya chini (_) na vistari (-) pekee';

  @override
  String get weakPasswordNotice =>
      'Nenosiri lazima liwe na angalau herufi 8, liwe na nambari na herufi kubwa';

  @override
  String get unableToGenerateUniqueUsername =>
      'Imeshindwa kuunda jina la mtumiaji la kipekee.';

  @override
  String get accountCreated => 'Akaunti imeundwa';

  @override
  String yourUsernameIs(String username) {
    return 'Jina lako la mtumiaji ni:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Jina la mtumiaji «$chosen» tayari limechukuliwa.\n\nJina lako la mtumiaji ni:\n\n$assigned\n\nLikumbuke. Utalihitaji ili kuingia.';
  }

  @override
  String get continueText => 'Endelea';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Imeshindwa kuunda utambulisho salama: $error';
  }

  @override
  String get welcomeToCrypt => 'Karibu kwenye CRYPT';

  @override
  String get signupDescription =>
      'Unda jina la mtumiaji na nenosiri ili kuzalisha funguo zako za usimbaji fiche wa P2P.';

  @override
  String get chooseAUsername => 'Chagua jina la mtumiaji';

  @override
  String get usernameHelperText =>
      'Usitumie jina lako halisi. Ikiwa jina la mtumiaji tayari limechukuliwa, tutaongeza kiambishi tamati cha kipekee kiotomatiki.';

  @override
  String get masterAuthenticationRequired => 'Uthibitishaji mkuu unahitajika';

  @override
  String get verify => 'Thibitisha';

  @override
  String get darkThemeMode => 'Mandhari meusi';

  @override
  String get secureConversations => 'Mazungumzo salama';

  @override
  String get noActiveConversations =>
      'Hakuna mazungumzo yanayotumika. Anzisha mazungumzo ili kuwezesha kufuli za usalama.';

  @override
  String get logout => 'Ondoka';

  @override
  String get wipeDeviceAndEscape => 'FUTA KIFAA NA TOKA';

  @override
  String get falsePassword => 'Nenosiri lisilo sahihi';

  @override
  String accessSuspendedTimer(String time) {
    return 'Ufikiaji umesimamishwa kwa sababu za usalama. Jaribu tena baada ya $time.';
  }

  @override
  String get selectSecureLockMethod => 'Chagua njia ya kufuli salama';

  @override
  String get selectSecureLockDescription =>
      'Je, ungependa kufunga mazungumzo haya kwa kutumia alama ya kidole ya kifaa au PIN ya kawaida ya tarakimu 4?';

  @override
  String get fourDigitPin => 'PIN ya tarakimu 4';

  @override
  String get fingerprintUnlock => 'Alama ya kidole 🔓';

  @override
  String get supportSoloDeveloper => 'Msaidie msanidi programu huru';

  @override
  String get supportIntro =>
      'Habari! 👋 Mimi ni msanidi wa solo ninafanya kazi kwa bidii kwenye CRYPT. Sina bajeti au ufadhili wa shirika. Ninategemea kabisa uaminifu wako na huruma yako ili kuendelea kuboresha programu na kukuhakikishia HAKUNA MATANGAZO MILELE.';

  @override
  String get chooseSupportAmount => 'Chagua Bei Yako (Slaidi ili kuauni):';

  @override
  String get poorGang => 'Mimi ni genge masikini 🥀✌️';

  @override
  String get launchOfferMinimum => 'Zindua Kima cha Chini cha Ofa 🚀';

  @override
  String get buyMeCoffee => 'Ninunulie Kahawa ☕';

  @override
  String get superSupporter => 'Msaidizi Mkuu 🔥';

  @override
  String get feature => 'Kipengele';

  @override
  String get freeTier => 'Kiwango cha Bure';

  @override
  String get premium => 'Ya kipekee';

  @override
  String get chatLocks => 'Kufuli za Gumzo';

  @override
  String get maxOneRoom => 'Upeo wa Chumba 1';

  @override
  String get unlimited => 'Bila kikomo';

  @override
  String get biometrics => 'Biometriska';

  @override
  String get disabled => '🚫 Walemavu';

  @override
  String supportWithSats(String amount) {
    return 'Usaidizi wa sati $amount (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ Ofa ya malipo ya BOLT12 • Gusa ili unakili';

  @override
  String get boltOfferCopied => 'Ofa ya malipo ya BOLT12 imenakiliwa';

  @override
  String get tapToCopyBoltOffer => 'Gusa ili unakili toleo la malipo la BOLT12';

  @override
  String get simpleInstructionsToUnlock => '📬 Maagizo Rahisi ya Kufungua:';

  @override
  String unlockInstructions(String username) {
    return '1. Lipa kwa kutumia Phoenix Wallet kwenye Android (7,500 kima cha chini zaidi ili ufungue — mengi zaidi yanathaminiwa kila wakati).\n2. Piga picha ya skrini ya skrini iliyofanikiwa ya uthibitishaji wa muamala.\n3. Tuma barua pepe hiyo picha ya skrini kwa jounaidnadirmed@gmail.com na uniambie jina lako la mtumiaji la kipekee la akaunti: \'$username\' ili nijue ni nani aliyelipa.\n4. Andika chochote katika kisanduku kilicho hapa chini ili kuhifadhi ombi lako kwenye kifaa hiki:';
  }

  @override
  String get supportRequestHint =>
      'Andika jina lako au maelezo ya muamala hapa...';

  @override
  String get maybeLater => 'Labda baadaye';

  @override
  String get submitProof => 'Wasilisha uthibitisho';

  @override
  String get couldNotOpenWallet =>
      'Imeshindwa kufungua pochi kiotomatiki. Nakili msimbo wa maandishi hapa chini.';

  @override
  String get proofSubmittedSnackbar =>
      'Uthibitisho umetumwa. Ukaguzi wa mwongozo huchukua saa 24–48 (bila kujumuisha wikendi). Unaweza kuendelea kutumia programu kama kawaida.';

  @override
  String get loadingChats => 'Inapakia soga...';

  @override
  String get noChatsYetTitle => 'Bado hakuna gumzo';

  @override
  String get noChatsYetHint =>
      'Gumzo huanza unapochanganua msimbo wa CRYPT QR wa mtu mwingine. Fungua ukurasa wako wa utambulisho ili kushiriki wako ili waweze kuuchanganua.';

  @override
  String get scanQrToStartChat => 'Changanua msimbo wa QR';

  @override
  String get noChatsMatchSearch =>
      'Hakuna soga zinazolingana na utafutaji wako';

  @override
  String get noChatsMatchSearchHint =>
      'Jaribu jina tofauti, au futa utafutaji ili kuona kila gumzo.';

  @override
  String get requestSentTitle => 'Ombi limetumwa';

  @override
  String requestSentBody(String username) {
    return 'Ombi lako lilienda kwa $username. Tafadhali subiri wakati wanakubali.';
  }

  @override
  String get requestSentKeepOpen =>
      'Gumzo hufunguliwa mara tu wanapokubali. Weka CRYPT wazi kwenye kifaa hiki ili usiikose.';

  @override
  String get requestSentGotIt => 'Nimeipata';

  @override
  String get scanCouldNotReadCode =>
      'Msimbo huo haukuweza kusomeka. Changanua msimbo wa CRYPT QR.';

  @override
  String get scanMissingTheirIdentity =>
      'Msimbo huo unakosa utambulisho wa mtu huyo. Changanua msimbo kutoka kwa ukurasa wao wa utambulisho.';

  @override
  String get scanOwnIdentityMissing =>
      'Ufunguo wako wa usimbaji fiche haupo. Ondoka na uingie tena, kisha uchanganue tena.';

  @override
  String get noLightningWalletFound =>
      'Hakuna pochi ya Lightning iliyopatikana. Sakinisha moja, au nakili anwani na ubandike kwenye mkoba.';

  @override
  String get settingsSectionAppearance => 'Muonekano';

  @override
  String get settingsSectionPrivacy => 'Faragha na usalama';

  @override
  String get settingsSectionPremium => 'Premium';

  @override
  String get settingsSectionHelp => 'Msaada na kisheria';

  @override
  String get settingsSectionAdministration => 'Utawala';

  @override
  String get settingsSectionAccount => 'Akaunti';

  @override
  String get settingsProtectTitle => 'Linda mipangilio na nenosiri kuu';

  @override
  String get settingsProtectSubtitle =>
      'Inahitaji nenosiri ili kufikia mipangilio';

  @override
  String get chatLockSetPinSubtitle =>
      'Gusa ili kuweka PIN yako mwenyewe ya gumzo hili';

  @override
  String get premiumTileTitle => 'Pata Premium ya Maisha yote';

  @override
  String get premiumActiveSubtitle => 'Premium imewashwa kwenye akaunti yako';

  @override
  String get premiumPendingSubtitle =>
      'Inasubiri msimamizi akague picha yako ya skrini';

  @override
  String get premiumHowItWorks => 'Jinsi premium inavyofanya kazi';

  @override
  String get reportProblemTitle => 'Ripoti tatizo';

  @override
  String get reportProblemSubtitle => 'Hitilafu, matumizi mabaya au barua taka';

  @override
  String get adminAccessTitle => 'Ufikiaji wa msimamizi';

  @override
  String get adminAccessSubtitle =>
      'Weka msimbo wako wa msimamizi ili kufungua paneli';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method - msimbo wako, gumzo hili pekee';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount mara moja na pochi yako ya Umeme, kisha tuma picha ya skrini';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Picha yako ya skrini imeingia. Msimamizi huikagua na malipo huiwasha kwenye akaunti yako ndani $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Lipa $amount na $method, au $wallet.\n2. Piga skrini uthibitisho wa malipo.\n3. Itume kutoka Wasilisha uthibitisho wa malipo.\n4. Premium huwashwa na kubaki imewashwa maishani.\n\nCRYPT imeundwa na msanidi programu pekee, na hii ndiyo toleo zima: malipo moja, hakuna usajili.';
  }

  @override
  String get reportIntro =>
      'Tuambie nini kilitokea. Ikiwa unaripoti mtu mwingine, ongeza jina lake la mtumiaji ili tuweze kutenda kulingana na akaunti sahihi.';

  @override
  String get reportSent => 'Ripoti imetumwa. Asante.';

  @override
  String get reportSendFailed => 'Haikuweza kutuma ripoti.';

  @override
  String get reportTypeLabel => 'Aina ya ripoti';

  @override
  String get reportCategoryBug => 'Mdudu';

  @override
  String get reportCategoryAbuse => 'Unyanyasaji';

  @override
  String get reportCategorySpam => 'Barua taka';

  @override
  String get reportCategoryOther => 'Nyingine';

  @override
  String get reportUsernameLabel => 'Jina lao la mtumiaji (si lazima)';

  @override
  String get reportUsernameHint => 'k.m. mtu_unayetaka_kuripotiwa';

  @override
  String get reportDetailsLabel => 'Nini kilitokea?';

  @override
  String get reportScreenshotsLabel => 'Picha za skrini';

  @override
  String get reportAddScreenshot => 'Ongeza picha ya skrini';

  @override
  String get reportSendButton => 'Tuma ripoti';

  @override
  String get reportPrivacyNote =>
      'Ripoti hukaguliwa na msimamizi. Picha za skrini huhifadhiwa kwa faragha na zinaonekana kwa wasimamizi pekee.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount mara moja, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Hakuna usajili na hakuna cha kusasisha. Lipa na $method, tuma picha ya skrini ya uthibitishaji, na malipo yanawashwa ndani $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT imeundwa na msanidi wa pekee. Premium ndiyo inayoifanya bila matangazo na kudumishwa kikamilifu.';

  @override
  String get premiumStepPay => 'Lipa kwa mkoba wako';

  @override
  String get premiumLightningAddressLabel => 'Anwani ya Lightning';

  @override
  String get premiumOpenWallet => 'Fungua pochi';

  @override
  String get premiumCopyAddress => 'Nakili anwani';

  @override
  String get premiumWorksWith =>
      'Inafanya kazi na Phoenix na pochi nyingine yoyote ya Umeme.';

  @override
  String get premiumStepScreenshot => 'Tuma picha yako ya skrini';

  @override
  String get premiumScreenshotHint =>
      'Piga picha ya skrini ya uthibitishaji wa malipo katika pochi yako ya Umeme na uiambatishe hapa chini.';

  @override
  String get premiumAttachScreenshot => 'Ambatisha picha ya skrini';

  @override
  String get premiumReplaceScreenshot => 'Badilisha picha ya skrini';

  @override
  String get premiumStepAmount => 'Thibitisha kiasi';

  @override
  String get premiumAmountLabel => 'Kiasi ulicholipa (USD)';

  @override
  String get premiumNoteLabel => 'Kumbuka (si lazima)';

  @override
  String get premiumSendProof => 'Tuma uthibitisho wangu';

  @override
  String get premiumAddressCopied => 'Anwani ya Lightning imenakiliwa.';

  @override
  String get premiumAttachConfirmation =>
      'Ambatisha picha ya skrini ya uthibitishaji wako wa malipo.';

  @override
  String get premiumSendProofFailed =>
      'Haikuweza kutuma uthibitisho wa malipo.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Kiwango cha chini $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Uamilisho huchukua $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Ushahidi umepokelewa. Premium imewashwa ndani $window.';
  }

  @override
  String get premiumTableFeature => 'Kipengele';

  @override
  String get premiumTableFree => 'Bure';

  @override
  String get premiumTablePremium => 'Premium';

  @override
  String get premiumTableEncrypted =>
      'Ujumbe uliosimbwa kwa njia fiche kati ya wenzao';

  @override
  String get premiumTableMessagesStay => 'Ujumbe hubaki kwenye vifaa vyako';

  @override
  String get premiumTableChatLocks => 'Soga zimefungwa kwa PIN yako mwenyewe';

  @override
  String get premiumTableFingerprint => 'Fungua kwa alama ya vidole au uso';

  @override
  String get premiumTablePrice => 'Bei';

  @override
  String get premiumTableAccess => 'Ufikiaji';

  @override
  String get premiumTableIncluded => 'Imejumuishwa';

  @override
  String get premiumTableOneChat => '1 gumzo';

  @override
  String get premiumTableUnlimited => 'Bila kikomo';

  @override
  String get premiumTableNotIncluded => 'Haijajumuishwa';

  @override
  String get premiumTableFreeValue => 'Bure';

  @override
  String get premiumTableWhileFree => 'Wakati programu ni bure';

  @override
  String get premiumTableLifetime => 'Maisha yote';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Malipo moja ya $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Malipo moja ya $amount na malipo ni yako kwa maisha yote. Hakuna usajili na hakuna cha kusasisha.';
  }

  @override
  String get settingsSaveFailed =>
      'Haikuweza kuhifadhi mpangilio huo. Jaribu tena.';

  @override
  String get settingsLockFailed => 'Haikuweza kufunga gumzo hili. Jaribu tena.';

  @override
  String get settingsUnlockFailed =>
      'Haikuweza kufungua gumzo hili. Jaribu tena.';

  @override
  String pinSetTitle(String chat) {
    return 'Weka PIN ya $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Thibitisha PIN ya $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'PIN hii inafunguka $chat pekee. Kila soga ina PIN yake, iliyochaguliwa na wewe. Hakuna msimbo mmoja wa programu.';
  }

  @override
  String get pinMismatch => 'PIN hazikulingana. Kufuli haijawashwa.';

  @override
  String get biometricNotSetUp =>
      'Hakuna alama ya kidole au kufungua kwa uso iliyowekwa kwenye kifaa hiki.';

  @override
  String get biometricVerifyFailed =>
      'Haikuweza kuthibitisha kuwa ni wewe kwenye kifaa hiki.';

  @override
  String get lightningAddressCopied =>
      'Anwani ya Lightning imenakiliwa. Bandika kwenye pochi ili ulipe.';

  @override
  String get accountSuspended => 'Akaunti imesimamishwa';

  @override
  String get premiumLifetimeAccess => 'Ufikiaji wa Premium wa Maisha yote';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Lipa $amount kutoka $method kwa anwani ya Umeme hapo juu.';
  }

  @override
  String get premiumActivationStep2 =>
      'Piga picha ya skrini ya uthibitishaji wa malipo na uitume kama thibitisho lako la malipo.';

  @override
  String get pinFourDigits => 'Weka tarakimu 4 haswa.';

  @override
  String get scanOwnCode =>
      'Hiyo ni kanuni yako mwenyewe. Changanua msimbo wa CRYPT wa mtu mwingine ili uanzishe gumzo naye.';

  @override
  String get couldNotGenerateQrImage => 'Haikuweza kuzalisha picha ya QR';

  @override
  String get conversationUpdateFailed =>
      'Usasishaji wa mazungumzo haukufaulu. Jaribu tena.';

  @override
  String get conversationCreationFailed =>
      'Imeshindwa kuunda mazungumzo. Jaribu tena.';

  @override
  String get accountSuspendedByAdmin =>
      'Akaunti hii imesimamishwa na msimamizi.';

  @override
  String get conversationRequestFailedTitle => 'Imeshindwa kuunganisha';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Akaunti yako haina jina la mtumiaji. Toka kisha uingie tena, kisha ujaribu tena.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Ufunguo wako wa usimbaji fiche haupo. Toka kisha uingie tena, kisha ujaribu tena.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Msimbo huo hauwiani na muunganisho huu. Skani msimbo tena kutoka ukurasa wa utambulisho wao.';

  @override
  String get conversationRequestFailedSignaling =>
      'Imeshindwa kufikia seva ili kukubali ombi hili. Angalia muunganisho wako na ujaribu tena.';

  @override
  String get premiumYourLightningWallet => 'mkoba wako wa Umeme';

  @override
  String get premiumActivationWindow => 'Saa 24-48 (bila kujumuisha wikendi)';

  @override
  String get premiumLockLimitMessage =>
      'Akaunti yako isiyolipishwa tayari imefunga gumzo moja. Premium hufunga kila gumzo ulilo nalo, na huruhusu kila gumzo lifunguke kwa alama ya kidole au uso badala ya PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Lipa $amount na pochi yako';
  }

  @override
  String get premiumTapToCopyAddress => 'Gusa ili kunakili anwani ya Umeme';

  @override
  String get fingerprintPremiumNote =>
      'Kufungua kwa alama za vidole ni kipengele kinacholipiwa. Vyovyote vile, msimbo ulioweka ni wa gumzo hili moja pekee.';

  @override
  String get thisChat => 'gumzo hili';

  @override
  String get directP2pEncrypted =>
      'P2P ya moja kwa moja · imesimbwa kwa njia fiche kutoka mwanzo hadi mwisho';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Direct P2P · ilisimama kwa hatua $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'P2P ya moja kwa moja · hatua ya $step ya $total';
  }

  @override
  String get handshakeStepIdentity => 'Utambulisho';

  @override
  String get handshakeStepPeer => 'Rika';

  @override
  String get handshakeStepOffer => 'Toa';

  @override
  String get handshakeStepAnswer => 'Jibu';

  @override
  String get handshakeStepIce => 'BARAFU';

  @override
  String get handshakeStepSecure => 'Salama';

  @override
  String get traceIdentityReady => 'utambulisho tayari';

  @override
  String get tracePeerReady => 'muunganisho wa rika tayari';

  @override
  String get traceChannelOpen => 'CHANNEL YA DATA FUNGUA';

  @override
  String traceOfferSent(String username) {
    return 'ofa imetumwa kwa $username';
  }

  @override
  String get traceHandshakeFailed =>
      'kushikana mikono kumeshindwa, kujenga upya';

  @override
  String get traceOfferReceived => 'toleo lililopokelewa';

  @override
  String get traceAnswerSent => 'jibu limetumwa';

  @override
  String get traceAnswerApplying => 'jibu limepokelewa na kutumiwa';

  @override
  String get traceAnswerApplied => 'jibu limetumika';

  @override
  String get traceCandidateReceived => 'mgombea kupokelewa';

  @override
  String get reportValidationTooShort =>
      'Tafadhali eleza tatizo kwa angalau vibambo 10.';

  @override
  String get reportValidationTooLong =>
      'Tafadhali weka maelezo chini ya vibambo 4000.';

  @override
  String get reportValidationInvalidUsername =>
      'Jina hilo la mtumiaji lina herufi ambazo haziruhusiwi.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Unaweza kuambatisha angalau picha 4 za skrini.';

  @override
  String get reportValidationEmpty => 'Hakuna cha kuripoti.';

  @override
  String get proofValidationEmpty => 'Hakuna cha kuwasilisha.';

  @override
  String get proofValidationAmountMissing => 'Weka kiasi ulicholipa.';

  @override
  String get proofValidationAmountBelowMin =>
      'Kiwango cha chini cha malipo ni \$5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Kiasi hicho ni kikubwa mno.';

  @override
  String get proofValidationAmountInvalid => 'Kiasi hicho si nambari halali.';

  @override
  String get proofValidationMethodMissing => 'Chagua jinsi ulivyolipa.';

  @override
  String get proofValidationReferenceMissing =>
      'Weka rejeleo la muamala kutoka kwa risiti yako.';

  @override
  String get proofValidationReferenceTooLong => 'Rejeleo hilo ni refu sana.';

  @override
  String get proofValidationNoteTooLong =>
      'Tafadhali weka dokezo chini ya herufi 500.';

  @override
  String get chatLockBiometricFailed =>
      'Gumzo hili limefungwa kwa alama ya kidole chako au kufungua kwa uso, na hundi hiyo haikupita. Zima kufuli katika Mipangilio ikiwa unahitaji kuingia bila hiyo.';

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

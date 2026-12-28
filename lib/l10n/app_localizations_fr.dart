// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Conditions générales';

  @override
  String get settingsTermsAndConditions => 'Conditions générales';

  @override
  String get termsIntro =>
      'CRYPT est une application préliminaire permettant de connecter directement des personnes pour des conversations. Vous êtes responsable d’utiliser l’application de manière appropriée et de conserver les informations d’identification de votre compte en sécurité.';

  @override
  String get termsConnectivity =>
      'CRYPT utilise des services en ligne pour aider les appareils à découvrir et à établir des connexions. La disponibilité et le comportement de connexion peuvent changer à mesure que l\'application se développe. Veuillez ne pas compter sur CRYPT comme seul moyen de communication.';

  @override
  String get termsAgreement =>
      'En continuant, vous confirmez que vous avez lu et accepté d\'utiliser CRYPT selon ces conditions.';

  @override
  String get agreeTerms => 'J\'accepte les termes et conditions';

  @override
  String get agreeAndContinue => 'Accepter et continuer';

  @override
  String get beforeYouStart => 'Avant de commencer';

  @override
  String get connected => 'Connecté';

  @override
  String get connectFirstThenChat => 'Connectez-vous d\'abord, puis discutez';

  @override
  String get betaIntro =>
      'CRYPT est une première version bêta, l\'expérience pourrait donc s\'améliorer dans les versions futures.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT fonctionne comme un talkie-walkie : les deux personnes doivent être en ligne et avoir CRYPT ouvert en même temps pour établir la connexion.';

  @override
  String get howToUseCrypt =>
      'Comment utiliser CRYPT :\n1. Scannez le code QR CRYPT de l\'autre personne.\n2. Les deux personnes doivent avoir CRYPT ouvert et être en ligne.\n3. Attendez que CRYPT établisse la connexion P2P.\n4. Attendez que la connexion soit établie.\n5. Vous pouvez alors commencer à discuter.';

  @override
  String get messageStorageExplanation =>
      'Vos messages sont conçus pour voyager directement entre les appareils connectés. CRYPT ne stocke pas vos messages de chat sur nos serveurs. Le serveur facilite actuellement la connexion et la signalisation, et l\'historique des discussions n\'est pas stocké sur le serveur. Si l\'autre personne est hors ligne, la connexion P2P actuelle ne peut pas être établie.';

  @override
  String get settingsAndSupportExplanation =>
      'Visitez Paramètres pour personnaliser votre expérience CRYPT. D\'autres options de personnalisation seront bientôt disponibles.\n\nVous souhaitez soutenir CRYPT ? Vous pouvez trouver l\'option de don dans Paramètres.';

  @override
  String get saving => 'Économie...';

  @override
  String get continueToCrypt => 'Continuer vers CRYPT';

  @override
  String get showSplashScreen => 'Afficher l\'écran de démarrage';

  @override
  String get retry => 'Réessayer';

  @override
  String get connectionFailed => 'La connexion a échoué';

  @override
  String get connectionFailedDetails =>
      'La connexion a échoué. Les deux appareils doivent être en ligne avec CRYPT ouvert pour se connecter.';

  @override
  String get gallery => 'Galerie';

  @override
  String get alignQrCode => 'ALIGNER LE CODE QR';

  @override
  String get scanFromGallery => 'NUMÉRISATION DEPUIS LA GALERIE';

  @override
  String get couldNotScanImage => 'Impossible de numériser l\'image.';

  @override
  String couldNotShareQrCode(String error) {
    return 'Impossible de partager le code QR : $error';
  }

  @override
  String newContact(String username) {
    return 'Nouveau contact : $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Votre clé de cryptage publique est manquante.';

  @override
  String get contactEncryptionKeyMissing =>
      'La clé de cryptage des contacts est manquante.';

  @override
  String get localEncryptionKeyMissing =>
      'La clé de chiffrement locale est manquante.';

  @override
  String get noQrCodeFound => 'Aucun code QR trouvé dans cette image.';

  @override
  String get shareQrCode => 'Partager le code QR';

  @override
  String get welcome => 'Bienvenue';

  @override
  String get login => 'Connexion';

  @override
  String get signup => 'Inscription';

  @override
  String get settings => 'Paramètres';

  @override
  String get chats => 'Discussions';

  @override
  String get typeMessage => 'Écrivez un message...';

  @override
  String get send => 'Envoyer';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Connexion...';

  @override
  String get connectingP2p => 'Connexion au P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P non prêt.';

  @override
  String get searchLanguage => 'Rechercher une langue...';

  @override
  String get language => 'Langue';

  @override
  String get forceEscapeSignOutTitle => 'FORCER LA DÉCONNEXION ?';

  @override
  String get forceEscapeSignOutContent =>
      'ATTENTION : Toutes les données de cet appareil seront effacées.';

  @override
  String get cancel => 'Annuler';

  @override
  String get wipeDevice => 'EFFACER L\'APPAREIL';

  @override
  String get accountDestructionAlertTitle => 'SUPPRESSION DU COMPTE';

  @override
  String get accountDestructionWarning =>
      'ATTENTION : Les données de l\'appareil et les messages à distance seront effacés.';

  @override
  String get accountDestructionCriticalNotice =>
      'CRITIQUE : De mauvais codes verrouilleront le système. Utilisez votre mot de passe de compte ou la sortie d\'urgence.';

  @override
  String verificationSecurityKey(String code) {
    return 'Clé de sécurité : $code';
  }

  @override
  String get copyDigitsHint => 'Copiez les 5 chiffres';

  @override
  String get codeMismatchNotice =>
      'Code incorrect. Entrez votre mot de passe principal ou attendez 10 minutes.';

  @override
  String get accountPasswordLabel => 'Mot de passe du compte';

  @override
  String get deleteEverythingPermanently => 'TOUT SUPPRIMER';

  @override
  String get escapeAndPurgeDeviceData =>
      'Sortie d\'urgence et effacement des données';

  @override
  String get addContact => 'Ajouter un contact';

  @override
  String get addContactConfirmation => 'Ajouter ce contact ?';

  @override
  String get noMessagesYet => 'Aucun message';

  @override
  String get addNewContact => 'Nouveau contact';

  @override
  String get usernameLabel => 'Nom d\'utilisateur';

  @override
  String get nicknameOptionalLabel => 'Pseudonyme (facultatif)';

  @override
  String get add => 'Ajouter';

  @override
  String get usernameCannotBeEmpty => 'Le nom d\'utilisateur est requis';

  @override
  String contactAlreadyExists(String name) {
    return 'Le contact \'$name\' existe déjà.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'L\'utilisateur \'$name\' est introuvable. Secret partagé indisponible.';
  }

  @override
  String successfullyAddedContact(String name) {
    return '$name a été ajouté !';
  }

  @override
  String get contacts => 'Contacts';

  @override
  String get noContactsYet => 'Aucun contact';

  @override
  String get securityLockoutActive => 'Verrouillage de sécurité';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Trop de tentatives. Verrouillé pendant $minutes min.';
  }

  @override
  String get acknowledge => 'Compris';

  @override
  String get accessBlocked => 'Accès bloqué';

  @override
  String accessSuspended(int minutes) {
    return '5 tentatives incorrectes. Accès suspendu pendant $minutes min.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Déverrouiller : $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Tentatives restantes : $count';
  }

  @override
  String get secureKeyPasscode => 'Code de sécurité';

  @override
  String get warningHardwareLockout =>
      'ATTENTION : La prochaine erreur verrouillera le système.';

  @override
  String get abort => 'Annuler';

  @override
  String get authenticate => 'S\'authentifier';

  @override
  String get searchPipelinesHint => 'Rechercher des connexions sécurisées...';

  @override
  String get zeroPipelinesDiscovered => 'Aucune connexion trouvée.';

  @override
  String get processingDecryption => 'Déchiffrement...';

  @override
  String get decrypting => 'Déchiffrement...';

  @override
  String get decryptionError => '[Erreur de déchiffrement]';

  @override
  String get cryptContainerSecure => 'CONTENEUR CRYPT SÉCURISÉ';

  @override
  String get connectAnAccount => 'Connecter un compte';

  @override
  String get username => 'Nom d\'utilisateur';

  @override
  String get password => 'Mot de passe';

  @override
  String get enterMasterSecurityPassword =>
      'Entrez votre mot de passe principal';

  @override
  String get pleaseFillAllFields => 'Veuillez remplir tous les champs';

  @override
  String get wrongUsernameOrPassword =>
      'Nom d\'utilisateur ou mot de passe incorrect';

  @override
  String loginError(String error) {
    return 'Erreur de connexion : $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Pas de compte ? Inscrivez-vous';

  @override
  String get myIdentity => 'Mon identité';

  @override
  String get scanToAddMe => 'Scannez pour m\'ajouter';

  @override
  String get shareProfileLink => 'Partager mon profil';

  @override
  String addMeOnCrypt(String link) {
    return 'Ajoutez-moi sur CRYPT !\n\n$link';
  }

  @override
  String get scanQr => 'Scanner un QR';

  @override
  String get invalidCryptQrFormat => 'Code QR CRYPT invalide.';

  @override
  String get userScanned => 'Utilisateur détecté !';

  @override
  String addingUser(String username) {
    return 'Ajout de $username...';
  }

  @override
  String get defaultUser => 'Utilisateur';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get keepPasswordSecureHint =>
      'Conservez-le en lieu sûr. Le mot de passe ne peut pas être modifié.';

  @override
  String get pleaseFillInAllFields => 'Veuillez remplir tous les champs';

  @override
  String get usernameExceedsLimit => 'Maximum 20 caractères';

  @override
  String get invalidUsernameCharacters =>
      'Utilisez uniquement des lettres, des chiffres, _ ou -.';

  @override
  String get weakPasswordNotice =>
      '8 caractères ou plus, 1 chiffre et 1 majuscule.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Impossible de générer un nom d\'utilisateur unique.';

  @override
  String get accountCreated => 'Compte créé';

  @override
  String yourUsernameIs(String username) {
    return 'Votre nom d\'utilisateur :\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Le nom d\'utilisateur \'$chosen\' est déjà pris.\n\nVotre nom d\'utilisateur :\n\n$assigned\n\nConservez-le pour vous connecter.';
  }

  @override
  String get continueText => 'Continuer';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Échec de la création de l\'identité : $error';
  }

  @override
  String get welcomeToCrypt => 'Bienvenue sur CRYPT';

  @override
  String get signupDescription =>
      'Créez un nom d\'utilisateur et un mot de passe pour générer vos clés P2P.';

  @override
  String get chooseAUsername => 'Choisissez un nom d\'utilisateur';

  @override
  String get usernameHelperText =>
      'N\'utilisez pas votre vrai nom. Un suffixe sera ajouté si le nom est déjà pris.';

  @override
  String get masterAuthenticationRequired => 'Authentification principale';

  @override
  String get verify => 'Vérifier';

  @override
  String get darkThemeMode => 'Mode sombre';

  @override
  String get secureConversations => 'Conversations sécurisées';

  @override
  String get noActiveConversations =>
      'Aucune conversation active. Commencez-en une pour activer les verrous.';

  @override
  String get logout => 'Déconnexion';

  @override
  String get wipeDeviceAndEscape => 'EFFACER L\'APPAREIL';

  @override
  String get falsePassword => 'Mot de passe incorrect';

  @override
  String accessSuspendedTimer(String time) {
    return 'Accès suspendu. Réessayez dans $time.';
  }

  @override
  String get selectSecureLockMethod => 'Choisir la méthode de verrouillage';

  @override
  String get selectSecureLockDescription =>
      'Verrouiller avec l\'empreinte digitale ou un PIN à 4 chiffres ?';

  @override
  String get fourDigitPin => 'PIN à 4 chiffres';

  @override
  String get fingerprintUnlock => 'Empreinte digitale 🔓';

  @override
  String get supportSoloDeveloper => 'Soutenir le développeur';

  @override
  String get supportIntro =>
      'Bonjour ! Je suis un développeur indépendant qui travaille dur sur CRYPT. Je n’ai ni budget ni financement d’entreprise. Je compte sur votre honnêteté et votre empathie pour améliorer l’application et garantir l’absence totale de publicités.';

  @override
  String get chooseSupportAmount => 'Choisissez votre montant de soutien :';

  @override
  String get poorGang => 'Je fais partie des pauvres 🥀✌️';

  @override
  String get launchOfferMinimum => 'Minimum de l’offre de lancement 🚀';

  @override
  String get buyMeCoffee => 'Offrez-moi un café ☕';

  @override
  String get superSupporter => 'Super soutien 🔥';

  @override
  String get feature => 'Fonctionnalité';

  @override
  String get freeTier => 'Niveau gratuit';

  @override
  String get premium => 'Formule premium';

  @override
  String get chatLocks => 'Verrous de discussion';

  @override
  String get maxOneRoom => '1 salon maximum';

  @override
  String get unlimited => 'Illimité';

  @override
  String get biometrics => 'Biométrie';

  @override
  String get disabled => 'Désactivé 🚫';

  @override
  String supportWithSats(String amount) {
    return 'Soutenir avec $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => 'Offre de paiement BOLT12 ⚡ • Appuyez pour copier';

  @override
  String get boltOfferCopied => 'Offre de paiement BOLT12 copiée';

  @override
  String get tapToCopyBoltOffer =>
      'Appuyez pour copier l’offre de paiement BOLT12';

  @override
  String get simpleInstructionsToUnlock =>
      'Instructions simples pour déverrouiller 📬 :';

  @override
  String unlockInstructions(String username) {
    return '1. Payez avec Phoenix Wallet sur Android (7 500 minimum pour déverrouiller).\n2. Faites une capture de la confirmation de transaction.\n3. Envoyez-la à jounaidnadirmed@gmail.com avec votre nom d’utilisateur \'$username\'.\n4. Saisissez quelque chose ci-dessous pour enregistrer votre demande sur cet appareil :';
  }

  @override
  String get supportRequestHint =>
      'Saisissez votre nom ou les informations de transaction ici...';

  @override
  String get maybeLater => 'Plus tard';

  @override
  String get submitProof => 'Envoyer la preuve';

  @override
  String get couldNotOpenWallet =>
      'Impossible d\'ouvrir le portefeuille. Copiez le code ci-dessous.';

  @override
  String get proofSubmittedSnackbar =>
      'Preuve envoyée. Vérification manuelle sous 24 à 48 h (hors week-ends). Vous pouvez continuer à utiliser l\'application normalement.';

  @override
  String get loadingChats => 'Chargement des discussions...';

  @override
  String get noChatsYetTitle => 'Pas encore de chat';

  @override
  String get noChatsYetHint =>
      'Une discussion démarre lorsque vous scannez le code QR CRYPT de l’autre personne. Ouvrez votre page d\'identité pour partager la vôtre afin qu\'ils puissent la scanner.';

  @override
  String get scanQrToStartChat => 'Scannez un code QR';

  @override
  String get noChatsMatchSearch => 'Aucun chat ne correspond à votre recherche';

  @override
  String get noChatsMatchSearchHint =>
      'Essayez un autre nom ou effacez la recherche pour voir chaque discussion.';

  @override
  String get requestSentTitle => 'Demande envoyée';

  @override
  String requestSentBody(String username) {
    return 'Votre demande a été adressée à $username. Veuillez patienter pendant qu\'ils l\'acceptent.';
  }

  @override
  String get requestSentKeepOpen =>
      'Le chat s\'ouvre dès qu\'ils acceptent. Gardez CRYPT ouvert sur cet appareil pour ne pas le manquer.';

  @override
  String get requestSentGotIt => 'Je l\'ai compris';

  @override
  String get scanCouldNotReadCode =>
      'Ce code n\'a pas pu être lu. Scannez un code QR CRYPT.';

  @override
  String get scanMissingTheirIdentity =>
      'Ce code ne contient pas l\'identité de la personne. Scannez le code depuis leur page d\'identité.';

  @override
  String get scanOwnIdentityMissing =>
      'Votre propre clé de cryptage est manquante. Déconnectez-vous et reconnectez-vous, puis numérisez à nouveau.';

  @override
  String get noLightningWalletFound =>
      'Aucun portefeuille Lightning trouvé. Installez-en un ou copiez l\'adresse et collez-la dans un portefeuille.';

  @override
  String get settingsSectionAppearance => 'Apparence';

  @override
  String get settingsSectionPrivacy => 'Confidentialité et sécurité';

  @override
  String get settingsSectionPremium => 'Prime';

  @override
  String get settingsSectionHelp => 'Aide et juridique';

  @override
  String get settingsSectionAdministration => 'Administration';

  @override
  String get settingsSectionAccount => 'Compte';

  @override
  String get settingsProtectTitle =>
      'Protéger les paramètres avec un mot de passe principal';

  @override
  String get settingsProtectSubtitle =>
      'Exiger un mot de passe pour accéder aux paramètres';

  @override
  String get chatLockSetPinSubtitle =>
      'Appuyez pour définir votre propre code PIN pour ce chat';

  @override
  String get premiumTileTitle => 'Obtenez Premium à vie';

  @override
  String get premiumActiveSubtitle => 'Premium est activé pour votre compte';

  @override
  String get premiumPendingSubtitle =>
      'En attente qu\'un administrateur examine votre capture d\'écran';

  @override
  String get premiumHowItWorks => 'Comment fonctionne la Premium';

  @override
  String get reportProblemTitle => 'Signaler un problème';

  @override
  String get reportProblemSubtitle => 'Bugs, abus ou spam';

  @override
  String get adminAccessTitle => 'Accès administrateur';

  @override
  String get adminAccessSubtitle =>
      'Entrez votre code administrateur pour ouvrir le panneau';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method — propre code, ce chat uniquement';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount une fois avec votre portefeuille Lightning, puis envoyez une capture d\'écran';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Votre capture d\'écran est terminée. Un administrateur la vérifie et la Premium est activée pour votre compte dans $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Payer $amount avec $method, ou $wallet.\n2. Capturez l\'écran de la confirmation de paiement.\n3. Envoyez-le depuis Soumettre une preuve de paiement.\n4. Premium s\'allume et reste activé à vie.\n\nCRYPT est construit par un développeur solo, et c\'est toute l\'offre : un paiement, pas d\'abonnement.';
  }

  @override
  String get reportIntro =>
      'Racontez-nous ce qui s\'est passé. Si vous signalez une autre personne, ajoutez son nom d\'utilisateur afin que nous puissions agir sur le bon compte.';

  @override
  String get reportSent => 'Rapport envoyé. Merci.';

  @override
  String get reportSendFailed => 'Impossible d\'envoyer le rapport.';

  @override
  String get reportTypeLabel => 'Type de rapport';

  @override
  String get reportCategoryBug => 'Bogue';

  @override
  String get reportCategoryAbuse => 'Abus';

  @override
  String get reportCategorySpam => 'Pourriel';

  @override
  String get reportCategoryOther => 'Autre';

  @override
  String get reportUsernameLabel => 'Leur nom d\'utilisateur (facultatif)';

  @override
  String get reportUsernameHint => 'par ex. quelqu\'un_vous_voulez_reporté';

  @override
  String get reportDetailsLabel => 'Que s\'est-il passé ?';

  @override
  String get reportScreenshotsLabel => 'Captures d\'écran';

  @override
  String get reportAddScreenshot => 'Ajouter une capture d\'écran';

  @override
  String get reportSendButton => 'Envoyer le rapport';

  @override
  String get reportPrivacyNote =>
      'Les rapports sont examinés par un administrateur. Les captures d\'écran sont stockées en privé et ne sont visibles que par les modérateurs.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount une fois, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Aucun abonnement et rien à renouveler. Payer avec $method, envoyez une capture d\'écran de la confirmation et la Premium est activée dans $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT est construit par un développeur solo. Premium est ce qui le maintient sans publicité et activement maintenu.';

  @override
  String get premiumStepPay => 'Payez avec votre portefeuille';

  @override
  String get premiumLightningAddressLabel => 'Adresse éclair';

  @override
  String get premiumOpenWallet => 'Ouvrir le portefeuille';

  @override
  String get premiumCopyAddress => 'Copier l\'adresse';

  @override
  String get premiumWorksWith =>
      'Fonctionne avec Phoenix et tout autre portefeuille Lightning.';

  @override
  String get premiumStepScreenshot => 'Envoyez votre capture d\'écran';

  @override
  String get premiumScreenshotHint =>
      'Prenez une capture d\'écran de la confirmation de paiement dans votre portefeuille Lightning et joignez-la ci-dessous.';

  @override
  String get premiumAttachScreenshot => 'Joindre une capture d\'écran';

  @override
  String get premiumReplaceScreenshot => 'Remplacer la capture d\'écran';

  @override
  String get premiumStepAmount => 'Confirmez le montant';

  @override
  String get premiumAmountLabel => 'Montant que vous avez payé (USD)';

  @override
  String get premiumNoteLabel => 'Remarque (facultatif)';

  @override
  String get premiumSendProof => 'Envoyer ma preuve';

  @override
  String get premiumAddressCopied => 'Adresse Lightning copiée.';

  @override
  String get premiumAttachConfirmation =>
      'Joignez une capture d\'écran de votre confirmation de paiement.';

  @override
  String get premiumSendProofFailed =>
      'Impossible d\'envoyer la preuve de paiement.';

  @override
  String premiumAmountHelper(String amount) {
    return '$amount minimum.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'L\'activation prend $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Preuve reçue. Premium est activé dans $window.';
  }

  @override
  String get premiumTableFeature => 'Caractéristique';

  @override
  String get premiumTableFree => 'Gratuit';

  @override
  String get premiumTablePremium => 'Prime';

  @override
  String get premiumTableEncrypted => 'Messagerie peer-to-peer cryptée';

  @override
  String get premiumTableMessagesStay =>
      'Les messages restent sur vos appareils';

  @override
  String get premiumTableChatLocks =>
      'Chats verrouillés avec votre propre code PIN';

  @override
  String get premiumTableFingerprint =>
      'Déverrouiller avec l\'empreinte digitale ou le visage';

  @override
  String get premiumTablePrice => 'Prix';

  @override
  String get premiumTableAccess => 'Accès';

  @override
  String get premiumTableIncluded => 'Inclus';

  @override
  String get premiumTableOneChat => '1 discussion';

  @override
  String get premiumTableUnlimited => 'Illimité';

  @override
  String get premiumTableNotIncluded => 'Non inclus';

  @override
  String get premiumTableFreeValue => 'Gratuit';

  @override
  String get premiumTableWhileFree => 'Bien que l\'application soit gratuite';

  @override
  String get premiumTableLifetime => 'À vie';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Un paiement de $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Un paiement de $amount et Premium est à vous à vie. Pas d\'abonnement, rien à renouveler.';
  }

  @override
  String get settingsSaveFailed =>
      'Impossible d\'enregistrer ce paramètre. Essayer à nouveau.';

  @override
  String get settingsLockFailed =>
      'Impossible de verrouiller ce chat. Essayer à nouveau.';

  @override
  String get settingsUnlockFailed =>
      'Impossible de débloquer ce chat. Essayer à nouveau.';

  @override
  String pinSetTitle(String chat) {
    return 'Définir un code PIN pour $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Confirmez le code PIN pour $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Ce code PIN s\'ouvre $chat seulement. Chaque chat possède son propre code PIN, choisi par vous. Il n\'y a pas de code unique pour l\'application.';
  }

  @override
  String get pinMismatch =>
      'Les codes PIN ne correspondent pas. Verrouillage non activé.';

  @override
  String get biometricNotSetUp =>
      'Aucune empreinte digitale ou déverrouillage du visage n\'est configuré sur cet appareil.';

  @override
  String get biometricVerifyFailed =>
      'Impossible de vérifier qu\'il s\'agit bien de vous sur cet appareil.';

  @override
  String get lightningAddressCopied =>
      'Adresse Lightning copiée. Collez-le dans un portefeuille pour payer.';

  @override
  String get accountSuspended => 'Compte suspendu';

  @override
  String get premiumLifetimeAccess => 'Accès Premium à vie';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Payer $amount depuis $method à l\'adresse Lightning ci-dessus.';
  }

  @override
  String get premiumActivationStep2 =>
      'Prenez une capture d\'écran de la confirmation de paiement et envoyez-la comme preuve de paiement.';

  @override
  String get pinFourDigits => 'Entrez exactement 4 chiffres.';

  @override
  String get scanOwnCode =>
      'C\'est votre propre code. Scannez le code CRYPT de quelqu\'un d\'autre pour démarrer une conversation avec lui.';

  @override
  String get couldNotGenerateQrImage => 'Impossible de générer l\'image QR';

  @override
  String get conversationUpdateFailed =>
      'La mise à jour de la conversation a échoué. Essayer à nouveau.';

  @override
  String get conversationCreationFailed =>
      'La création de la conversation a échoué. Essayer à nouveau.';

  @override
  String get accountSuspendedByAdmin =>
      'Ce compte a été suspendu par un administrateur.';

  @override
  String get conversationRequestFailedTitle => 'Connexion impossible';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Votre compte n\'a pas de nom d\'utilisateur. Déconnectez-vous puis reconnectez-vous, et réessayez.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Votre propre clé de chiffrement est manquante. Déconnectez-vous puis reconnectez-vous, et réessayez.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Ce code ne correspond pas à cette connexion. Scannez à nouveau le code depuis leur page d\'identité.';

  @override
  String get conversationRequestFailedSignaling =>
      'Impossible de joindre le serveur pour accepter cette demande. Vérifiez votre connexion et réessayez.';

  @override
  String get premiumYourLightningWallet => 'votre portefeuille Lightning';

  @override
  String get premiumActivationWindow => '24-48 heures (hors week-end)';

  @override
  String get premiumLockLimitMessage =>
      'Votre compte gratuit verrouille déjà une discussion. Premium verrouille toutes les discussions que vous avez et permet à chacune de s\'ouvrir avec votre empreinte digitale ou votre visage au lieu d\'un code PIN.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Payez $amount avec votre portefeuille';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Appuyez pour copier l\'adresse Lightning';

  @override
  String get fingerprintPremiumNote =>
      'Le déverrouillage par empreinte digitale est une fonctionnalité premium. Quoi qu’il en soit, le code que vous définissez appartient uniquement à ce chat.';

  @override
  String get thisChat => 'cette discussion';

  @override
  String get directP2pEncrypted => 'P2P direct · crypté de bout en bout';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'P2P direct · arrêté à l\'étape $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'P2P direct · étape $step de $total';
  }

  @override
  String get handshakeStepIdentity => 'Identité';

  @override
  String get handshakeStepPeer => 'Pair';

  @override
  String get handshakeStepOffer => 'Offre';

  @override
  String get handshakeStepAnswer => 'Réponse';

  @override
  String get handshakeStepIce => 'GLACE';

  @override
  String get handshakeStepSecure => 'Sécurisé';

  @override
  String get traceIdentityReady => 'identité prête';

  @override
  String get tracePeerReady => 'connexion homologue prête';

  @override
  String get traceChannelOpen => 'CANAL DE DONNÉES OUVERT';

  @override
  String traceOfferSent(String username) {
    return 'offre envoyée à $username';
  }

  @override
  String get traceHandshakeFailed =>
      'échec de la poignée de main, reconstruction';

  @override
  String get traceOfferReceived => 'offre reçue';

  @override
  String get traceAnswerSent => 'réponse envoyée';

  @override
  String get traceAnswerApplying => 'réponse reçue et en cours d\'application';

  @override
  String get traceAnswerApplied => 'réponse appliquée';

  @override
  String get traceCandidateReceived => 'candidat reçu';

  @override
  String get reportValidationTooShort =>
      'Veuillez décrire le problème en au moins 10 caractères.';

  @override
  String get reportValidationTooLong =>
      'Veuillez conserver la description sous 4 000 caractères.';

  @override
  String get reportValidationInvalidUsername =>
      'Ce nom d\'utilisateur contient des caractères non autorisés.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Vous pouvez joindre au maximum 4 captures d’écran.';

  @override
  String get reportValidationEmpty => 'Rien à signaler.';

  @override
  String get proofValidationEmpty => 'Rien à soumettre.';

  @override
  String get proofValidationAmountMissing =>
      'Entrez le montant que vous avez payé.';

  @override
  String get proofValidationAmountBelowMin =>
      'Le paiement minimum est de 5 \$ USD.';

  @override
  String get proofValidationAmountTooLarge => 'Ce montant est trop important.';

  @override
  String get proofValidationAmountInvalid =>
      'Ce montant n\'est pas un nombre valide.';

  @override
  String get proofValidationMethodMissing =>
      'Choisissez comment vous avez payé.';

  @override
  String get proofValidationReferenceMissing =>
      'Saisissez la référence de la transaction figurant sur votre reçu.';

  @override
  String get proofValidationReferenceTooLong =>
      'Cette référence est trop longue.';

  @override
  String get proofValidationNoteTooLong =>
      'Veuillez conserver la note sous 500 caractères.';

  @override
  String get chatLockBiometricFailed =>
      'Cette discussion est verrouillée avec votre empreinte digitale ou votre déverrouillage facial, et cette vérification n\'a pas réussi. Désactivez le verrouillage dans Paramètres si vous devez entrer sans celui-ci.';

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

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => 'Allgemeine Geschäftsbedingungen';

  @override
  String get settingsTermsAndConditions => 'Allgemeine Geschäftsbedingungen';

  @override
  String get termsIntro =>
      'CRYPT ist eine Anwendung im Frühstadium, mit der Menschen direkt für Gespräche miteinander verbunden werden können. Sie sind für die ordnungsgemäße Nutzung der Anwendung und die Sicherheit Ihrer Kontodaten verantwortlich.';

  @override
  String get termsConnectivity =>
      'CRYPT nutzt Online-Dienste, um Geräten beim Erkennen und Herstellen von Verbindungen zu helfen. Verfügbarkeit und Verbindungsverhalten können sich mit der Entwicklung der Anwendung ändern. Bitte verlassen Sie sich nicht auf CRYPT als Ihr einziges Kommunikationsmittel.';

  @override
  String get termsAgreement =>
      'Indem Sie fortfahren, bestätigen Sie, dass Sie diese Bedingungen gelesen haben und damit einverstanden sind, CRYPT gemäß diesen Bedingungen zu nutzen.';

  @override
  String get agreeTerms => 'Ich stimme den Allgemeinen Geschäftsbedingungen zu';

  @override
  String get agreeAndContinue => 'Zustimmen und fortfahren';

  @override
  String get beforeYouStart => 'Bevor Sie beginnen';

  @override
  String get connected => 'Verbunden';

  @override
  String get connectFirstThenChat => 'Erst verbinden, dann chatten';

  @override
  String get betaIntro =>
      'CRYPT ist eine frühe Beta-Version, daher kann sich das Erlebnis in zukünftigen Versionen verbessern.';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT funktioniert wie ein Walkie-Talkie: Um die Verbindung herzustellen, müssen beide Personen online sein und CRYPT gleichzeitig geöffnet haben.';

  @override
  String get howToUseCrypt =>
      'So verwenden Sie CRYPT:\n1. Scannen Sie den CRYPT-QR-Code der anderen Person.\n2. Beide Personen müssen CRYPT geöffnet und online haben.\n3. Warten Sie, während CRYPT die P2P-Verbindung aufbaut.\n4. Warten Sie, bis der Status „Verbinden...“ verschwindet und die Verbindung hergestellt wird.\n5. Sobald die Verbindung hergestellt ist, können Sie mit dem Chatten beginnen.';

  @override
  String get messageStorageExplanation =>
      'Ihre Nachrichten sind so konzipiert, dass sie direkt zwischen verbundenen Geräten übertragen werden können. CRYPT speichert Ihre Chatnachrichten nicht auf unseren Servern. Der Server hilft derzeit bei der Verbindung und Signalisierung und der Chatverlauf wird nicht auf dem Server gespeichert. Wenn die andere Person offline ist, kann die aktuelle P2P-Verbindung nicht hergestellt werden.';

  @override
  String get settingsAndSupportExplanation =>
      'Besuchen Sie die Einstellungen, um Ihr CRYPT-Erlebnis anzupassen. Weitere Anpassungsoptionen folgen in Kürze.\n\nMöchten Sie CRYPT unterstützen? Die Spendenoption finden Sie in den Einstellungen.';

  @override
  String get saving => 'Sparen...';

  @override
  String get continueToCrypt => 'Weiter zu CRYPT';

  @override
  String get showSplashScreen => 'Begrüßungsbildschirm anzeigen';

  @override
  String get retry => 'Wiederholen';

  @override
  String get connectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get connectionFailedDetails =>
      'Verbindung fehlgeschlagen. Um eine Verbindung herzustellen, müssen beide Geräte online sein und CRYPT geöffnet sein.';

  @override
  String get gallery => 'Galerie';

  @override
  String get alignQrCode => 'QR-CODE AUSRICHTEN';

  @override
  String get scanFromGallery => 'AUS DER GALERIE SCANNEN';

  @override
  String get couldNotScanImage => 'Das Bild konnte nicht gescannt werden.';

  @override
  String couldNotShareQrCode(String error) {
    return 'QR-Code konnte nicht geteilt werden: $error';
  }

  @override
  String newContact(String username) {
    return 'Neuer Kontakt: $username';
  }

  @override
  String get publicEncryptionKeyMissing =>
      'Ihr öffentlicher Verschlüsselungsschlüssel fehlt.';

  @override
  String get contactEncryptionKeyMissing =>
      'Der Kontaktverschlüsselungsschlüssel fehlt.';

  @override
  String get localEncryptionKeyMissing =>
      'Der lokale Verschlüsselungsschlüssel fehlt.';

  @override
  String get noQrCodeFound => 'In diesem Bild wurde kein QR-Code gefunden.';

  @override
  String get shareQrCode => 'Teilen Sie den QR-Code';

  @override
  String get welcome => 'Willkommen';

  @override
  String get login => 'Anmelden';

  @override
  String get signup => 'Registrieren';

  @override
  String get settings => 'Einstellungen';

  @override
  String get chats => 'Chats';

  @override
  String get typeMessage => 'Nachricht...';

  @override
  String get send => 'Senden';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => 'Verbindung wird hergestellt...';

  @override
  String get connectingP2p => 'P2P-Verbindung wird hergestellt...';

  @override
  String get p2pConnectionNotReady => 'P2P nicht bereit.';

  @override
  String get searchLanguage => 'Sprache suchen...';

  @override
  String get language => 'Sprache';

  @override
  String get forceEscapeSignOutTitle => 'NOTFALL-ABMELDUNG?';

  @override
  String get forceEscapeSignOutContent =>
      'WARNUNG: Alle Gerätedaten werden gelöscht.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get wipeDevice => 'GERÄT LÖSCHEN';

  @override
  String get accountDestructionAlertTitle => 'KONTO LÖSCHEN';

  @override
  String get accountDestructionWarning =>
      'WARNUNG: Gerätedaten und Nachrichten werden gelöscht.';

  @override
  String get accountDestructionCriticalNotice =>
      'KRITISCH: Falsche Codes sperren das System. Verwenden Sie Ihr Kontopasswort oder die Notfallfunktion.';

  @override
  String verificationSecurityKey(String code) {
    return 'Sicherheitsschlüssel: $code';
  }

  @override
  String get copyDigitsHint => 'Kopieren Sie die 5 Ziffern oben';

  @override
  String get codeMismatchNotice =>
      'Code stimmt nicht überein. Geben Sie Ihr Master-Passwort ein oder warten Sie 10 Minuten.';

  @override
  String get accountPasswordLabel => 'Kontopasswort';

  @override
  String get deleteEverythingPermanently => 'ALLES LÖSCHEN';

  @override
  String get escapeAndPurgeDeviceData => 'Notfallfunktion & Daten löschen';

  @override
  String get addContact => 'Kontakt hinzufügen';

  @override
  String get addContactConfirmation => 'Diesen Kontakt hinzufügen?';

  @override
  String get noMessagesYet => 'Noch keine Nachrichten';

  @override
  String get addNewContact => 'Neuer Kontakt';

  @override
  String get usernameLabel => 'Benutzername';

  @override
  String get nicknameOptionalLabel => 'Spitzname (optional)';

  @override
  String get add => 'Hinzufügen';

  @override
  String get usernameCannotBeEmpty => 'Benutzername erforderlich';

  @override
  String contactAlreadyExists(String name) {
    return 'Kontakt \'$name\' ist bereits vorhanden.';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return 'Benutzer \'$name\' nicht gefunden. Gemeinsames Geheimnis nicht verfügbar.';
  }

  @override
  String successfullyAddedContact(String name) {
    return '$name hinzugefügt!';
  }

  @override
  String get contacts => 'Kontakte';

  @override
  String get noContactsYet => 'Noch keine Kontakte';

  @override
  String get securityLockoutActive => 'Sicherheitssperre';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return 'Zu viele Versuche. Für $minutes Min. gesperrt.';
  }

  @override
  String get acknowledge => 'Bestätigen';

  @override
  String get accessBlocked => 'Zugriff gesperrt';

  @override
  String accessSuspended(int minutes) {
    return '5 fehlgeschlagene Versuche. Für $minutes Min. gesperrt.';
  }

  @override
  String get ok => 'OK';

  @override
  String unlockSecureNode(String username) {
    return 'Entsperren: $username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return 'Verbleibende Versuche: $count';
  }

  @override
  String get secureKeyPasscode => 'Sicherheitscode';

  @override
  String get warningHardwareLockout =>
      'WARNUNG: Der nächste Fehler sperrt das Sicherheitssystem.';

  @override
  String get abort => 'Abbrechen';

  @override
  String get authenticate => 'Authentifizieren';

  @override
  String get searchPipelinesHint => 'Sichere Verbindungen suchen...';

  @override
  String get zeroPipelinesDiscovered => 'Keine Verbindungen gefunden.';

  @override
  String get processingDecryption => 'Entschlüsselung...';

  @override
  String get decrypting => 'Entschlüsseln...';

  @override
  String get decryptionError => '[Entschlüsselungsfehler]';

  @override
  String get cryptContainerSecure => 'CRYPT SICHER';

  @override
  String get connectAnAccount => 'Konto verbinden';

  @override
  String get username => 'Benutzername';

  @override
  String get password => 'Passwort';

  @override
  String get enterMasterSecurityPassword => 'Geben Sie Ihr Master-Passwort ein';

  @override
  String get pleaseFillAllFields => 'Bitte alle Felder ausfüllen';

  @override
  String get wrongUsernameOrPassword => 'Benutzername oder Passwort falsch';

  @override
  String loginError(String error) {
    return 'Anmeldefehler: $error';
  }

  @override
  String get dontHaveAnAccountSignUp => 'Noch kein Konto? Registrieren';

  @override
  String get myIdentity => 'Meine Identität';

  @override
  String get scanToAddMe => 'Scannen, um mich hinzuzufügen';

  @override
  String get shareProfileLink => 'Profil teilen';

  @override
  String addMeOnCrypt(String link) {
    return 'Fügen Sie mich auf CRYPT hinzu!\n\n$link';
  }

  @override
  String get scanQr => 'QR scannen';

  @override
  String get invalidCryptQrFormat => 'Ungültiger CRYPT-QR-Code.';

  @override
  String get userScanned => 'Benutzer gescannt!';

  @override
  String addingUser(String username) {
    return '$username wird hinzugefügt...';
  }

  @override
  String get defaultUser => 'Benutzer';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get keepPasswordSecureHint =>
      'Sicher aufbewahren. Das Passwort kann nicht geändert werden.';

  @override
  String get pleaseFillInAllFields => 'Bitte alle Felder ausfüllen';

  @override
  String get usernameExceedsLimit => 'Maximal 20 Zeichen';

  @override
  String get invalidUsernameCharacters =>
      'Nur Buchstaben, Zahlen, _ oder - verwenden.';

  @override
  String get weakPasswordNotice => '8+ Zeichen, 1 Zahl und 1 Großbuchstabe.';

  @override
  String get unableToGenerateUniqueUsername =>
      'Es konnte kein eindeutiger Benutzername erstellt werden.';

  @override
  String get accountCreated => 'Konto erstellt';

  @override
  String yourUsernameIs(String username) {
    return 'Ihr Benutzername:\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return 'Der Benutzername \'$chosen\' ist bereits vergeben.\n\nIhr Benutzername:\n\n$assigned\n\nBewahren Sie ihn für die Anmeldung auf.';
  }

  @override
  String get continueText => 'Weiter';

  @override
  String failedToGenerateIdentity(String error) {
    return 'Identität konnte nicht erstellt werden: $error';
  }

  @override
  String get welcomeToCrypt => 'Willkommen bei CRYPT';

  @override
  String get signupDescription =>
      'Erstellen Sie einen Benutzernamen und ein Passwort, um P2P-Schlüssel zu generieren.';

  @override
  String get chooseAUsername => 'Benutzernamen wählen';

  @override
  String get usernameHelperText =>
      'Verwenden Sie nicht Ihren echten Namen. Bei einer bereits vergebenen Adresse wird ein Suffix hinzugefügt.';

  @override
  String get masterAuthenticationRequired =>
      'Master-Authentifizierung erforderlich';

  @override
  String get verify => 'Verifizieren';

  @override
  String get darkThemeMode => 'Dunkles Design';

  @override
  String get secureConversations => 'Sichere Chats';

  @override
  String get noActiveConversations =>
      'Keine aktiven Chats. Starten Sie einen Chat, um Sperren zu aktivieren.';

  @override
  String get logout => 'Abmelden';

  @override
  String get wipeDeviceAndEscape => 'GERÄT LÖSCHEN';

  @override
  String get falsePassword => 'Falsches Passwort';

  @override
  String accessSuspendedTimer(String time) {
    return 'Zugriff gesperrt. Versuchen Sie es in $time erneut.';
  }

  @override
  String get selectSecureLockMethod => 'Sperrmethode auswählen';

  @override
  String get selectSecureLockDescription =>
      'Mit Fingerabdruck oder 4-stelliger PIN sperren?';

  @override
  String get fourDigitPin => '4-stellige PIN';

  @override
  String get fingerprintUnlock => 'Fingerabdruck 🔓';

  @override
  String get supportSoloDeveloper => 'Entwickler unterstützen';

  @override
  String get supportIntro =>
      'Hallo! Ich bin ein einzelner Entwickler und arbeite hart an CRYPT. Ich habe kein Budget und keine Unternehmensfinanzierung. Für die Verbesserung der App und dauerhaft keine Werbung bin ich auf Ihre Ehrlichkeit und Ihr Mitgefühl angewiesen.';

  @override
  String get chooseSupportAmount => 'Wählen Sie Ihren Unterstützungsbetrag:';

  @override
  String get poorGang => 'Ich gehöre zur armen Gruppe 🥀✌️';

  @override
  String get launchOfferMinimum => 'Mindestbetrag des Startangebots 🚀';

  @override
  String get buyMeCoffee => 'Spendieren Sie mir einen Kaffee ☕';

  @override
  String get superSupporter => 'Super-Unterstützer 🔥';

  @override
  String get feature => 'Funktion';

  @override
  String get freeTier => 'Kostenlose Stufe';

  @override
  String get premium => 'Premium-Tarif';

  @override
  String get chatLocks => 'Chat-Sperren';

  @override
  String get maxOneRoom => 'Maximal 1 Raum';

  @override
  String get unlimited => 'Unbegrenzt';

  @override
  String get biometrics => 'Biometrie';

  @override
  String get disabled => 'Deaktiviert 🚫';

  @override
  String supportWithSats(String amount) {
    return 'Mit $amount Sats unterstützen (Phoenix)';
  }

  @override
  String get boltOffer => 'BOLT12-Zahlungsangebot ⚡ • Zum Kopieren tippen';

  @override
  String get boltOfferCopied => 'BOLT12-Zahlungsangebot kopiert';

  @override
  String get tapToCopyBoltOffer =>
      'Tippen, um das BOLT12-Zahlungsangebot zu kopieren';

  @override
  String get simpleInstructionsToUnlock =>
      'Einfache Anleitung zum Entsperren 📬:';

  @override
  String unlockInstructions(String username) {
    return '1. Zahlen Sie mit Phoenix Wallet auf Android (mindestens 7.500 zum Entsperren).\n2. Machen Sie einen Screenshot der erfolgreichen Transaktionsbestätigung.\n3. Senden Sie den Screenshot an jounaidnadirmed@gmail.com und nennen Sie Ihren Benutzernamen \'$username\'.\n4. Geben Sie unten etwas ein, um Ihre Anfrage auf diesem Gerät zu speichern:';
  }

  @override
  String get supportRequestHint =>
      'Geben Sie hier Ihren Namen oder Transaktionsdaten ein...';

  @override
  String get maybeLater => 'Vielleicht später';

  @override
  String get submitProof => 'Nachweis senden';

  @override
  String get couldNotOpenWallet =>
      'Wallet konnte nicht geöffnet werden. Kopieren Sie stattdessen den Code unten.';

  @override
  String get proofSubmittedSnackbar =>
      'Nachweis übermittelt. Manuelle Prüfung: 24–48 Stunden (Wochenenden ausgenommen).';

  @override
  String get loadingChats => 'Chats werden geladen...';

  @override
  String get noChatsYetTitle => 'Noch keine Chats';

  @override
  String get noChatsYetHint =>
      'Ein Chat beginnt, wenn Sie den CRYPT-QR-Code der anderen Person scannen. Öffnen Sie Ihre Identitätsseite, um Ihre Identität zu teilen, damit sie sie scannen können.';

  @override
  String get scanQrToStartChat => 'Scannen Sie einen QR-Code';

  @override
  String get noChatsMatchSearch => 'Keine Chats entsprechen Ihrer Suche';

  @override
  String get noChatsMatchSearchHint =>
      'Versuchen Sie es mit einem anderen Namen oder löschen Sie die Suche, um alle Chats anzuzeigen.';

  @override
  String get requestSentTitle => 'Anfrage gesendet';

  @override
  String requestSentBody(String username) {
    return 'Ihre Anfrage ging an $username. Bitte warten Sie, während sie es akzeptieren.';
  }

  @override
  String get requestSentKeepOpen =>
      'Der Chat wird geöffnet, sobald sie zustimmen. Lassen Sie CRYPT auf diesem Gerät geöffnet, damit Sie es nicht verpassen.';

  @override
  String get requestSentGotIt => 'Verstanden';

  @override
  String get scanCouldNotReadCode =>
      'Dieser Code konnte nicht gelesen werden. Scannen Sie einen CRYPT-QR-Code.';

  @override
  String get scanMissingTheirIdentity =>
      'In diesem Code fehlt die Identität der Person. Scannen Sie den Code von der Identitätsseite.';

  @override
  String get scanOwnIdentityMissing =>
      'Ihr eigener Verschlüsselungsschlüssel fehlt. Melden Sie sich ab und wieder an und scannen Sie dann erneut.';

  @override
  String get noLightningWalletFound =>
      'Keine Lightning-Wallet gefunden. Installieren Sie eine oder kopieren Sie die Adresse und fügen Sie sie in eine Brieftasche ein.';

  @override
  String get settingsSectionAppearance => 'Aussehen';

  @override
  String get settingsSectionPrivacy => 'Privatsphäre und Sicherheit';

  @override
  String get settingsSectionPremium => 'Prämie';

  @override
  String get settingsSectionHelp => 'Hilfe und Recht';

  @override
  String get settingsSectionAdministration => 'Verwaltung';

  @override
  String get settingsSectionAccount => 'Konto';

  @override
  String get settingsProtectTitle =>
      'Schützen Sie die Einstellungen mit einem Master-Passwort';

  @override
  String get settingsProtectSubtitle =>
      'Für den Zugriff auf die Einstellungen ist ein Passwort erforderlich';

  @override
  String get chatLockSetPinSubtitle =>
      'Tippen Sie hier, um Ihre eigene PIN für diesen Chat festzulegen';

  @override
  String get premiumTileTitle => 'Holen Sie sich Lifetime Premium';

  @override
  String get premiumActiveSubtitle => 'Premium ist für Ihr Konto aktiviert';

  @override
  String get premiumPendingSubtitle =>
      'Ich warte darauf, dass ein Administrator Ihren Screenshot überprüft';

  @override
  String get premiumHowItWorks => 'So funktioniert Premium';

  @override
  String get reportProblemTitle => 'Melden Sie ein Problem';

  @override
  String get reportProblemSubtitle => 'Bugs, Missbrauch oder Spam';

  @override
  String get adminAccessTitle => 'Admin-Zugriff';

  @override
  String get adminAccessSubtitle =>
      'Geben Sie Ihren Admin-Code ein, um das Panel zu öffnen';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method – eigener Code, nur dieser Chat';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount einmal mit Ihrem Lightning-Wallet, dann senden Sie einen Screenshot';
  }

  @override
  String premiumPendingBody(String window) {
    return 'Ihr Screenshot ist da. Ein Administrator überprüft ihn und aktiviert Premium für Ihr Konto $window.';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. Bezahlen $amount mit $method, oder $wallet.\n2. Machen Sie einen Screenshot der Zahlungsbestätigung.\n3. Senden Sie es über Zahlungsnachweis einreichen.\n4. Premium schaltet sich ein und bleibt ein Leben lang eingeschaltet.\n\nCRYPT wurde von einem Einzelentwickler entwickelt, und das ist das ganze Angebot: eine Zahlung, kein Abonnement.';
  }

  @override
  String get reportIntro =>
      'Erzählen Sie uns, was passiert ist. Wenn Sie eine andere Person melden, fügen Sie deren Benutzernamen hinzu, damit wir auf das richtige Konto reagieren können.';

  @override
  String get reportSent => 'Bericht gesendet. Danke schön.';

  @override
  String get reportSendFailed => 'Der Bericht konnte nicht gesendet werden.';

  @override
  String get reportTypeLabel => 'Art des Berichts';

  @override
  String get reportCategoryBug => 'Fehler';

  @override
  String get reportCategoryAbuse => 'Missbrauch';

  @override
  String get reportCategorySpam => 'Spam';

  @override
  String get reportCategoryOther => 'Andere';

  @override
  String get reportUsernameLabel => 'Ihr Benutzername (optional)';

  @override
  String get reportUsernameHint => 'z.B. jemand_Sie_wollen_gemeldet';

  @override
  String get reportDetailsLabel => 'Was ist passiert?';

  @override
  String get reportScreenshotsLabel => 'Screenshots';

  @override
  String get reportAddScreenshot => 'Screenshot hinzufügen';

  @override
  String get reportSendButton => 'Bericht senden';

  @override
  String get reportPrivacyNote =>
      'Berichte werden von einem Administrator überprüft. Screenshots werden privat gespeichert und sind nur für Moderatoren sichtbar.';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount einmal, $lifetime.';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return 'Kein Abonnement und nichts zu verlängern. Bezahlen Sie mit $method, senden Sie einen Screenshot der Bestätigung und schon ist Premium aktiviert $window.';
  }

  @override
  String get premiumSoloNote =>
      'CRYPT wird von einem Einzelentwickler erstellt. Premium sorgt dafür, dass es werbefrei bleibt und aktiv gewartet wird.';

  @override
  String get premiumStepPay => 'Bezahlen Sie mit Ihrem Portemonnaie';

  @override
  String get premiumLightningAddressLabel => 'Blitzadresse';

  @override
  String get premiumOpenWallet => 'Wallet öffnen';

  @override
  String get premiumCopyAddress => 'Adresse kopieren';

  @override
  String get premiumWorksWith =>
      'Funktioniert mit Phoenix und jeder anderen Lightning-Wallet.';

  @override
  String get premiumStepScreenshot => 'Senden Sie Ihren Screenshot';

  @override
  String get premiumScreenshotHint =>
      'Machen Sie einen Screenshot der Zahlungsbestätigung in Ihrem Lightning-Wallet und hängen Sie ihn unten an.';

  @override
  String get premiumAttachScreenshot => 'Screenshot anhängen';

  @override
  String get premiumReplaceScreenshot => 'Screenshot ersetzen';

  @override
  String get premiumStepAmount => 'Bestätigen Sie den Betrag';

  @override
  String get premiumAmountLabel => 'Von Ihnen gezahlter Betrag (USD)';

  @override
  String get premiumNoteLabel => 'Hinweis (optional)';

  @override
  String get premiumSendProof => 'Schicken Sie meinen Beweis';

  @override
  String get premiumAddressCopied => 'Lightning-Adresse kopiert.';

  @override
  String get premiumAttachConfirmation =>
      'Fügen Sie einen Screenshot Ihrer Zahlungsbestätigung bei.';

  @override
  String get premiumSendProofFailed =>
      'Der Zahlungsnachweis konnte nicht gesendet werden.';

  @override
  String premiumAmountHelper(String amount) {
    return 'Mindestens $amount.';
  }

  @override
  String premiumActivationNote(String window) {
    return 'Die Aktivierung dauert $window.';
  }

  @override
  String premiumProofReceived(String window) {
    return 'Beweis erhalten. Premium ist innerhalb eingeschaltet $window.';
  }

  @override
  String get premiumTableFeature => 'Funktion';

  @override
  String get premiumTableFree => 'Kostenlos';

  @override
  String get premiumTablePremium => 'Prämie';

  @override
  String get premiumTableEncrypted =>
      'Verschlüsselte Peer-to-Peer-Nachrichtenübermittlung';

  @override
  String get premiumTableMessagesStay =>
      'Nachrichten bleiben auf Ihren Geräten';

  @override
  String get premiumTableChatLocks => 'Mit Ihrer eigenen PIN gesperrte Chats';

  @override
  String get premiumTableFingerprint =>
      'Mit Fingerabdruck oder Gesicht entsperren';

  @override
  String get premiumTablePrice => 'Preis';

  @override
  String get premiumTableAccess => 'Zugang';

  @override
  String get premiumTableIncluded => 'Im Lieferumfang enthalten';

  @override
  String get premiumTableOneChat => '1 Chat';

  @override
  String get premiumTableUnlimited => 'Unbegrenzt';

  @override
  String get premiumTableNotIncluded => 'Nicht im Lieferumfang enthalten';

  @override
  String get premiumTableFreeValue => 'Kostenlos';

  @override
  String get premiumTableWhileFree => 'Während die App kostenlos ist';

  @override
  String get premiumTableLifetime => 'Lebenszeit';

  @override
  String premiumTableOnePayment(String amount) {
    return 'Eine Zahlung von $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return 'Eine Zahlung von $amount und Premium gehört Ihnen ein Leben lang. Es gibt kein Abonnement und es gibt nichts zu verlängern.';
  }

  @override
  String get settingsSaveFailed =>
      'Diese Einstellung konnte nicht gespeichert werden. Versuchen Sie es erneut.';

  @override
  String get settingsLockFailed =>
      'Dieser Chat konnte nicht gesperrt werden. Versuchen Sie es erneut.';

  @override
  String get settingsUnlockFailed =>
      'Dieser Chat konnte nicht entsperrt werden. Versuchen Sie es erneut.';

  @override
  String pinSetTitle(String chat) {
    return 'Legen Sie eine PIN fest für $chat';
  }

  @override
  String pinConfirmTitle(String chat) {
    return 'Bestätigen Sie die PIN für $chat';
  }

  @override
  String pinSetHelper(String chat) {
    return 'Diese PIN wird geöffnet $chat nur. Jeder Chat hat eine eigene, von Ihnen gewählte PIN. Es gibt keinen einzelnen Code für die App.';
  }

  @override
  String get pinMismatch =>
      'Die PINs stimmten nicht überein. Sperre nicht aktiviert.';

  @override
  String get biometricNotSetUp =>
      'Auf diesem Gerät ist weder Fingerabdruck noch Gesichtsentsperrung eingerichtet.';

  @override
  String get biometricVerifyFailed =>
      'Auf diesem Gerät konnte Ihre Identität nicht bestätigt werden.';

  @override
  String get lightningAddressCopied =>
      'Lightning-Adresse kopiert. Fügen Sie es zum Bezahlen in eine Brieftasche ein.';

  @override
  String get accountSuspended => 'Konto gesperrt';

  @override
  String get premiumLifetimeAccess => 'Lebenslanger Premium-Zugang';

  @override
  String premiumActivationStep1(String amount, String method) {
    return 'Zahlen $amount aus $method an die oben angegebene Lightning-Adresse.';
  }

  @override
  String get premiumActivationStep2 =>
      'Machen Sie einen Screenshot der Zahlungsbestätigung und senden Sie ihn als Zahlungsnachweis ein.';

  @override
  String get pinFourDigits => 'Geben Sie genau 4 Ziffern ein.';

  @override
  String get scanOwnCode =>
      'Das ist Ihr eigener Code. Scannen Sie den CRYPT-Code einer anderen Person, um einen Chat mit dieser Person zu starten.';

  @override
  String get couldNotGenerateQrImage =>
      'Das QR-Bild konnte nicht generiert werden';

  @override
  String get conversationUpdateFailed =>
      'Konversationsaktualisierung fehlgeschlagen. Versuchen Sie es erneut.';

  @override
  String get conversationCreationFailed =>
      'Die Konversationserstellung ist fehlgeschlagen. Versuchen Sie es erneut.';

  @override
  String get accountSuspendedByAdmin =>
      'Dieses Konto wurde von einem Administrator gesperrt.';

  @override
  String get conversationRequestFailedTitle => 'Verbindung nicht möglich';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      'Deinem Konto fehlt ein Benutzername. Melde dich ab und wieder an und versuche es erneut.';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      'Dein eigener Verschlüsselungsschlüssel fehlt. Melde dich ab und wieder an und versuche es erneut.';

  @override
  String get conversationRequestFailedIdMismatch =>
      'Dieser Code gehört nicht zu dieser Verbindung. Scanne den Code erneut auf der Identitätsseite der anderen Person.';

  @override
  String get conversationRequestFailedSignaling =>
      'Der Server war nicht erreichbar, um diese Anfrage anzunehmen. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get premiumYourLightningWallet => 'Ihr Lightning-Wallet';

  @override
  String get premiumActivationWindow => '24–48 Stunden (außer Wochenenden)';

  @override
  String get premiumLockLimitMessage =>
      'Ihr kostenloses Konto sperrt bereits einen Chat. Premium sperrt jeden Chat, den Sie führen, und lässt jeden mit Ihrem Fingerabdruck oder Gesicht anstelle einer PIN öffnen.';

  @override
  String premiumPayWithWallet(String amount) {
    return 'Bezahlen Sie $amount mit Ihrem Portemonnaie';
  }

  @override
  String get premiumTapToCopyAddress =>
      'Tippen Sie, um die Lightning-Adresse zu kopieren';

  @override
  String get fingerprintPremiumNote =>
      'Das Entsperren per Fingerabdruck ist eine Premiumfunktion. In jedem Fall gehört der von Ihnen festgelegte Code nur zu diesem einen Chat.';

  @override
  String get thisChat => 'dieser Chat';

  @override
  String get directP2pEncrypted => 'Direktes P2P · Ende-zu-Ende-verschlüsselt';

  @override
  String directP2pStoppedAtStep(int step) {
    return 'Direktes P2P · gestoppt bei Schritt $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return 'Direktes P2P · Schritt $step von $total';
  }

  @override
  String get handshakeStepIdentity => 'Identität';

  @override
  String get handshakeStepPeer => 'Peer';

  @override
  String get handshakeStepOffer => 'Angebot';

  @override
  String get handshakeStepAnswer => 'Antwort';

  @override
  String get handshakeStepIce => 'EIS';

  @override
  String get handshakeStepSecure => 'Sicher';

  @override
  String get traceIdentityReady => 'Identität bereit';

  @override
  String get tracePeerReady => 'Peer-Verbindung bereit';

  @override
  String get traceChannelOpen => 'DATENKANAL OFFEN';

  @override
  String traceOfferSent(String username) {
    return 'Angebot an $username gesendet';
  }

  @override
  String get traceHandshakeFailed => 'Handshake fehlgeschlagen, Neuaufbau';

  @override
  String get traceOfferReceived => 'Angebot erhalten';

  @override
  String get traceAnswerSent => 'Antwort gesendet';

  @override
  String get traceAnswerApplying => 'Antwort erhalten und angewendet';

  @override
  String get traceAnswerApplied => 'Antwort angewendet';

  @override
  String get traceCandidateReceived => 'Kandidat erhalten';

  @override
  String get reportValidationTooShort =>
      'Bitte beschreiben Sie das Problem mit mindestens 10 Zeichen.';

  @override
  String get reportValidationTooLong =>
      'Bitte beschränken Sie die Beschreibung auf 4000 Zeichen.';

  @override
  String get reportValidationInvalidUsername =>
      'Dieser Benutzername enthält Zeichen, die nicht zulässig sind.';

  @override
  String get reportValidationTooManyScreenshots =>
      'Sie können maximal 4 Screenshots anhängen.';

  @override
  String get reportValidationEmpty => 'Nichts zu berichten.';

  @override
  String get proofValidationEmpty => 'Nichts einzureichen.';

  @override
  String get proofValidationAmountMissing =>
      'Geben Sie den Betrag ein, den Sie bezahlt haben.';

  @override
  String get proofValidationAmountBelowMin =>
      'Die Mindestzahlung beträgt 5 USD.';

  @override
  String get proofValidationAmountTooLarge => 'Dieser Betrag ist zu groß.';

  @override
  String get proofValidationAmountInvalid =>
      'Dieser Betrag ist keine gültige Zahl.';

  @override
  String get proofValidationMethodMissing =>
      'Wählen Sie, wie Sie bezahlt haben.';

  @override
  String get proofValidationReferenceMissing =>
      'Geben Sie die Transaktionsreferenz von Ihrer Quittung ein.';

  @override
  String get proofValidationReferenceTooLong => 'Dieser Verweis ist zu lang.';

  @override
  String get proofValidationNoteTooLong =>
      'Bitte halten Sie die Notiz unter 500 Zeichen.';

  @override
  String get chatLockBiometricFailed =>
      'Dieser Chat ist mit Ihrem Fingerabdruck oder Gesichtsentsperrung gesperrt und diese Prüfung wurde nicht bestanden. Deaktivieren Sie die Sperre in den Einstellungen, wenn Sie ohne sie eintreten müssen.';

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

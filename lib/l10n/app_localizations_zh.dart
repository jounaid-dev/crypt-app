// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'CRYPT';

  @override
  String get termsAndConditions => '条款与条件';

  @override
  String get settingsTermsAndConditions => '条款与条件';

  @override
  String get termsIntro =>
      'CRYPT 是一款处于早期阶段、用于让人们直接进行交流的应用。您需要对正确使用应用并保护账户凭据负责。';

  @override
  String get termsConnectivity =>
      'CRYPT 使用在线服务帮助设备发现彼此并建立连接。随着应用的发展，可用性和连接行为可能会改变。请不要将 CRYPT 作为唯一的通信方式。';

  @override
  String get termsAgreement => '继续操作即表示您确认已阅读并同意在这些条款下使用 CRYPT。';

  @override
  String get agreeTerms => '我同意条款与条件';

  @override
  String get agreeAndContinue => '同意并继续';

  @override
  String get beforeYouStart => '开始之前';

  @override
  String get connected => '已连接';

  @override
  String get connectFirstThenChat => '先连接，再聊天';

  @override
  String get betaIntro => 'CRYPT 是早期测试版，因此未来版本可能会改善使用体验。';

  @override
  String get walkieTalkieExplanation =>
      'CRYPT 的工作方式类似对讲机：双方都需要在线并同时打开 CRYPT 才能建立连接。';

  @override
  String get howToUseCrypt =>
      '如何使用 CRYPT：\n1. 扫描对方的 CRYPT 二维码。\n2. 双方都需要打开 CRYPT 并保持在线。\n3. 等待 CRYPT 建立 P2P 连接。\n4. 等待“正在连接...”状态消失并建立连接。\n5. 连接后即可开始聊天。';

  @override
  String get messageStorageExplanation =>
      '您的消息设计为在已连接的设备之间直接传输。CRYPT 不会将聊天消息存储在我们的服务器上。服务器目前帮助处理连接和信令，聊天记录不会存储在服务器上。如果对方离线，则无法建立当前的 P2P 连接。';

  @override
  String get settingsAndSupportExplanation =>
      '访问设置以自定义 CRYPT 体验。更多自定义选项即将推出。\n\n想支持 CRYPT？您可以在设置中找到捐赠选项。';

  @override
  String get saving => '正在保存...';

  @override
  String get continueToCrypt => '继续使用 CRYPT';

  @override
  String get showSplashScreen => '显示启动画面';

  @override
  String get retry => '重试';

  @override
  String get connectionFailed => '连接失败';

  @override
  String get connectionFailedDetails => '连接失败。两台设备都必须在线并打开 CRYPT 才能连接。';

  @override
  String get gallery => '图库';

  @override
  String get alignQrCode => '对齐二维码';

  @override
  String get scanFromGallery => '从图库扫描';

  @override
  String get couldNotScanImage => '无法扫描图像。';

  @override
  String couldNotShareQrCode(String error) {
    return '无法分享二维码：$error';
  }

  @override
  String newContact(String username) {
    return '新联系人：$username';
  }

  @override
  String get publicEncryptionKeyMissing => '缺少您的公共加密密钥。';

  @override
  String get contactEncryptionKeyMissing => '缺少联系人的加密密钥。';

  @override
  String get localEncryptionKeyMissing => '缺少本地加密密钥。';

  @override
  String get noQrCodeFound => '在此图像中未找到二维码。';

  @override
  String get shareQrCode => '分享二维码';

  @override
  String get welcome => '欢迎';

  @override
  String get login => '登录';

  @override
  String get signup => '注册';

  @override
  String get settings => '设置';

  @override
  String get chats => '聊天';

  @override
  String get typeMessage => '输入消息...';

  @override
  String get send => '发送';

  @override
  String get p2p => 'P2P';

  @override
  String get connecting => '正在连接...';

  @override
  String get connectingP2p => '正在连接到 P2P...';

  @override
  String get p2pConnectionNotReady => 'P2P 尚未就绪。';

  @override
  String get searchLanguage => '搜索语言...';

  @override
  String get language => '语言';

  @override
  String get forceEscapeSignOutTitle => '强制紧急退出？';

  @override
  String get forceEscapeSignOutContent => '警告：此操作将完全清除本设备上的所有数据。';

  @override
  String get cancel => '取消';

  @override
  String get wipeDevice => '擦除设备';

  @override
  String get accountDestructionAlertTitle => '账户销毁警报';

  @override
  String get accountDestructionWarning =>
      '警告：此操作将删除您在本设备上的所有数据。连接互联网后，将触发远程自毁命令。使用您唯一用户 ID 发送的每条消息都将从所有对等设备的内存中永久删除。';

  @override
  String get accountDestructionCriticalNotice =>
      '严重警告：如果错误输入这些验证数字，系统将被锁定。要解锁，您必须输入主账户密码，或使用紧急退出功能立即彻底清除本设备的数据存储。';

  @override
  String verificationSecurityKey(String code) {
    return '验证安全密钥：$code';
  }

  @override
  String get copyDigitsHint => '复制上方的 5 位数字';

  @override
  String get codeMismatchNotice => '验证码不匹配！请输入主密码以解除锁定，否则系统将锁定 10 分钟：';

  @override
  String get accountPasswordLabel => '账户密码';

  @override
  String get deleteEverythingPermanently => '永久删除所有内容';

  @override
  String get escapeAndPurgeDeviceData => '紧急退出并清除设备数据';

  @override
  String get addContact => '添加联系人';

  @override
  String get addContactConfirmation => '确定要添加此联系人吗？';

  @override
  String get noMessagesYet => '暂无消息';

  @override
  String get addNewContact => '添加新联系人';

  @override
  String get usernameLabel => '用户名';

  @override
  String get nicknameOptionalLabel => '昵称（可选）';

  @override
  String get add => '添加';

  @override
  String get usernameCannotBeEmpty => '用户名不能为空';

  @override
  String contactAlreadyExists(String name) {
    return '联系人“$name”已存在于您的通讯录中。';
  }

  @override
  String userNotFoundOnRegistry(String name) {
    return '在网络注册表中找不到用户“$name”。无法建立共享密钥。';
  }

  @override
  String successfullyAddedContact(String name) {
    return '已成功添加 $name！';
  }

  @override
  String get contacts => '联系人';

  @override
  String get noContactsYet => '暂无联系人';

  @override
  String get securityLockoutActive => '安全锁定已启用';

  @override
  String tooManyAttemptsFrozen(int minutes) {
    return '无效尝试次数过多。已锁定 $minutes 分钟。';
  }

  @override
  String get acknowledge => '确认';

  @override
  String get accessBlocked => '访问被阻止';

  @override
  String accessSuspended(int minutes) {
    return '验证失败 5 次。访问已暂停 $minutes 分钟。';
  }

  @override
  String get ok => '确定';

  @override
  String unlockSecureNode(String username) {
    return '解锁安全节点：$username';
  }

  @override
  String verificationMetricsRemaining(int count) {
    return '剩余验证尝试次数：$count 次。';
  }

  @override
  String get secureKeyPasscode => '安全密钥密码';

  @override
  String get warningHardwareLockout => '警告：下一次系统验证不匹配将触发硬件安全锁定。';

  @override
  String get abort => '中止';

  @override
  String get authenticate => '身份验证';

  @override
  String get searchPipelinesHint => '正在查询活动的安全通信通道...';

  @override
  String get zeroPipelinesDiscovered => '未找到匹配的通信通道。';

  @override
  String get processingDecryption => '正在处理解密...';

  @override
  String get decrypting => '正在解密...';

  @override
  String get decryptionError => '[解密错误]';

  @override
  String get cryptContainerSecure => 'CRYPT 容器安全';

  @override
  String get connectAnAccount => '连接账户';

  @override
  String get username => '用户名';

  @override
  String get password => '密码';

  @override
  String get enterMasterSecurityPassword => '输入您的主安全密码';

  @override
  String get pleaseFillAllFields => '请填写所有字段';

  @override
  String get wrongUsernameOrPassword => '用户名或密码错误';

  @override
  String loginError(String error) {
    return '登录错误：$error';
  }

  @override
  String get dontHaveAnAccountSignUp => '还没有账户？注册';

  @override
  String get myIdentity => '我的身份';

  @override
  String get scanToAddMe => '扫描以添加我';

  @override
  String get shareProfileLink => '分享个人资料链接';

  @override
  String addMeOnCrypt(String link) {
    return '在 CRYPT 上添加我！\n\n$link';
  }

  @override
  String get scanQr => '扫描二维码';

  @override
  String get invalidCryptQrFormat => '无效的 CRYPT 二维码格式。';

  @override
  String get userScanned => '用户已扫描！';

  @override
  String addingUser(String username) {
    return '正在添加 $username...';
  }

  @override
  String get defaultUser => '用户';

  @override
  String get createAccount => '创建账户';

  @override
  String get keepPasswordSecureHint => '请妥善保管。密码创建后无法更改。';

  @override
  String get pleaseFillInAllFields => '请填写所有字段';

  @override
  String get usernameExceedsLimit => '用户名不能超过 20 个字符';

  @override
  String get invalidUsernameCharacters => '用户名只能包含字母、数字、下划线和连字符';

  @override
  String get weakPasswordNotice => '密码必须至少包含 8 个字符，并包含一个数字和一个大写字母';

  @override
  String get unableToGenerateUniqueUsername => '无法生成唯一用户名。';

  @override
  String get accountCreated => '账户已创建';

  @override
  String yourUsernameIs(String username) {
    return '您的用户名是：\n\n$username';
  }

  @override
  String usernameTakenAssignedTag(String chosen, String assigned) {
    return '用户名“$chosen”已被占用。\n\n您的用户名是：\n\n$assigned\n\n请记住此用户名。登录时需要使用它。';
  }

  @override
  String get continueText => '继续';

  @override
  String failedToGenerateIdentity(String error) {
    return '无法创建安全身份：$error';
  }

  @override
  String get welcomeToCrypt => '欢迎来到 CRYPT';

  @override
  String get signupDescription => '输入用户名和密码，以初始化您的点对点（P2P）加密密钥。';

  @override
  String get chooseAUsername => '选择用户名';

  @override
  String get usernameHelperText => '请勿使用真实姓名。如果用户名已被占用，我们会自动添加唯一后缀。';

  @override
  String get masterAuthenticationRequired => '需要主身份验证';

  @override
  String get verify => '验证';

  @override
  String get darkThemeMode => '深色主题模式';

  @override
  String get secureConversations => '安全对话';

  @override
  String get noActiveConversations => '未找到活动对话。请先开始一段对话，以启用自定义安全锁。';

  @override
  String get logout => '退出登录';

  @override
  String get wipeDeviceAndEscape => '擦除设备并紧急退出';

  @override
  String get falsePassword => '错误密码';

  @override
  String accessSuspendedTimer(String time) {
    return '出于安全保护，访问已被暂停。请在 $time 后重试。';
  }

  @override
  String get selectSecureLockMethod => '选择安全锁定方式';

  @override
  String get selectSecureLockDescription =>
      '您希望使用设备指纹生物识别，还是标准的 4 位 PIN 码来锁定此聊天？';

  @override
  String get fourDigitPin => '4 位 PIN 码';

  @override
  String get fingerprintUnlock => '指纹解锁 🔓';

  @override
  String get supportSoloDeveloper => '支持独立开发者';

  @override
  String get supportIntro =>
      '嘿！ 👋 我是一名致力于 CRYPT 的独立开发者。我没有预算或公司资金。我完全依靠您的诚实和同理心来不断改进应用程序并保证永远没有广告。';

  @override
  String get chooseSupportAmount => '选择您的价格（滑动至支持）：';

  @override
  String get poorGang => '我是穷小子🥀✌️';

  @override
  String get launchOfferMinimum => '推出最低优惠🚀';

  @override
  String get buyMeCoffee => '请我喝杯咖啡☕';

  @override
  String get superSupporter => '超级支持者🔥';

  @override
  String get feature => '特征';

  @override
  String get freeTier => '免费套餐';

  @override
  String get premium => '优质的';

  @override
  String get chatLocks => '聊天锁';

  @override
  String get maxOneRoom => '最多 1 间客房';

  @override
  String get unlimited => '无限';

  @override
  String get biometrics => '生物识别技术';

  @override
  String get disabled => '🚫 残疾人';

  @override
  String supportWithSats(String amount) {
    return '支持 $amount sats (Phoenix)';
  }

  @override
  String get boltOffer => '⚡ BOLT12 付款优惠• 点击复制';

  @override
  String get boltOfferCopied => '已复制 BOLT12 付款报价';

  @override
  String get tapToCopyBoltOffer => '点击复制 BOLT12 付款报价';

  @override
  String get simpleInstructionsToUnlock => '📬简单的解锁说明：';

  @override
  String unlockInstructions(String username) {
    return '1. 使用 Android 上的 Phoenix Wallet 进行支付（至少解锁 7,500 个 - 更多总是感激）。\n2. 截取您成功交易确认屏幕的屏幕截图。\n3. 通过电子邮件将该屏幕截图发送至 jounaidnadirmed@gmail.com 并告诉我您的唯一帐户用户名：“$username”，以便我知道谁付款。\n4. 在下面的框中输入任何内容以将您的请求保存到该设备上：';
  }

  @override
  String get supportRequestHint => '在此输入您的姓名或交易信息...';

  @override
  String get maybeLater => '稍后再说';

  @override
  String get submitProof => '提交证明';

  @override
  String get couldNotOpenWallet => '无法自动打开钱包。请复制下方的文本代码。';

  @override
  String get proofSubmittedSnackbar =>
      '证明已提交！人工审核需要 24–48 小时（周末除外）。您可以继续正常使用应用！';

  @override
  String get loadingChats => '正在加载聊天记录...';

  @override
  String get noChatsYetTitle => '还没有聊天记录';

  @override
  String get noChatsYetHint =>
      '当您扫描对方的 CRYPT QR 码时，聊天就会开始。打开您的身份页面以分享您的身份页面，以便他们可以扫描。';

  @override
  String get scanQrToStartChat => '扫描二维码';

  @override
  String get noChatsMatchSearch => '没有与您的搜索匹配的聊天记录';

  @override
  String get noChatsMatchSearchHint => '尝试使用不同的名称，或清除搜索以查看每条聊天记录。';

  @override
  String get requestSentTitle => '请求已发送';

  @override
  String requestSentBody(String username) {
    return '您的请求已发送至$username。请等待他们接受。';
  }

  @override
  String get requestSentKeepOpen => '他们一接受，聊天就会打开。在此设备上保持 CRYPT 打开，这样您就不会错过它。';

  @override
  String get requestSentGotIt => '明白了';

  @override
  String get scanCouldNotReadCode => '该代码无法读取。扫描 CRYPT 二维码。';

  @override
  String get scanMissingTheirIdentity => '该代码缺少此人的身份。从他们的身份页面扫描代码。';

  @override
  String get scanOwnIdentityMissing => '您自己的加密密钥丢失。注销并重新登录，然后再次扫描。';

  @override
  String get noLightningWalletFound => '未找到Lightning钱包。安装一个，或复制地址并将其粘贴到钱包中。';

  @override
  String get settingsSectionAppearance => '外观';

  @override
  String get settingsSectionPrivacy => '隐私和安全';

  @override
  String get settingsSectionPremium => '高级版';

  @override
  String get settingsSectionHelp => '帮助和法律';

  @override
  String get settingsSectionAdministration => '行政管理';

  @override
  String get settingsSectionAccount => '账户';

  @override
  String get settingsProtectTitle => '使用主密码保护设置';

  @override
  String get settingsProtectSubtitle => '需要密码才能访问设置';

  @override
  String get chatLockSetPinSubtitle => '点击即可为此聊天设置您自己的 PIN';

  @override
  String get premiumTileTitle => '获取终身 Premium';

  @override
  String get premiumActiveSubtitle => '您的帐户已启用高级功能';

  @override
  String get premiumPendingSubtitle => '等待管理员审核您的屏幕截图';

  @override
  String get premiumHowItWorks => '高级版如何运作';

  @override
  String get reportProblemTitle => '报告问题';

  @override
  String get reportProblemSubtitle => '错误、滥用或垃圾邮件';

  @override
  String get adminAccessTitle => '管理员访问权限';

  @override
  String get adminAccessSubtitle => '输入您的管理代码以打开面板';

  @override
  String chatLockOwnCodeSubtitle(String method) {
    return '$method— 自己的代码，仅限此聊天';
  }

  @override
  String premiumPayOnceSubtitle(String amount) {
    return '$amount使用您的Lightning钱包一次，然后发送屏幕截图';
  }

  @override
  String premiumPendingBody(String window) {
    return '您的屏幕截图已在。管理员会对其进行检查，并在以下时间内为您的帐户启用高级功能$window。';
  }

  @override
  String premiumHowItWorksBody(String amount, String method, String wallet) {
    return '1. 支付$amount和$method， 或者$wallet。\n2. 截图支付确认。\n3. 从提交付款证明发送。\n4. Premium 开启并终身保持。\n\nCRYPT 是由一位独立开发者构建的，这就是全部优惠：一次付款，无需订阅。';
  }

  @override
  String get reportIntro => '告诉我们发生了什么事。如果您要举报其他人，请添加他们的用户名，以便我们对正确的帐户采取行动。';

  @override
  String get reportSent => '报告已发送。谢谢。';

  @override
  String get reportSendFailed => '无法发送报告。';

  @override
  String get reportTypeLabel => '报告类型';

  @override
  String get reportCategoryBug => '错误';

  @override
  String get reportCategoryAbuse => '滥用';

  @override
  String get reportCategorySpam => '垃圾邮件';

  @override
  String get reportCategoryOther => '其他';

  @override
  String get reportUsernameLabel => '他们的用户名（可选）';

  @override
  String get reportUsernameHint => '例如某人_你_想要_举报';

  @override
  String get reportDetailsLabel => '发生了什么事？';

  @override
  String get reportScreenshotsLabel => '截图';

  @override
  String get reportAddScreenshot => '添加屏幕截图';

  @override
  String get reportSendButton => '发送报告';

  @override
  String get reportPrivacyNote => '报告由管理员审核。屏幕截图是私密存储的，只有版主才能看到。';

  @override
  String premiumOfferSummary(String amount, String lifetime) {
    return '$amount一次，$lifetime。';
  }

  @override
  String premiumOfferBody(String method, String window) {
    return '无需订阅，也无需续订。付款方式$method，发送确认截图，高级功能将在$window.';
  }

  @override
  String get premiumSoloNote => 'CRYPT 是由一位独立开发人员构建的。高级是让它无广告并积极维护的原因。';

  @override
  String get premiumStepPay => '用你的钱包支付';

  @override
  String get premiumLightningAddressLabel => 'Lightning地址';

  @override
  String get premiumOpenWallet => '打开钱包';

  @override
  String get premiumCopyAddress => '复制地址';

  @override
  String get premiumWorksWith => '适用于 Phoenix 和任何其他Lightning钱包。';

  @override
  String get premiumStepScreenshot => '发送您的屏幕截图';

  @override
  String get premiumScreenshotHint => '截取您Lightning钱包中付款确认的屏幕截图并将其附在下面。';

  @override
  String get premiumAttachScreenshot => '附上截图';

  @override
  String get premiumReplaceScreenshot => '替换截图';

  @override
  String get premiumStepAmount => '确认金额';

  @override
  String get premiumAmountLabel => '您支付的金额（美元）';

  @override
  String get premiumNoteLabel => '注意（可选）';

  @override
  String get premiumSendProof => '发送我的证明';

  @override
  String get premiumAddressCopied => 'Lightning地址已复制。';

  @override
  String get premiumAttachConfirmation => '附上您的付款确认的屏幕截图。';

  @override
  String get premiumSendProofFailed => '无法发送付款证明。';

  @override
  String premiumAmountHelper(String amount) {
    return '最低 $amount。';
  }

  @override
  String premiumActivationNote(String window) {
    return '激活需要 $window。';
  }

  @override
  String premiumProofReceived(String window) {
    return '已收到证明。Premium 将在 $window 内开启。';
  }

  @override
  String get premiumTableFeature => '特点';

  @override
  String get premiumTableFree => '免费';

  @override
  String get premiumTablePremium => '高级版';

  @override
  String get premiumTableEncrypted => '加密的点对点消息传递';

  @override
  String get premiumTableMessagesStay => '消息保留在您的设备上';

  @override
  String get premiumTableChatLocks => '使用您自己的 PIN 码锁定聊天';

  @override
  String get premiumTableFingerprint => '通过指纹或人脸解锁';

  @override
  String get premiumTablePrice => '价格';

  @override
  String get premiumTableAccess => '访问权限';

  @override
  String get premiumTableIncluded => '包含';

  @override
  String get premiumTableOneChat => '1 次聊天';

  @override
  String get premiumTableUnlimited => '无限';

  @override
  String get premiumTableNotIncluded => '不包括在内';

  @override
  String get premiumTableFreeValue => '免费';

  @override
  String get premiumTableWhileFree => '虽然该应用程序是免费的';

  @override
  String get premiumTableLifetime => '终身';

  @override
  String premiumTableOnePayment(String amount) {
    return '一次支付 $amount';
  }

  @override
  String premiumPaymentOneTime(String amount) {
    return '一次支付 $amount，Premium 终身归你所有。没有订阅，也无需续费。';
  }

  @override
  String get settingsSaveFailed => '无法保存该设置。再试一次。';

  @override
  String get settingsLockFailed => '无法锁定此聊天。再试一次。';

  @override
  String get settingsUnlockFailed => '无法解锁此聊天。再试一次。';

  @override
  String pinSetTitle(String chat) {
    return '为 $chat 设置 PIN';
  }

  @override
  String pinConfirmTitle(String chat) {
    return '确认 $chat 的 PIN';
  }

  @override
  String pinSetHelper(String chat) {
    return '此 PIN 只能打开 $chat。每个聊天都有你自己设置的独立 PIN，应用没有统一密码。';
  }

  @override
  String get pinMismatch => 'PIN 不匹配。锁定未启用。';

  @override
  String get biometricNotSetUp => '此设备上未设置指纹或面部解锁。';

  @override
  String get biometricVerifyFailed => '无法验证您是否在此设备上。';

  @override
  String get lightningAddressCopied => 'Lightning地址已复制。将其粘贴到钱包中即可付款。';

  @override
  String get accountSuspended => '帐户被暂停';

  @override
  String get premiumLifetimeAccess => '终身高级访问权限';

  @override
  String premiumActivationStep1(String amount, String method) {
    return '用 $method 向上面的 Lightning 地址支付 $amount。';
  }

  @override
  String get premiumActivationStep2 => '截取付款确认的屏幕截图并将其作为您的付款证明发送。';

  @override
  String get pinFourDigits => '准确输入 4 位数字。';

  @override
  String get scanOwnCode => '那是你自己的代码。扫描其他人的 CRYPT 代码即可开始与他们聊天。';

  @override
  String get couldNotGenerateQrImage => '无法生成二维码图像';

  @override
  String get conversationUpdateFailed => '对话更新失败。再试一次。';

  @override
  String get conversationCreationFailed => '对话创建失败。再试一次。';

  @override
  String get accountSuspendedByAdmin => '该帐户已被管理员暂停。';

  @override
  String get conversationRequestFailedTitle => '无法连接';

  @override
  String get conversationRequestFailedOwnUsernameMissing =>
      '你的账号缺少用户名。请退出后重新登录，然后再试一次。';

  @override
  String get conversationRequestFailedOwnIdentityMissing =>
      '缺少你自己的加密密钥。请退出后重新登录，然后再试一次。';

  @override
  String get conversationRequestFailedIdMismatch =>
      '该代码与此连接不匹配。请重新扫描对方身份页面上的代码。';

  @override
  String get conversationRequestFailedSignaling => '无法连接服务器以接受此请求。请检查网络连接后重试。';

  @override
  String get premiumYourLightningWallet => '你的闪电钱包';

  @override
  String get premiumActivationWindow => '24-48小时（周末除外）';

  @override
  String get premiumLockLimitMessage =>
      '您的免费帐户已锁定一次聊天。 Premium 会锁定您的每一次聊天，并让您使用指纹或脸部而不是 PIN 码打开每一次聊天。';

  @override
  String premiumPayWithWallet(String amount) {
    return '用钱包支付 $amount';
  }

  @override
  String get premiumTapToCopyAddress => '点击复制闪电地址';

  @override
  String get fingerprintPremiumNote => '指纹解锁是一项高级功能。无论哪种方式，您设置的代码仅属于此一次聊天。';

  @override
  String get thisChat => '这次聊天';

  @override
  String get directP2pEncrypted => '直接P2P·端到端加密';

  @override
  String directP2pStoppedAtStep(int step) {
    return '直接 P2P · 停在步骤 $step';
  }

  @override
  String directP2pStepOf(int step, int total) {
    return '直接P2P·$total的步骤$step';
  }

  @override
  String get handshakeStepIdentity => '身份';

  @override
  String get handshakeStepPeer => '同行';

  @override
  String get handshakeStepOffer => '优惠';

  @override
  String get handshakeStepAnswer => '回答';

  @override
  String get handshakeStepIce => 'ICE';

  @override
  String get handshakeStepSecure => '安全';

  @override
  String get traceIdentityReady => '身份准备就绪';

  @override
  String get tracePeerReady => '对等连接准备就绪';

  @override
  String get traceChannelOpen => '数据通道打开';

  @override
  String traceOfferSent(String username) {
    return '报价已发送至 $username';
  }

  @override
  String get traceHandshakeFailed => '握手失败，正在重建';

  @override
  String get traceOfferReceived => '收到报价';

  @override
  String get traceAnswerSent => '答复已发送';

  @override
  String get traceAnswerApplying => '已收到答复并正在应用';

  @override
  String get traceAnswerApplied => '答案已应用';

  @override
  String get traceCandidateReceived => '候选人收到';

  @override
  String get reportValidationTooShort => '请用至少 10 个字符描述问题。';

  @override
  String get reportValidationTooLong => '请将描述控制在 4000 个字符以内。';

  @override
  String get reportValidationInvalidUsername => '该用户名包含不允许的字符。';

  @override
  String get reportValidationTooManyScreenshots => '您最多可以附加 4 张屏幕截图。';

  @override
  String get reportValidationEmpty => '没什么可报告的。';

  @override
  String get proofValidationEmpty => '没有什么要提交的。';

  @override
  String get proofValidationAmountMissing => '输入您支付的金额。';

  @override
  String get proofValidationAmountBelowMin => '最低付款额为 5 美元。';

  @override
  String get proofValidationAmountTooLarge => '这个数额太大了。';

  @override
  String get proofValidationAmountInvalid => '该金额不是有效数字。';

  @override
  String get proofValidationMethodMissing => '选择您的付款方式。';

  @override
  String get proofValidationReferenceMissing => '输入收据中的交易参考。';

  @override
  String get proofValidationReferenceTooLong => '该参考文献太长了。';

  @override
  String get proofValidationNoteTooLong => '请将备注控制在 500 个字符以内。';

  @override
  String get chatLockBiometricFailed =>
      '此聊天已使用您的指纹或面部解锁锁定，但检查未通过。如果您需要在没有锁的情况下进入，请在“设置”中关闭锁。';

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

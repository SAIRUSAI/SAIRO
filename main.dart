import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const SairoApp());

// ============================================================================
// 1. EXACT DESIGN TOKENS (from SAIRO.html)
// ============================================================================
class SairoColors {
  static const Color ink = Color(0xFF141413);
  static const Color ln = Color(0xFFE4E4E4);
  static const Color bl = Color(0xFF1A73E8);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Chat & Composer
  static const Color userBubble = Color(0xFFEEF2FB);
  static const Color markHighlight = Color(0xFFD3E3FD);
  static const Color btnTop = Color(0xFF5A9BFF);
  static const Color btnMid = Color(0xFF2A7BF0);
  static const Color btnBot = Color(0xFF1A68D8);
  static const Color disabledBlue = Color(0xFFA8C7FA);
  static const Color terracotta = Color(0xFFD97757);

  // Contacts / Sairo Navy
  static const Color sairoBlue = Color(0xFF2152D4);
  static const Color navy = Color(0xFF0B1B4D);
  static const Color borderLight = Color(0xFFE6E8EE);
  static const Color borderMid = Color(0xFFD5D9E2);
  static const Color borderStrong = Color(0xFFCFD4DE);
  static const Color chatBg = Color(0xFFF6F7FA);
  static const Color idCardBg = Color(0xFFEAF1FD);
  static const Color idCardBorder = Color(0xFFCBD8F0);
  static const Color avatarBg = Color(0xFFE3E7EE);
  static const Color avatarIcon = Color(0xFF8A95A8);

  // Login
  static const Color loginGlow = Color(0xFFDCECFF);
  static const Color loginHeading = Color(0xFF0B1A78);
  static const Color loginLink = Color(0xFF2A3A8F);
  static const Color loginAccent = Color(0xFF0A18E0);
  static const Color loginBorder = Color(0xFF1A35D8);
  static const Color loginBtnTop = Color(0xFF1A5CFF);
  static const Color loginBtnBot = Color(0xFF0A0AE6);
  static const Color loginShadow = Color(0x661A4CFF);
  static const Color loginDivider = Color(0xFF8FB4EE);

  // Account / Profile
  static const Color acctCardBg = Color(0xFFDCE8FA);
  static const Color acctCardBorder = Color(0xFFC3D6F3);
  static const Color acctPrimary = Color(0xFF2A6FDB);
  static const Color coinLight = Color(0xFFFFE27A);
  static const Color coinDark = Color(0xFFE8A400);
  static const Color coinBorder = Color(0xFFF3C340);
  static const Color coinText = Color(0xFF8A5A00);
  static const Color logoutRed = Color(0xFFC0362C);
  static const Color socialBg = Color(0xFFE6EEFB);
  static const Color socialBorder = Color(0xFFC3D2EC);
  static const Color socialInk = Color(0xFF0F2050);
  static const Color socialBtn = Color(0xFF2D71E0);

  // Product Detail & E-Commerce
  static const Color pdpStage = Color(0xFFEBE9E7);
  static const Color pdpDotOff = Color(0xFFDDDDDD);
  static const Color ratingGreen = Color(0xFF23A26D);
  static const Color sizeSelectedBg = Color(0xFFE8F0FE);
  static const Color orderInk = Color(0xFF282C3F);
  static const Color orderDiv = Color(0xFFF4F4F6);
  static const Color paidBg = Color(0xFFE6F5ED);
  static const Color paidInk = Color(0xFF0E7A4D);
  static const Color codGradStart = Color(0xFFE7F4EE);
  static const Color codGradEnd = Color(0xFFF1F7F5);
  static const Color doneBadge1 = Color(0xFFD9CCFF);
  static const Color doneBadge2 = Color(0xFFE4DBFF);
  static const Color addrBg = Color(0xFFF2F7FE);
  static const Color addrInputBg = Color(0xFFF7FAFF);
  static const Color addrBorder = Color(0xFFB9D1F8);

  // Plus Screen
  static const Color plusBg = Color(0xFFFAFAF6);
  static const Color plusCardTop = Color(0xFFE9F1FE);
  static const Color plusCardBot = Color(0xFFDCE9FB);
  static const Color plusBorder = Color(0xFFA9C8EE);
  static const Color plusDivider = Color(0xFFCDD8E8);
  static const Color plusCheck = Color(0xFF3F74D8);

  // Viewer
  static const Color viewerBtn = Color(0xFF2B2B2B);
  static const List<Color> swatches = <Color>[
    Color(0xFFFFFFFF),
    Color(0xFF000000),
    Color(0xFFFF3B30),
    Color(0xFFFFCC00),
    Color(0xFF34C759),
    Color(0xFF1A73E8),
    Color(0xFFAF52DE),
    Color(0xFFFF9500),
  ];
}

// ============================================================================
// 2. DATA MODELS & STATIC DATA
// ============================================================================
enum SairoScreen {
  login,
  home,
  call,
  camera,
  account,
  contacts,
  peerChat,
  editProfile,
  plus,
  credits,
  files,
  product,
  orders,
  orderDetail,
  checkout,
  payment,
  orderDone,
  address,
  viewer,
}

class SairoProduct {
  final int id;
  final String title;
  final String shortName;
  final int price;
  final int mrp;
  final String offText;
  final double rating;
  final int ratingsCount;
  final String store;
  final String category;
  final Color primaryColor;
  final Color accentColor;
  final List<String> sizes;

  const SairoProduct({
    required this.id,
    required this.title,
    required this.shortName,
    required this.price,
    required this.mrp,
    required this.offText,
    required this.rating,
    required this.ratingsCount,
    required this.store,
    required this.category,
    required this.primaryColor,
    required this.accentColor,
    required this.sizes,
  });
}

const List<SairoProduct> kProducts = <SairoProduct>[
  SairoProduct(
    id: 1,
    title: 'Men Cotton Blend Solid Kurta Pyjama Set',
    shortName: 'Kurta Set',
    price: 199,
    mrp: 599,
    offText: '67% off',
    rating: 4.1,
    ratingsCount: 1824,
    store: 'Meesho',
    category: 'Kurta',
    primaryColor: Color(0xFF3B6FD8),
    accentColor: Color(0xFFDCE8FA),
    sizes: <String>['S', 'M', 'L', 'XL', 'XXL'],
  ),
  SairoProduct(
    id: 2,
    title: 'Floral Printed Georgette Peplum Top',
    shortName: 'Floral Top',
    price: 199,
    mrp: 499,
    offText: '60% off',
    rating: 4.0,
    ratingsCount: 964,
    store: 'Amazon',
    category: 'Top',
    primaryColor: Color(0xFFD65A8A),
    accentColor: Color(0xFFFCE7F0),
    sizes: <String>['XS', 'S', 'M', 'L', 'XL'],
  ),
  SairoProduct(
    id: 3,
    title: 'Slim Fit Stretchable Denim Jeans',
    shortName: 'Denim Jeans',
    price: 179,
    mrp: 549,
    offText: '67% off',
    rating: 3.9,
    ratingsCount: 2310,
    store: 'Flipkart',
    category: 'Jeans',
    primaryColor: Color(0xFF284B7A),
    accentColor: Color(0xFFE3ECF7),
    sizes: <String>['28', '30', '32', '34', '36'],
  ),
  SairoProduct(
    id: 4,
    title: 'Lightweight Mesh Casual Running Shoes',
    shortName: 'Casual Shoes',
    price: 121,
    mrp: 449,
    offText: '73% off',
    rating: 3.8,
    ratingsCount: 740,
    store: 'Meesho',
    category: 'Shoes',
    primaryColor: Color(0xFF2D2F36),
    accentColor: Color(0xFFE9EBEF),
    sizes: <String>['6', '7', '8', '9', '10'],
  ),
  SairoProduct(
    id: 5,
    title: 'Complete Festive Family Combo Pack (3 Pieces)',
    shortName: 'Combo Pack',
    price: 499,
    mrp: 1299,
    offText: '62% off',
    rating: 3.9,
    ratingsCount: 3412,
    store: 'Flipkart',
    category: 'Combo',
    primaryColor: Color(0xFF1A73E8),
    accentColor: Color(0xFFE8F0FE),
    sizes: <String>['S', 'M', 'L', 'XL'],
  ),
];

const List<List<int>> kCreditPacks = <List<int>>[
  <int>[49, 50],
  <int>[99, 100],
  <int>[199, 200],
  <int>[299, 300],
  <int>[399, 400],
  <int>[999, 1030],
];

const List<String> kPaymentMethods = <String>[
  'UPI',
  'Google Pay',
  'PhonePe',
  'Paytm',
  'Credit / Debit Card',
  'Net Banking',
  'Razorpay',
  'PayPal',
];

const List<String> kLanguages = <String>[
  'हिन्दी / Hindi',
  'English / English',
  'বাংলা / Bengali',
  'తెలుగు / Telugu',
  'मराठी / Marathi',
  'தமிழ் / Tamil',
  'ગુજરાતી / Gujarati',
  'اردو / Urdu',
  'ಕನ್ನಡ / Kannada',
  'മലയാളം / Malayalam',
  'ਪੰਜਾਬੀ / Punjabi',
  'ଓଡ଼ିଆ / Odia',
  'অসমীয়া / Assamese',
  'नेपाली / Nepali',
  'संस्कृतम् / Sanskrit',
  'سنڌي / Sindhi',
  'Español / Spanish',
  'Français / French',
  'Deutsch / German',
  'Português / Portuguese',
  'Italiano / Italian',
  'Русский / Russian',
  '日本語 / Japanese',
  '한국어 / Korean',
  '中文 / Chinese',
  'العربية / Arabic',
  'Türkçe / Turkish',
  'Tiếng Việt / Vietnamese',
  'ไทย / Thai',
  'Bahasa Indonesia / Indonesian',
  'Bahasa Melayu / Malay',
  'Polski / Polish',
  'Nederlands / Dutch',
  'Svenska / Swedish',
  'Ελληνικά / Greek',
  'Čeština / Czech',
  'Română / Romanian',
  'Magyar / Hungarian',
  'Українська / Ukrainian',
  'فارسی / Persian',
  'עברית / Hebrew',
  'Kiswahili / Swahili',
  'Filipino / Tagalog',
];

class ChatMessage {
  final String id;
  final bool isUser;
  final String text;
  final bool isOverview;
  final bool showProducts;
  final bool isMediaCard;
  final bool mediaDone;
  final List<String> steps;

  const ChatMessage({
    required this.id,
    required this.isUser,
    required this.text,
    this.isOverview = false,
    this.showProducts = false,
    this.isMediaCard = false,
    this.mediaDone = false,
    this.steps = const <String>[],
  });
}

class ContactItem {
  final String id;
  final String name;
  final String tenDigitId;
  final String lastMessage;
  final String time;
  final int unread;
  final Color color;

  const ContactItem({
    required this.id,
    required this.name,
    required this.tenDigitId,
    required this.lastMessage,
    required this.time,
    required this.unread,
    required this.color,
  });
}

const List<ContactItem> kContacts = <ContactItem>[
  ContactItem(
    id: 'c1',
    name: 'Aarav Sharma',
    tenDigitId: '8824109352',
    lastMessage: 'Bhai kurta combo link bhejna!',
    time: '10:42 AM',
    unread: 2,
    color: Color(0xFF2152D4),
  ),
  ContactItem(
    id: 'c2',
    name: 'Priya Verma',
    tenDigitId: '9104556218',
    lastMessage: 'Black hole diagram ready ho gaya?',
    time: '9:15 AM',
    unread: 0,
    color: Color(0xFF23A26D),
  ),
  ContactItem(
    id: 'c3',
    name: 'Rohan Patel',
    tenDigitId: '7402991843',
    lastMessage: 'Voice note · 0:18',
    time: 'Yesterday',
    unread: 1,
    color: Color(0xFFD97757),
  ),
  ContactItem(
    id: 'c4',
    name: 'Ananya Nair',
    tenDigitId: '6355801279',
    lastMessage: 'Thanks for sharing the QR code!',
    time: 'Mon',
    unread: 0,
    color: Color(0xFF6B5CE7),
  ),
  ContactItem(
    id: 'c5',
    name: 'Vikram Singh',
    tenDigitId: '9820114570',
    lastMessage: 'Order #SR-88412 delivered today.',
    time: 'Sun',
    unread: 0,
    color: Color(0xFF0E7A4D),
  ),
];

class OrderItem {
  final String orderId;
  final SairoProduct product;
  final String status;
  final String dateLabel;
  final String paymentMode;
  final String size;
  final bool paid;

  const OrderItem({
    required this.orderId,
    required this.product,
    required this.status,
    required this.dateLabel,
    required this.paymentMode,
    required this.size,
    required this.paid,
  });
}

// ============================================================================
// 3. APP ROOT
// ============================================================================
class SairoApp extends StatelessWidget {
  const SairoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SAIRO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: SairoColors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: SairoColors.bl,
          surface: SairoColors.white,
        ),
        fontFamily: 'Roboto',
      ),
      home: const SairoRootShell(),
    );
  }
}

// ============================================================================
// 4. STATEFUL MULTI-SCREEN SHELL
// ============================================================================
class SairoRootShell extends StatefulWidget {
  const SairoRootShell({super.key});

  @override
  State<SairoRootShell> createState() => _SairoRootShellState();
}

class _SairoRootShellState extends State<SairoRootShell>
    with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  SairoScreen _screen = SairoScreen.login;
  SairoScreen _prevScreen = SairoScreen.home;

  // Global user preferences & state
  String _language = 'English';
  int _credits = 240;
  final int _coins = 1280;
  final int _fansCount = 4820;
  String _userName = 'Aarav';
  final String _userId = '7391840265';
  bool _useOtpMode = true;
  bool _showQuickRow = true;
  bool _isMicActive = false;
  bool _isCallMuted = false;
  bool _isWishlisted = false;
  String _selectedSize = 'L';
  int _selectedVariant = 0;
  int _selectedSlide = 0;
  String _selectedPaymentMode = 'Cash on Delivery';
  String _addressType = 'Home';
  bool _otpVerified = false;
  String _viewerRatio = '1:1';
  int _viewerSwatch = 0;
  String _exportRes = '1080p';
  String _exportFps = '30 fps';
  String _exportFmt = 'MP4';

  SairoProduct _activeProduct = kProducts[4];
  ContactItem _activeContact = kContacts[0];
  late OrderItem _activeOrder;
  late List<OrderItem> _orders;

  final TextEditingController _chatCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();
  final TextEditingController _upiCtrl = TextEditingController();
  final TextEditingController _paypalCtrl = TextEditingController();
  final TextEditingController _peerCtrl = TextEditingController();
  final TextEditingController _nameEditCtrl = TextEditingController();
  final TextEditingController _callCtrl = TextEditingController();
  final TextEditingController _camCtrl = TextEditingController();
  final ScrollController _chatScroll = ScrollController();

  final List<ChatMessage> _messages = <ChatMessage>[];
  final List<String> _history = <String>[
    'ब्लैक होल क्या होता है?',
    'Festive kurta combo under ₹500',
    'How to explain gravity simply',
    'Sairo 10-digit ID share steps',
  ];
  final List<Map<String, dynamic>> _peerMessages = <Map<String, dynamic>>[
    <String, dynamic>{'me': false, 'text': 'Hey! Did you check the Sairo combo pack?', 'time': '10:39 AM'},
    <String, dynamic>{'me': true, 'text': 'Yes, ₹499 for 3 pieces is a great deal.', 'time': '10:40 AM'},
    <String, dynamic>{'me': false, 'text': 'Bhai kurta combo link bhejna!', 'time': '10:42 AM'},
  ];

  // Call overlay draggable position
  Offset _orbOffset = Offset.zero;

  // Toast
  String? _toastText;
  Timer? _toastTimer;
  Timer? _mediaTimer;

  // Animations
  late final AnimationController _pulseCtrl;
  late final AnimationController _waveCtrl;
  late final ScrollController _productMarqueeCtrl;
  Timer? _marqueeTimer;

  bool get _isHindi => _language.toLowerCase().contains('hindi') || _language.contains('हिन्दी');

  @override
  void initState() {
    super.initState();
    _nameEditCtrl.text = _userName;
    _orders = <OrderItem>[
      OrderItem(
        orderId: 'SR-88412',
        product: kProducts[4],
        status: 'Out for delivery',
        dateLabel: 'Expected today, 7:00 PM',
        paymentMode: 'Cash on Delivery',
        size: 'L',
        paid: false,
      ),
      OrderItem(
        orderId: 'SR-87904',
        product: kProducts[0],
        status: 'Delivered',
        dateLabel: 'Delivered on 12 Dec',
        paymentMode: 'UPI · Google Pay',
        size: 'M',
        paid: true,
      ),
      OrderItem(
        orderId: 'SR-87119',
        product: kProducts[2],
        status: 'Delivered',
        dateLabel: 'Delivered on 02 Dec',
        paymentMode: 'PhonePe',
        size: '32',
        paid: true,
      ),
    ];
    _activeOrder = _orders.first;

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    _waveCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();

    _productMarqueeCtrl = ScrollController();
    _marqueeTimer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      if (_productMarqueeCtrl.hasClients && _screen == SairoScreen.home) {
        final max = _productMarqueeCtrl.position.maxScrollExtent;
        if (max > 0) {
          final next = _productMarqueeCtrl.offset + 0.8;
          if (next >= max) {
            _productMarqueeCtrl.jumpTo(0);
          } else {
            _productMarqueeCtrl.jumpTo(next);
          }
        }
      }
    });
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    _mediaTimer?.cancel();
    _marqueeTimer?.cancel();
    _pulseCtrl.dispose();
    _waveCtrl.dispose();
    _productMarqueeCtrl.dispose();
    _chatCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _upiCtrl.dispose();
    _paypalCtrl.dispose();
    _peerCtrl.dispose();
    _nameEditCtrl.dispose();
    _callCtrl.dispose();
    _camCtrl.dispose();
    _chatScroll.dispose();
    super.dispose();
  }

  void _showToast(String msg) {
    _toastTimer?.cancel();
    setState(() => _toastText = msg);
    _toastTimer = Timer(const Duration(milliseconds: 2400), () {
      if (mounted) setState(() => _toastText = null);
    });
  }

  void _go(SairoScreen next) {
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
    setState(() {
      if (_screen != next) {
        _prevScreen = _screen;
        _screen = next;
      }
      _isMicActive = false;
    });
  }

  void _back() {
    setState(() {
      _screen = _prevScreen == _screen ? SairoScreen.home : _prevScreen;
      _prevScreen = SairoScreen.home;
    });
  }

  void _copy(String value, String label) {
    Clipboard.setData(ClipboardData(text: value));
    _showToast('$label copied: $value');
  }

  void _sendPrompt([String? preset]) {
    final text = (preset ?? _chatCtrl.text).trim();
    if (text.isEmpty) return;
    _chatCtrl.clear();
    final idBase = DateTime.now().millisecondsSinceEpoch.toString();

    setState(() {
      _isMicActive = false;
      _messages.add(ChatMessage(id: 'u_$idBase', isUser: true, text: text));
      if (!_history.contains(text)) {
        _history.insert(0, text);
      }
      final isBlackHole = text.toLowerCase().contains('black hole') ||
          text.contains('ब्लैक होल');
      final reply = isBlackHole || _isHindi
          ? 'ब्लैक होल अंतरिक्ष का एक ऐसा क्षेत्र है जहाँ गुरुत्वाकर्षण इतना अधिक होता है कि प्रकाश भी बाहर नहीं निकल सकता। इसकी सीमा को इवेंट होराइज़न कहते हैं।'
          : 'A Black Hole is a region in space where gravity is so strong that nothing—not even light—can escape. Its boundary is called the Event Horizon, surrounded by a glowing accretion disk.';

      _messages.add(ChatMessage(
        id: 'a_$idBase',
        isUser: false,
        text: reply,
        isOverview: true,
        showProducts: true,
        steps: const <String>[
          'Interpreted user query & language',
          'Retrieved structured science summary',
          'Matched trending products across Meesho, Amazon & Flipkart',
          'Generated visual preview card',
        ],
      ));
      _messages.add(ChatMessage(
        id: 'm_$idBase',
        isUser: false,
        text: 'Generating visual frame...',
        isMediaCard: true,
        mediaDone: false,
      ));
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_chatScroll.hasClients) {
        _chatScroll.animateTo(
          _chatScroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });

    _mediaTimer?.cancel();
    _mediaTimer = Timer(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      setState(() {
        final idx = _messages.lastIndexWhere((m) => m.isMediaCard && !m.mediaDone);
        if (idx != -1) {
          final old = _messages[idx];
          _messages[idx] = ChatMessage(
        

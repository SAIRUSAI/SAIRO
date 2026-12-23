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
            id: old.id,
            isUser: false,
            text: 'Black Hole · Accretion Disk',
            isMediaCard: true,
            mediaDone: true,
          );
        }
      });
    });
  }

  void _openLanguageSheet() {
    String query = '';
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: SairoColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            final filtered = kLanguages
                .where((l) => l.toLowerCase().contains(query.toLowerCase()))
                .toList();
            return DraggableScrollableSheet(
              initialChildSize: 0.72,
              minChildSize: 0.45,
              maxChildSize: 0.92,
              expand: false,
              builder: (_, sc) {
                return Column(
                  children: <Widget>[
                    const SizedBox(height: 10),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: SairoColors.ln,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                      child: Row(
                        children: <Widget>[
                          const Icon(Icons.translate, color: SairoColors.loginHeading),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Choose Language / भाषा चुनें',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: SairoColors.navy,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(ctx),
                            icon: const Icon(Icons.close, color: SairoColors.ink),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        onChanged: (v) => setSheetState(() => query = v),
                        decoration: InputDecoration(
                          hintText: 'Search language...',
                          prefixIcon: const Icon(Icons.search, size: 20),
                          filled: true,
                          fillColor: SairoColors.chatBg,
                          contentPadding: const EdgeInsets.symmetric(vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: SairoColors.borderLight),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: SairoColors.borderLight),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.separated(
                        controller: sc,
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) =>
                            const Divider(height: 1, color: SairoColors.borderLight),
                        itemBuilder: (_, i) {
                          final lang = filtered[i];
                          final selected = lang.toLowerCase().contains(_language.toLowerCase());
                          return ListTile(
                            title: Text(
                              lang,
                              style: TextStyle(
                                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                                color: selected ? SairoColors.bl : SairoColors.ink,
                              ),
                            ),
                            trailing: selected
                                ? const Icon(Icons.check_circle, color: SairoColors.bl)
                                : null,
                            onTap: () {
                              setState(() {
                                _language = lang.split('/').last.trim();
                              });
                              Navigator.pop(ctx);
                              _showToast('Language set to $_language');
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  void _openPlusSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: SairoColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: SairoColors.ln,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: <Widget>[
                    _sheetAction(Icons.photo_library_outlined, 'Gallery', () {
                      Navigator.pop(ctx);
                      _go(SairoScreen.files);
                    }),
                    _sheetAction(Icons.camera_alt_outlined, 'Camera', () {
                      Navigator.pop(ctx);
                      _go(SairoScreen.camera);
                    }),
                    _sheetAction(Icons.insert_drive_file_outlined, 'Files', () {
                      Navigator.pop(ctx);
                      _go(SairoScreen.files);
                    }),
                    _sheetAction(Icons.shopping_bag_outlined, 'Shop', () {
                      Navigator.pop(ctx);
                      _activeProduct = kProducts[4];
                      _go(SairoScreen.product);
                    }),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _sheetAction(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: SairoColors.userBubble,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: SairoColors.acctCardBorder),
              ),
              child: Icon(icon, color: SairoColors.bl, size: 26),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: SairoColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openThinkingSheet(List<String> steps) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: SairoColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: SairoColors.ln,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Summary',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: SairoColors.ink,
                  ),
                ),
                const SizedBox(height: 14),
                ...List<Widget>.generate(steps.length, (i) {
                  final active = i == steps.length - 1;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          margin: const EdgeInsets.only(top: 3),
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            color: active
                                ? const Color(0xFFFDF0EB)
                                : SairoColors.userBubble,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: active
                                  ? SairoColors.terracotta
                                  : SairoColors.acctCardBorder,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: active
                              ? Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: SairoColors.terracotta,
                                    shape: BoxShape.circle,
                                  ),
                                )
                              : const Text(
                                  '>_',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    color: SairoColors.bl,
                                  ),
                                ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            steps[i],
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.4,
                              color: SairoColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openPaySheet({required String title, required int amount, required int addCredits}) {
    String selected = 'UPI · Google Pay';
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: SairoColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheet) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Center(
                      child: Container(
                        width: 38,
                        height: 4,
                        decoration: BoxDecoration(
                          color: SairoColors.ln,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: <Widget>[
                        const Icon(Icons.verified_user, color: SairoColors.bl, size: 22),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: SairoColors.ink,
                            ),
                          ),
                        ),
                        Text(
                          '₹$amount',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: SairoColors.bl,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    for (final m in <String>[
                      'UPI · Google Pay',
                      'PhonePe / Paytm UPI',
                      'Credit / Debit Card',
                      'Redeem Code',
                    ])
                      InkWell(
                        onTap: () => setSheet(() => selected = m),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: selected == m ? SairoColors.sizeSelectedBg : SairoColors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected == m ? SairoColors.bl : SairoColors.ln,
                            ),
                          ),
                          child: Row(
                            children: <Widget>[
                              Icon(
                                selected == m
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_off,
                                color: selected == m ? SairoColors.bl : SairoColors.avatarIcon,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                m,
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: SairoColors.ink,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SairoColors.bl,
                          foregroundColor: SairoColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        onPressed: () {
                          setState(() => _credits += addCredits);
                          Navigator.pop(ctx);
                          _showToast('Payment successful! +$addCredits Credits added');
                        },
                        child: Text(
                          '1-Tap Buy · ₹$amount',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: SairoColors.white,
      drawer: _buildDrawer(),
      body: Stack(
        children: <Widget>[
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: KeyedSubtree(
              key: ValueKey<SairoScreen>(_screen),
              child: _buildCurrentScreen(),
            ),
          ),
          if (_toastText != null)
            Positioned(
              left: 20,
              right: 20,
              bottom: 28,
              child: IgnorePointer(
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                    decoration: BoxDecoration(
                      color: SairoColors.ink,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const <BoxShadow>[
                        BoxShadow(
                          color: Color(0x33000000),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      _toastText!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: SairoColors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_screen) {
      case SairoScreen.login:
        return _buildLoginScreen();
      case SairoScreen.home:
        return _buildHomeScreen();
      case SairoScreen.call:
        return _buildCallScreen();
      case SairoScreen.camera:
        return _buildCameraScreen();
      case SairoScreen.account:
        return _buildAccountScreen();
      case SairoScreen.contacts:
        return _buildContactsScreen();
      case SairoScreen.peerChat:
        return _buildPeerChatScreen();
      case SairoScreen.editProfile:
        return _buildEditProfileScreen();
      case SairoScreen.plus:
        return _buildPlusScreen();
      case SairoScreen.credits:
        return _buildCreditsScreen();
      case SairoScreen.files:
        return _buildFilesScreen();
      case SairoScreen.product:
        return _buildProductScreen();
      case SairoScreen.orders:
        return _buildOrdersScreen();
      case SairoScreen.orderDetail:
        return _buildOrderDetailScreen();
      case SairoScreen.checkout:
        return _buildCheckoutScreen();
      case SairoScreen.payment:
        return _buildPaymentScreen();
      case SairoScreen.orderDone:
        return _buildOrderDoneScreen();
      case SairoScreen.address:
        return _buildAddressScreen();
      case SairoScreen.viewer:
        return _buildViewerScreen();
    }
  }

  // --------------------------------------------------------------------------
  // SIDE DRAWER (with History, Credits, New Chat & Screen Quick-Jump)
  // --------------------------------------------------------------------------
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: SairoColors.white,
      width: 296,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 14, 12),
              child: Row(
                children: <Widget>[
                  SizedBox(
                    width: 34,
                    height: 34,
                    child: CustomPaint(painter: SairoLogoPainter()),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'SAIRO',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      color: SairoColors.navy,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      setState(() => _messages.clear());
                      _go(SairoScreen.home);
                    },
                    icon: const Icon(Icons.edit_square, color: SairoColors.ink, size: 22),
                    tooltip: 'New chat',
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: SairoColors.ln),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
              child: InkWell(
                onTap: () => _go(SairoScreen.credits),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: <Color>[SairoColors.plusCardTop, SairoColors.plusCardBot],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: SairoColors.plusBorder),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Icon(Icons.bolt, color: SairoColors.bl, size: 22),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'SAIRO Credits',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: SairoColors.navy,
                          ),
                        ),
                      ),
                      Text(
                        '$_credits',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: SairoColors.bl,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.fromLTRB(8, 10, 8, 6),
                    child: Text(
                      'आज की खोज',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: SairoColors.avatarIcon,
                      ),
                    ),
                  ),
                  ..._history.map(
                    (h) => ListTile(
                      dense: true,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      leading: const Icon(Icons.chat_bubble_outline, size: 17, color: SairoColors.ink),
                      title: Text(
                        h,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, color: SairoColors.ink),
                      ),
                      onTap: () {
                        _go(SairoScreen.home);
                        _sendPrompt(h);
                      },
                    ),
                  ),
                  const Divider(height: 22, color: SairoColors.borderLight),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(8, 2, 8, 6),
                    child: Text(
                      'All Pages',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: SairoColors.avatarIcon,
                      ),
                    ),
                  ),
                  _drawerNav(Icons.login, 'Login Screen', SairoScreen.login),
                  _drawerNav(Icons.home_outlined, 'Home / Chat', SairoScreen.home),
                  _drawerNav(Icons.call_outlined, 'Voice Call Overlay', SairoScreen.call),
                  _drawerNav(Icons.camera_alt_outlined, 'Camera Overlay', SairoScreen.camera),
                  _drawerNav(Icons.person_outline, 'Account & Coins', SairoScreen.account),
                  _drawerNav(Icons.people_outline, 'Sairo Contacts', SairoScreen.contacts),
                  _drawerNav(Icons.workspace_premium_outlined, 'Get Plus', SairoScreen.plus),
                  _drawerNav(Icons.folder_outlined, 'My Files', SairoScreen.files),
                  _drawerNav(Icons.checkroom_outlined, 'Product Detail', SairoScreen.product),
                  _drawerNav(Icons.receipt_long_outlined, 'My Orders', SairoScreen.orders),
                  _drawerNav(Icons.location_on_outlined, 'Delivery Address', SairoScreen.address),
                  _drawerNav(Icons.fullscreen, 'Media Viewer', SairoScreen.viewer),
                ],
              ),
            ),
            const Divider(height: 1, color: SairoColors.ln),
            ListTile(
              leading: CircleAvatar(
                radius: 17,
                backgroundColor: SairoColors.acctCardBg,
                child: Text(
                  _userName.isNotEmpty ? _userName[0].toUpperCase() : 'S',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: SairoColors.sairoBlue,
                  ),
                ),
              ),
              title: Text(
                _userName,
                style: const TextStyle(fontWeight: FontWeight.w700, color: SairoColors.navy),
              ),
              subtitle: Text('ID: $_userId', style: const TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _go(SairoScreen.account),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerNav(IconData icon, String label, SairoScreen target) {
    final active = _screen == target;
    return ListTile(
      dense: true,
      selected: active,
      selectedTileColor: SairoColors.userBubble,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      leading: Icon(icon, size: 19, color: active ? SairoColors.bl : SairoColors.ink),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 13.5,
          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          color: active ? SairoColors.bl : SairoColors.ink,
        ),
      ),
      onTap: () => _go(target),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 1: LOGIN SCREEN (.lgn)
  // --------------------------------------------------------------------------
  Widget _buildLoginScreen() {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.16),
          radius: 0.95,
          colors: <Color>[SairoColors.white, SairoColors.loginGlow],
          stops: <double>[0.38, 1.0],
        ),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 155,
            child: CustomPaint(painter: LoginSkyTopPainter()),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 130,
            child: CustomPaint(painter: LoginSkyBottomPainter()),
          ),
          SafeArea(
            child: Column(
              children: <Widget>[
                // Top action row: Close X, App Download, Language pill
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: Row(
                    children: <Widget>[
                      InkWell(
                        onTap: () => _go(SairoScreen.home),
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: const Color(0xE6FFFFFF),
                            shape: BoxShape.circle,
                            border: Border.all(color: SairoColors.loginBorder, width: 1.5),
                          ),
                          child: const Icon(Icons.close, color: SairoColors.loginHeading, size: 20),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: InkWell(
                            onTap: () => _showToast('SAIRO App Download started'),
                            borderRadius: BorderRadius.circular(22),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                              decoration: BoxDecoration(
                                color: const Color(0xE6FFFFFF),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(color: SairoColors.loginBorder, width: 1.4),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Icon(Icons.download_rounded, size: 17, color: SairoColors.loginHeading),
                                  SizedBox(width: 5),
                                  Text(
                                    'App Download',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: SairoColors.loginHeading,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: _openLanguageSheet,
                        borderRadius: BorderRadius.circular(26),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xE6FFFFFF),
                            borderRadius: BorderRadius.circular(26),
                            border: Border.all(color: SairoColors.loginHeading, width: 2),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              const Icon(Icons.translate, size: 19, color: SairoColors.loginHeading),
                              const SizedBox(width: 6),
                              Text(
                                _language.length > 8 ? _language.substring(0, 8) : _language,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: SairoColors.loginHeading,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: Column(
                          children: <Widget>[
                            const SizedBox(height: 16),
                            SizedBox(
                              width: 82,
                              height: 82,
                              child: CustomPaint(painter: SairoLogoPainter()),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'SAIRO',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.8,
                                color: SairoColors.loginHeading,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isHindi
                                  ? 'अपने खाते में लॉग इन करें'
                                  : 'Sign in to continue to your account',
                              style: const TextStyle(
                                fontSize: 14.5,
                                color: SairoColors.loginLink,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 28),
                            // Email field
                            TextField(
                              controller: _emailCtrl,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                hintText: _isHindi ? 'ईमेल पता' : 'Email Address',
                                prefixIcon: const Icon(Icons.mail_outline, color: SairoColors.loginHeading),
                                filled: true,
                                fillColor: const Color(0xF0FFFFFF),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: const BorderSide(color: SairoColors.loginBorder, width: 1.5),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: const BorderSide(color: SairoColors.loginBorder, width: 1.5),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: const BorderSide(color: SairoColors.loginAccent, width: 2),
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            // OTP / Password toggle
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                _loginModeChip('OTP', _useOtpMode, () {
                                  setState(() => _useOtpMode = true);
                                }),
                                const SizedBox(width: 10),
                                _loginModeChip('Password', !_useOtpMode, () {
                                  setState(() => _useOtpMode = false);
                                }),
                              ],
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _passCtrl,
                              obscureText: !_useOtpMode,
                              keyboardType: _useOtpMode ? TextInputType.number : TextInputType.text,
                              decoration: InputDecoration(
                                hintText: _useOtpMode
                                    ? (_isHindi ? '6 अंकों का OTP' : '6-digit OTP')
                                    : (_isHindi ? 'पासवर्ड' : 'Password'),
                                prefixIcon: Icon(
                                  _useOtpMode ? Icons.pin_outlined : Icons.lock_outline,
                                  color: SairoColors.loginHeading,
                                ),
                                suffixIcon: _useOtpMode
                                    ? TextButton(
                                        onPressed: () {
                                          _passCtrl.text = '482910';
                                          _showToast('Test OTP sent: 482910');
                                        },
                                        child: const Text(
                                          'Send OTP',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            color: SairoColors.loginAccent,
                                          ),
                                        ),
                                      )
                                    : null,
                                filled: true,
                                fillColor: const Color(0xF0FFFFFF),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: const BorderSide(color: SairoColors.loginBorder, width: 1.5),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: const BorderSide(color: SairoColors.loginBorder, width: 1.5),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(40),
                                  borderSide: const BorderSide(color: SairoColors.loginAccent, width: 2),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Gradient Log In Button
                            Container(
                              width: double.infinity,
                              height: 54,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: <Color>[SairoColors.loginBtnTop, SairoColors.loginBtnBot],
                                ),
                                borderRadius: BorderRadius.circular(40),
                                boxShadow: const <BoxShadow>[
                                  BoxShadow(
                                    color: SairoColors.loginShadow,
                                    blurRadius: 18,
                                    offset: Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(40),
                                  onTap: () {
                                    _go(SairoScreen.home);
                                    _showToast(
                                      _emailCtrl.text.trim().isNotEmpty
                                          ? 'Signed in as ${_emailCtrl.text.trim()}'
                                          : 'Welcome to SAIRO!',
                                    );
                                  },
                                  child: Center(
                                    child: Text(
                                      _isHindi ? 'लॉग इन करें' : 'Log In',
                                      style: const TextStyle(
                                        color: SairoColors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: () => _showToast('Password reset link sent'),
                              child: const Text(
                                'Forgot Password?',
                                style: TextStyle(
                                  color: SairoColors.loginLink,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: <Widget>[
                                const Expanded(child: Divider(color: SairoColors.loginDivider)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: Text(
                                    'Or sign in with',
                                    style: TextStyle(
                                      color: SairoColors.loginLink.withAlpha(220),
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                const Expanded(child: Divider(color: SairoColors.loginDivider)),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: <Widget>[
                                Expanded(
                                  child: _socialLoginBtn(
                                    painter: GoogleLogoPainter(),
                                    label: 'Google',
                                    onTap: () {
                                      _go(SairoScreen.home);
                                      _showToast('Signed in with Google');
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _socialLoginBtn(
                                    painter: MicrosoftLogoPainter(),
                                    label: 'Microsoft',
                                    onTap: () {
                                      _go(SairoScreen.home);
                                      _showToast('Signed in with Microsoft');
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                const Text(
                                  "Don't have an account? ",
                                  style: TextStyle(color: SairoColors.loginLink, fontSize: 14),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    _go(SairoScreen.home);
                                    _showToast('Account created!');
                                  },
                                  child: const Text(
                                    'Sign Up',
                                    style: TextStyle(
                                      color: SairoColors.loginAccent,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 36),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _loginModeChip(String label, bool active, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: active ? SairoColors.loginHeading : const Color(0xCCFFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: SairoColors.loginBorder),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: active ? SairoColors.white : SairoColors.loginHeading,
          ),
        ),
      ),
    );
  }

  Widget _socialLoginBtn({
    required CustomPainter painter,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xF0FFFFFF),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: SairoColors.loginBorder, width: 1.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(width: 20, height: 20, child: CustomPaint(painter: painter)),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: SairoColors.loginHeading,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 2: HOME / CHAT / VOICE / QUICK-ACTION BAR
  // --------------------------------------------------------------------------
  Widget _buildHomeScreen() {
    final isEmpty = _messages.isEmpty;
    return SafeArea(
      child: Column(
        children: <Widget>[
          // Top Header
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 12, 4),
            child: Row(
              children: <Widget>[
                IconButton(
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                  icon: const Icon(Icons.menu_rounded, size: 28, color: SairoColors.ink),
                ),
                const SizedBox(width: 2),
                SizedBox(
                  width: 28,
                  height: 28,
                  child: CustomPaint(painter: SairoLogoPainter()),
                ),
                const SizedBox(width: 8),
                const Text(
                  'SAIRO',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: SairoColors.ink,
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Toggle quick actions',
                  onPressed: () => setState(() => _showQuickRow = !_showQuickRow),
                  icon: Icon(
                    _showQuickRow ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    color: SairoColors.ink,
                  ),
                ),
                InkWell(
                  onTap: () => _go(SairoScreen.plus),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: SairoColors.userBubble,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: SairoColors.acctCardBorder),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(Icons.auto_awesome, size: 15, color: SairoColors.bl),
                        SizedBox(width: 4),
                        Text(
                          'Plus',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: SairoColors.bl,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Main Content Area
          Expanded(
            child: isEmpty ? _buildEmptyHome() : _buildChatList(),
          ),

          // Quick-Action Row (.xrow)
          if (_showQuickRow)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 6),
              child: Row(
                children: <Widget>[
                  _quickAction(
                    icon: Icons.workspace_premium,
                    label: 'Get Plus',
                    color: SairoColors.ink,
                    onTap: () => _go(SairoScreen.plus),
                  ),
                  const SizedBox(width: 8),
                  _quickAction(
                    icon: Icons.folder_copy_outlined,
                    label: 'फ़ाइलें',
                    color: SairoColors.ink,
                    onTap: () => _go(SairoScreen.files),
                  ),
                  const SizedBox(width: 8),
                  _quickAction(
                    icon: Icons.call,
                    label: 'कॉल',
                    color: SairoColors.bl,
                    onTap: () => _go(SairoScreen.contacts),
                  ),
                  const SizedBox(width: 8),
                  _quickAction(
                    icon: Icons.account_circle,
                    label: 'प्रोफ़ाइल',
                    color: SairoColors.navy,
                    onTap: () => _go(SairoScreen.account),
                  ),
                ],
              ),
            ),

          // Bottom Composer Bar
          _buildComposerBar(),
        ],
      ),
    );
  }

  Widget _buildEmptyHome() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              width: 72,
              height: 72,
              child: CustomPaint(painter: SairoLogoPainter()),
            ),
            const SizedBox(height: 16),
            Text(
              _isHindi ? 'आज मैं आपकी क्या मदद करूँ?' : 'How can I help you today?',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w700,
                color: SairoColors.ink,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: <Widget>[
                _suggestionChip('ब्लैक होल क्या होता है?'),
                _suggestionChip('Explain Black Hole'),
                _suggestionChip('Festive Kurta Combo'),
              ],
            ),
            const SizedBox(height: 18),
            // Mini featured product strip
            InkWell(
              onTap: () {
                _activeProduct = kProducts[4];
                _go(SairoScreen.product);
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: SairoColors.userBubble,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: SairoColors.acctCardBorder),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: SairoColors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: CustomPaint(
                        painter: OutfitIllustrationPainter(kProducts[4]),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Festive Combo Pack · ₹499',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: SairoColors.navy,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'MRP ₹1,299 · 62% off · View Product',
                          style: TextStyle(fontSize: 12, color: SairoColors.sairoBlue),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.chevron_right, color: SairoColors.bl),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _suggestionChip(String text) {
    return ActionChip(
      backgroundColor: SairoColors.white,
      side: const BorderSide(color: SairoColors.ln),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      label: Text(
        text,
        style: const TextStyle(fontSize: 13, color: SairoColors.ink, fontWeight: FontWeight.w500),
      ),
      onPressed: () => _sendPrompt(text),
    );
  }

  Widget _quickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F8FB),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: SairoColors.borderLight),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, size: 20, color: color),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatList() {
    return ListView.builder(
      controller: _chatScroll,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      itemCount: _messages.length,
      itemBuilder: (_, i) {
        final msg = _messages[i];
        if (msg.isUser) {
          return Align(
            alignment: Alignment.centerRight,
            child: Container(
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.84),
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: SairoColors.userBubble,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                msg.text,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: SairoColors.ink,
                ),
              ),
            ),
          );
        }

        if (msg.isMediaCard) {
          return _buildMediaCard(msg);
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (msg.steps.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => _openThinkingSheet(msg.steps),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F7F5),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: SairoColors.ln),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(Icons.auto_awesome, size: 14, color: SairoColors.terracotta),
                          SizedBox(width: 6),
                          Text(
                            'Thought for 2s · Steps',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: SairoColors.ink,
                            ),
                          ),
                          Icon(Icons.chevron_right, size: 16, color: SairoColors.ink),
                        ],
                      ),
                    ),
                  ),
                ),
              if (msg.isOverview) ...<Widget>[
                const Row(
                  children: <Widget>[
                    Icon(Icons.auto_awesome, size: 17, color: SairoColors.bl),
                    SizedBox(width: 6),
                    Text(
                      'AI Overview',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: SairoColors.ink,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.55,
                      color: SairoColors.ink,
                    ),
                    children: <InlineSpan>[
                      TextSpan(text: msg.text),
                      const TextSpan(text: '  '),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                          decoration: BoxDecoration(
                            color: SairoColors.markHighlight,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Event Horizon',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: SairoColors.navy,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ] else
                Text(
                  msg.text,
                  style: const TextStyle(fontSize: 15, height: 1.5, color: SairoColors.ink),
                ),
              if (msg.showProducts) ...<Widget>[
                const SizedBox(height: 14),
                SizedBox(
                  height: 128,
                  child: ListView.builder(
                    controller: _productMarqueeCtrl,
                    scrollDirection: Axis.horizontal,
                    itemCount: kProducts.length * 2,
                    itemBuilder: (_, idx) {
                      final p = kProducts[idx % kProducts.length];
                      return InkWell(
                        onTap: () {
                          setState(() {
                            _activeProduct = p;
                            _selectedSize = p.sizes.first;
                          });
                          _go(SairoScreen.product);
                        },
                        child: Container(
                          width: 96,
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: SairoColors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: SairoColors.ln),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color(0x11000000),
                                blurRadius: 4,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            children: <Widget>[
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: p.accentColor,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: CustomPaint(painter: OutfitIllustrationPainter(p)),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                p.shortName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: SairoColors.ink,
                                ),
                              ),
                              Text(
                                '₹${p.price} · ${p.store}',
                                style: const TextStyle(fontSize: 9.5, color: Color(0xFF555555)),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    IconButton(
                      onPressed: () => _copy(msg.text, 'Answer'),
                      icon: const Icon(Icons.copy_rounded, size: 19, color: SairoColors.ink),
                    ),
                    IconButton(
                      onPressed: () => _showToast('Liked this answer'),
                      icon: const Icon(Icons.favorite_border, size: 19, color: SairoColors.ink),
                    ),
                    IconButton(
                      onPressed: () => _showToast('Feedback recorded'),
                      icon: const Icon(Icons.thumb_down_off_alt, size: 19, color: SairoColors.ink),
                    ),
                    IconButton(
                      onPressed: () => _showToast('Shared reply'),
                      icon: const Icon(Icons.share_outlined, size: 19, color: SairoColors.ink),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildMediaCard(ChatMessage msg) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: 246,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: SairoColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: SairoColors.ln),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: <Widget>[
            InkWell(
              onTap: msg.mediaDone ? () => _go(SairoScreen.viewer) : null,
              child: SizedBox(
                height: 184,
                width: double.infinity,
                child: msg.mediaDone
                    ? CustomPaint(painter: BlackHolePainter())
                    : Container(
                        color: SairoColors.white,
                        alignment: Alignment.center,
                        child: AnimatedBuilder(
                          animation: _waveCtrl,
                          builder: (_, __) => SizedBox(
                            width: 140,
                            height: 140,
                            child: CustomPaint(
                              painter: DotWavePainter(progress: _waveCtrl.value),
                            ),
                          ),
                        ),
                      ),
              ),
            ),
            if (msg.mediaDone)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    IconButton(
                      onPressed: () => _go(SairoScreen.viewer),
                      icon: const Icon(Icons.open_in_full, size: 18, color: SairoColors.ink),
                    ),
                    IconButton(
                      onPressed: () => _showToast('Saved to My Files'),
                      icon: const Icon(Icons.download_rounded, size: 20, color: SairoColors.ink),
                    ),
                    IconButton(
                      onPressed: () => _showToast('Share link copied'),
                      icon: const Icon(Icons.share_outlined, size: 19, color: SairoColors.ink),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildComposerBar() {
    final hasText = _chatCtrl.text.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: SairoColors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: SairoColors.ln),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x26000000),
                    blurRadius: 6,
                    offset: Offset(0, 1),
                  ),
                ],
              ),
              child: _isMicActive
                  ? Row(
                      children: <Widget>[
                        IconButton(
                          onPressed: () => setState(() => _isMicActive = false),
                          icon: const Icon(Icons.stop_circle_outlined, color: SairoColors.logoutRed),
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 30,
                            child: AnimatedBuilder(
                              animation: _waveCtrl,
                              builder: (_, __) => Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: List<Widget>.generate(14, (i) {
                                  final h = 6 +
                                      18 *
                                          (0.5 +
                                              0.5 *
                                                  math.sin(_waveCtrl.value * 2 * math.pi + i * 0.7));
                                  return Container(
                                    width: 3,
                                    height: h,
                                    decoration: BoxDecoration(
                                      color: SairoColors.bl,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                        ),
                        _gradientSendButton(
                          icon: Icons.arrow_upward_rounded,
                          onTap: () => _sendPrompt('ब्लैक होल क्या होता है?'),
                        ),
                      ],
                    )
                  : Row(
                      children: <Widget>[
                        IconButton(
                          onPressed: _openPlusSheet,
                          icon: const Icon(Icons.add_rounded, size: 26, color: SairoColors.ink),
                        ),
                        Expanded(
                          child: TextField(
                            controller: _chatCtrl,
                            onChanged: (_) => setState(() {}),
                            onSubmitted: (_) => _sendPrompt(),
                            decoration: InputDecoration(
                              hintText: _isHindi ? 'खोजें या पूछें...' : 'Searching...',
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => _isMicActive = true),
                          icon: const Icon(Icons.mic_none_rounded, size: 24, color: SairoColors.ink),
                        ),
                        if (hasText)
                          _gradientSendButton(
                            icon: Icons.arrow_upward_rounded,
                            onTap: _sendPrompt,
                          )
                        else
                          InkWell(
                            onTap: () => _go(SairoScreen.call),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              width: 38,
                              height: 38,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: <Color>[
                                    SairoColors.btnTop,
                                    SairoColors.btnMid,
                                    SairoColors.btnBot,
                                  ],
                                ),
                              ),
                              child: const Icon(
                                Icons.graphic_eq_rounded,
                                color: SairoColors.white,
                                size: 20,
                              ),
                            ),
                          ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gradientSendButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[SairoColors.btnTop, SairoColors.btnMid, SairoColors.btnBot],
          ),
        ),
        child: Icon(icon, color: SairoColors.white, size: 20),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 3: VOICE CALL / TALK OVERLAY (#call)
  // --------------------------------------------------------------------------
  Widget _buildCallScreen() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[Color(0xFFEEF4FF), SairoColors.white],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              child: Row(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: SairoColors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: SairoColors.acctCardBorder),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(Icons.graphic_eq, size: 16, color: SairoColors.bl),
                        SizedBox(width: 6),
                        Text(
                          'Live Voice · Listening',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: SairoColors.navy,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => _go(SairoScreen.home),
                    icon: const Icon(Icons.close, color: SairoColors.ink),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  Positioned(
                    top: 32,
                    left: 20,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xCCFFFFFF),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: SairoColors.borderLight),
                      ),
                      child: const Text(
                        '“Namaste! Main SAIRO hoon. Aap kisi bhi vishay par pooch sakte hain ya koi product dhoondh sakte hain.”',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14.5,
                          height: 1.5,
                          color: SairoColors.navy,
                        ),
                      ),
                    ),
                  ),
                  Transform.translate(
                    offset: _orbOffset,
                    child: GestureDetector(
                      onPanUpdate: (d) => setState(() => _orbOffset += d.delta),
                      child: AnimatedBuilder(
                        animation: _pulseCtrl,
                        builder: (_, __) {
                          final scale = 0.94 + (_pulseCtrl.value * 0.14);
                          return Transform.scale(
                            scale: scale,
                            child: Container(
                              width: 164,
                              height: 164,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const RadialGradient(
                                  colors: <Color>[
                                    SairoColors.white,
                                    Color(0xFFCFE2FF),
                                    Color(0xFF5A9BFF),
                                  ],
                                ),
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                    color: SairoColors.bl.withAlpha(70),
                                    blurRadius: 34,
                                    spreadRadius: 8,
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(34),
                              child: CustomPaint(painter: SairoLogoPainter()),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: SairoColors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: SairoColors.ln),
                      ),
                      child: TextField(
                        controller: _callCtrl,
                        decoration: const InputDecoration(
                          hintText: 'Type during call...',
                          border: InputBorder.none,
                        ),
                        onSubmitted: (v) {
                          if (v.trim().isNotEmpty) {
                            _callCtrl.clear();
                            _showToast('Spoken: $v');
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _roundControl(
                    Icons.videocam_outlined,
                    SairoColors.white,
                    SairoColors.ink,
                    () => _go(SairoScreen.camera),
                  ),
                  const SizedBox(width: 8),
                  _roundControl(
                    _isCallMuted ? Icons.mic_off : Icons.mic,
                    _isCallMuted ? SairoColors.ink : SairoColors.userBubble,
                    _isCallMuted ? SairoColors.white : SairoColors.bl,
                    () => setState(() => _isCallMuted = !_isCallMuted),
                  ),
                  const SizedBox(width: 8),
                  _roundControl(
                    Icons.call_end,
                    SairoColors.logoutRed,
                    SairoColors.white,
                    () => _go(SairoScreen.home),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundControl(IconData icon, Color bg, Color fg, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(26),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          border: bg == SairoColors.white ? Border.all(color: SairoColors.ln) : null,
        ),
        child: Icon(icon, color: fg, size: 22),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 4: CAMERA OVERLAY (.cam)
  // --------------------------------------------------------------------------
  Widget _buildCameraScreen() {
    return Container(
      color: const Color(0xFF101319),
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0x33FFFFFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'SAIRO Lens · Point at anything',
                      style: TextStyle(color: SairoColors.white, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const Spacer(),
                  _roundControl(
                    Icons.close,
                    const Color(0x33FFFFFF),
                    SairoColors.white,
                    () => _go(SairoScreen.home),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 240,
                      height: 240,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: const Color(0xAAFFFFFF), width: 2),
                        color: const Color(0x18FFFFFF),
                      ),
                      child: const Center(
                        child: Icon(Icons.center_focus_strong, color: Color(0xCCFFFFFF), size: 68),
                      ),
                    ),
                    const SizedBox(height: 20),
                    AnimatedBuilder(
                      animation: _pulseCtrl,
                      builder: (_, __) => Transform.translate(
                        offset: Offset(0, -6 * _pulseCtrl.value),
                        child: SizedBox(
                          width: 38,
                          height: 38,
                          child: CustomPaint(painter: SairoLogoPainter()),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              child: Row(
                children: <Widget>[
                  _roundControl(Icons.add, const Color(0x33FFFFFF), SairoColors.white, _openPlusSheet),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: const Color(0x28FFFFFF),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: const Color(0x44FFFFFF)),
                      ),
                      child: TextField(
                        controller: _camCtrl,
                        style: const TextStyle(color: SairoColors.white),
                        decoration: const InputDecoration(
                          hintText: 'Ask about this view...',
                          hintStyle: TextStyle(color: Color(0xAAFFFFFF)),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _roundControl(
                    Icons.camera,
                    SairoColors.bl,
                    SairoColors.white,
                    () {
                      _showToast('Frame captured & analyzed');
                      _go(SairoScreen.home);
                      _sendPrompt('Analyze captured outfit image');
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 5: ACCOUNT / PROFILE / COINS / QR / ID / WITHDRAW / SOCIAL (pfScr)
  // --------------------------------------------------------------------------
  Widget _buildAccountScreen() {
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.navy),
          onPressed: () => _go(SairoScreen.home),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.w700, color: SairoColors.navy),
        ),
        actions: <Widget>[
          TextButton.icon(
            onPressed: _openLanguageSheet,
            icon: const Icon(Icons.translate, size: 18, color: SairoColors.sairoBlue),
            label: Text(
              _language,
              style: const TextStyle(color: SairoColors.sairoBlue, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: <Widget>[
          // 10-Digit ID Card
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            decoration: BoxDecoration(
              color: SairoColors.idCardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SairoColors.idCardBorder),
            ),
            child: Column(
              children: <Widget>[
                const Text(
                  'My 10-Digit SAIRO ID',
                  style: TextStyle(fontSize: 14, color: SairoColors.navy),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      _userId,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                        color: SairoColors.navy,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => _copy(_userId, 'SAIRO ID'),
                      icon: const Icon(Icons.copy_rounded, color: SairoColors.sairoBlue),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // My Fans & Coins Row
          Row(
            children: <Widget>[
              Expanded(
                child: _acctCard(
                  title: 'My Fans',
                  value: '$_fansCount',
                  subtitle: '+124 this week',
                  icon: Icons.groups_rounded,
                  iconColor: SairoColors.acctPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: SairoColors.acctCardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: SairoColors.acctCardBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: SairoColors.coinBorder, width: 2),
                              gradient: const RadialGradient(
                                colors: <Color>[SairoColors.coinLight, SairoColors.coinDark],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'S',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                                color: SairoColors.coinText,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Coins',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: SairoColors.navy,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '$_coins',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: SairoColors.navy,
                        ),
                      ),
                      Text(
                        '≈ ₹${(_coins / 10).toStringAsFixed(0)} value',
                        style: const TextStyle(fontSize: 12, color: SairoColors.coinText),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // QR Share Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: SairoColors.acctCardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SairoColors.acctCardBorder),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 96,
                  height: 96,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: SairoColors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: CustomPaint(painter: QrMatrixPainter(seed: 1042)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'My Share QR',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: SairoColors.navy,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Scan to add me on SAIRO & earn bonus coins.',
                        style: TextStyle(fontSize: 12.5, color: SairoColors.socialInk),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SairoColors.acctPrimary,
                          foregroundColor: SairoColors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        ),
                        onPressed: () => _copy('https://sairo.app/u/$_userId', 'Share link'),
                        icon: const Icon(Icons.copy, size: 16),
                        label: const Text('Copy Link', style: TextStyle(fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Withdraw Section (UPI & PayPal)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: SairoColors.acctCardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: SairoColors.acctCardBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Withdraw Earnings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: SairoColors.navy,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _upiCtrl,
                  decoration: InputDecoration(
                    hintText: 'Enter UPI ID (e.g. name@upi)',
                    filled: true,
                    fillColor: SairoColors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: SairoColors.acctCardBorder),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _paypalCtrl,
                  decoration: InputDecoration(
                    hintText: 'Enter PayPal Email',
                    filled: true,
                    fillColor: SairoColors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: SairoColors.acctCardBorder),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SairoColors.acctPrimary,
                      foregroundColor: SairoColors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      final upi = _upiCtrl.text.trim();
                      final pp = _paypalCtrl.text.trim();
                      if (upi.isEmpty && pp.isEmpty) {
                        _showToast('Please enter a UPI ID or PayPal email');
                      } else {
                        _showToast('Withdrawal request submitted!');
                      }
                    },
                    child: const Text('Withdraw Now', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Social Cards
          for (final s in <List<String>>[
            <String>['YouTube', 'Connect channel'],
            <String>['Instagram', 'Link creator profile'],
            <String>['Facebook', 'Sync audience page'],
            <String>['TikTok', 'Verify handle'],
          ])
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: SairoColors.socialBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: SairoColors.socialBorder),
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          s[0],
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: SairoColors.socialInk,
                          ),
                        ),
                        Text(
                          s[1],
                          style: const TextStyle(fontSize: 12, color: SairoColors.loginLink),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SairoColors.socialBtn,
                      foregroundColor: SairoColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => _showToast('${s[0]} connected'),
                    child: const Text('Connect'),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),

          // Edit Profile & Orders shortcuts
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _go(SairoScreen.editProfile),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit Profile'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _go(SairoScreen.orders),
                  icon: const Icon(Icons.shopping_bag_outlined, size: 18),
                  label: const Text('My Orders'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Log Out Button
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: SairoColors.logoutRed,
              side: const BorderSide(color: SairoColors.logoutRed, width: 1.5),
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              _go(SairoScreen.login);
              _showToast('Logged out successfully');
            },
            icon: const Icon(Icons.logout),
            label: const Text('Log Out', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _acctCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: SairoColors.acctCardBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: SairoColors.acctCardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 22, color: iconColor),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: SairoColors.navy,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: SairoColors.navy,
            ),
          ),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: SairoColors.sairoBlue)),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 6: SAIRO CONTACTS LIST (sxCl)
  // --------------------------------------------------------------------------
  Widget _buildContactsScreen() {
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.sairoBlue),
          onPressed: () => _go(SairoScreen.home),
        ),
        title: const Text(
          'SAIRO',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: SairoColors.sairoBlue,
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.qr_code, color: SairoColors.sairoBlue),
            onPressed: () => _go(SairoScreen.account),
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: SairoColors.sairoBlue),
            onPressed: () => _go(SairoScreen.editProfile),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          const Divider(height: 1, color: SairoColors.borderLight),
          Container(
            margin: const EdgeInsets.all(14),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: SairoColors.idCardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: SairoColors.idCardBorder),
            ),
            child: Row(
              children: <Widget>[
                const Text(
                  'My ID: ',
                  style: TextStyle(fontSize: 14, color: SairoColors.navy),
                ),
                Expanded(
                  child: Text(
                    _userId,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: SairoColors.navy,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => _copy(_userId, 'ID'),
                  icon: const Icon(Icons.copy, size: 19, color: SairoColors.sairoBlue),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: kContacts.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, indent: 72, color: SairoColors.borderLight),
              itemBuilder: (_, i) {
                final c = kContacts[i];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  leading: CircleAvatar(
                    radius: 23,
                    backgroundColor: SairoColors.avatarBg,
                    child: Text(
                      c.name[0],
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        color: c.color,
                      ),
                    ),
                  ),
                  title: Text(
                    c.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: SairoColors.navy,
                    ),
                  ),
                  subtitle: Text(
                    c.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13),
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        c.time,
                        style: const TextStyle(fontSize: 11.5, color: SairoColors.avatarIcon),
                      ),
                      if (c.unread > 0) ...<Widget>[
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: SairoColors.sairoBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${c.unread}',
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: SairoColors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  onTap: () {
                    setState(() => _activeContact = c);
                    _go(SairoScreen.peerChat);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 7: PEER CHAT (sxCh)
  // --------------------------------------------------------------------------
  Widget _buildPeerChatScreen() {
    return Scaffold(
      backgroundColor: SairoColors.chatBg,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.sairoBlue),
          onPressed: () => _go(SairoScreen.contacts),
        ),
        title: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 17,
              backgroundColor: SairoColors.avatarBg,
              child: Text(
                _activeContact.name[0],
                style: TextStyle(fontWeight: FontWeight.w800, color: _activeContact.color),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    _activeContact.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: SairoColors.navy,
                    ),
                  ),
                  Text(
                    'ID: ${_activeContact.tenDigitId}',
                    style: const TextStyle(fontSize: 11.5, color: SairoColors.avatarIcon),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.call, color: SairoColors.sairoBlue),
            onPressed: () => _go(SairoScreen.call),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: _peerMessages.length,
              itemBuilder: (_, i) {
                final m = _peerMessages[i];
                final me = m['me'] == true;
                return Align(
                  alignment: me ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    constraints: const BoxConstraints(maxWidth: 270),
                    decoration: BoxDecoration(
                      color: me ? SairoColors.sairoBlue : SairoColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: me ? null : Border.all(color: SairoColors.borderLight),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          me ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          m['text'] as String,
                          style: TextStyle(
                            fontSize: 14.5,
                            color: me ? SairoColors.white : SairoColors.navy,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          m['time'] as String,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: me ? const Color(0xCCFFFFFF) : SairoColors.avatarIcon,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            color: SairoColors.white,
            child: SafeArea(
              top: false,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _peerCtrl,
                      decoration: InputDecoration(
                        hintText: 'Message ${_activeContact.name}...',
                        filled: true,
                        fillColor: SairoColors.chatBg,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(color: SairoColors.borderMid),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(color: SairoColors.borderMid),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _roundControl(Icons.send_rounded, SairoColors.sairoBlue, SairoColors.white, () {
                    final t = _peerCtrl.text.trim();
                    if (t.isEmpty) return;
                    setState(() {
                      _peerMessages.add(<String, dynamic>{
                        'me': true,
                        'text': t,
                        'time': 'Now',
                      });
                    });
                    _peerCtrl.clear();
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 8: EDIT PROFILE (sxMe)
  // --------------------------------------------------------------------------
  Widget _buildEditProfileScreen() {
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.sairoBlue),
          onPressed: () => _go(SairoScreen.account),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(fontWeight: FontWeight.w700, color: SairoColors.navy),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: SairoColors.acctCardBg,
              child: Text(
                _userName.isNotEmpty ? _userName[0].toUpperCase() : 'S',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: SairoColors.sairoBlue,
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _nameEditCtrl,
            decoration: InputDecoration(
              labelText: 'Display Name',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: SairoColors.idCardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: SairoColors.idCardBorder),
            ),
            child: Row(
              children: <Widget>[
                const Text('10-Digit ID: ', style: TextStyle(color: SairoColors.navy)),
                Text(
                  _userId,
                  style: const TextStyle(fontWeight: FontWeight.w800, color: SairoColors.navy),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => _copy(_userId, 'ID'),
                  icon: const Icon(Icons.copy, color: SairoColors.sairoBlue),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: SairoColors.sairoBlue,
                foregroundColor: SairoColors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                setState(() {
                  if (_nameEditCtrl.text.trim().isNotEmpty) {
                    _userName = _nameEditCtrl.text.trim();
                  }
                });
                _showToast('Profile saved');
                _go(SairoScreen.account);
              },
              child: const Text('Save Changes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 9: GET PLUS SCREEN (plusScr)
  // --------------------------------------------------------------------------
  Widget _buildPlusScreen() {
    const List<String> features = <String>[
      'Unlimited fast AI search & summaries',
      'HD image & video generation (up to 4320p)',
      'Priority live voice call & Lens camera',
      'Zero ads across all chats and downloads',
      '1,000 bonus monthly SAIRO credits',
      'Multi-language translation (100+ languages)',
      'Early access to shopping price alerts',
      'Dedicated cloud backup for My Files',
    ];
    return Scaffold(
      backgroundColor: SairoColors.plusBg,
      appBar: AppBar(
        backgroundColor: SairoColors.plusBg,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close, color: SairoColors.ink),
          onPressed: () => _go(SairoScreen.home),
        ),
        title: const Text(
          'SAIRO Plus',
          style: TextStyle(fontWeight: FontWeight.w800, color: SairoColors.navy),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 28),
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: <Color>[SairoColors.plusCardTop, SairoColors.plusCardBot],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: SairoColors.plusBorder, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Upgrade to Plus',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: SairoColors.navy,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  '₹199 / month · Cancel anytime',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: SairoColors.sairoBlue,
                  ),
                ),
                const Divider(height: 24, color: SairoColors.plusDivider),
                for (final f in features)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Icon(Icons.check_circle, size: 19, color: SairoColors.plusCheck),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            f,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: SairoColors.navy,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SairoColors.bl,
                      foregroundColor: SairoColors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    ),
                    onPressed: () => _openPaySheet(
                      title: 'SAIRO Plus Monthly',
                      amount: 199,
                      addCredits: 1000,
                    ),
                    child: const Text(
                      'Get Plus · ₹199',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Top Up Credit Packs',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: SairoColors.ink),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: kCreditPacks.map((pack) {
              return InkWell(
                onTap: () => _openPaySheet(
                  title: '${pack[1]} SAIRO Credits',
                  amount: pack[0],
                  addCredits: pack[1],
                ),
                borderRadius: BorderRadius.circular(32),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                  decoration: BoxDecoration(
                    color: SairoColors.bl,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Text(
                    '₹${pack[0]} = ${pack[1]} Credits',
                    style: const TextStyle(
                      color: SairoColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 10: CREDITS SCREEN (crScr)
  // --------------------------------------------------------------------------
  Widget _buildCreditsScreen() {
    return Scaffold(
      backgroundColor: SairoColors.plusBg,
      appBar: AppBar(
        backgroundColor: SairoColors.plusBg,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.ink),
          onPressed: () => _go(SairoScreen.home),
        ),
        title: const Text(
          'SAIRO Credits',
          style: TextStyle(fontWeight: FontWeight.w800, color: SairoColors.navy),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: <Color>[SairoColors.plusCardTop, SairoColors.plusCardBot],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: SairoColors.plusBorder, width: 2),
              ),
              child: Column(
                children: <Widget>[
                  const Text('Available Balance', style: TextStyle(color: SairoColors.navy)),
                  const SizedBox(height: 6),
                  Text(
                    '$_credits',
                    style: const TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w900,
                      color: SairoColors.bl,
                    ),
                  ),
                  const Text('SAIRO Credits', style: TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.75,
                ),
                itemCount: kCreditPacks.length,
                itemBuilder: (_, i) {
                  final p = kCreditPacks[i];
                  return InkWell(
                    onTap: () => _openPaySheet(
                      title: '${p[1]} Credits',
                      amount: p[0],
                      addCredits: p[1],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: SairoColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: SairoColors.plusBorder),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            '${p[1]} Credits',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: SairoColors.navy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '₹${p[0]}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: SairoColors.bl,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 11: MY FILES (filesScr)
  // --------------------------------------------------------------------------
  Widget _buildFilesScreen() {
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.ink),
          onPressed: () => _go(SairoScreen.home),
        ),
        title: const Text(
          'फ़ाइलें · My Files',
          style: TextStyle(fontWeight: FontWeight.w700, color: SairoColors.ink),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.85,
        ),
        itemCount: 6,
        itemBuilder: (_, i) {
          final isSpace = i % 2 == 0;
          return InkWell(
            onTap: () => _go(SairoScreen.viewer),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: SairoColors.ln),
                color: SairoColors.white,
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: isSpace
                          ? CustomPaint(painter: BlackHolePainter())
                          : Container(
                              color: kProducts[i % kProducts.length].accentColor,
                              child: CustomPaint(
                                painter: OutfitIllustrationPainter(
                                  kProducts[i % kProducts.length],
                                ),
                              ),
                            ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          isSpace ? 'Black_Hole_${i + 1}.png' : 'Outfit_${i + 1}.jpg',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                        const Text(
                          '1080p · Saved today',
                          style: TextStyle(fontSize: 11, color: SairoColors.avatarIcon),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 12: PRODUCT DETAIL (prodScr / .pdp)
  // --------------------------------------------------------------------------
  Widget _buildProductScreen() {
    final p = _activeProduct;
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.ink),
          onPressed: _back,
        ),
        title: Text(
          p.shortName,
          style: const TextStyle(fontWeight: FontWeight.w700, color: SairoColors.ink),
        ),
        actions: <Widget>[
          IconButton(
            onPressed: () => _showToast('Product link shared'),
            icon: const Icon(Icons.share_outlined, color: SairoColors.ink),
          ),
          IconButton(
            onPressed: () {
              setState(() => _isWishlisted = !_isWishlisted);
              _showToast(_isWishlisted ? 'Added to wishlist' : 'Removed from wishlist');
            },
            icon: Icon(
              _isWishlisted ? Icons.favorite : Icons.favorite_border,
              color: _isWishlisted ? SairoColors.logoutRed : SairoColors.ink,
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: <Widget>[
                // Product stage
                Container(
                  height: 290,
                  color: SairoColors.pdpStage,
                  child: Center(
                    child: SizedBox(
                      width: 210,
                      height: 230,
                      child: CustomPaint(painter: OutfitIllustrationPainter(p)),
                    ),
                  ),
                ),
                // Indicator bars
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List<Widget>.generate(4, (i) {
                      return GestureDetector(
                        onTap: () => setState(() => _selectedSlide = i),
                        child: Container(
                          width: 20,
                          height: 4,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: _selectedSlide == i ? SairoColors.bl : SairoColors.pdpDotOff,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                // Variant thumbnails
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Available Variants',
                        style: TextStyle(fontSize: 14, color: Color(0xFF777777)),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List<Widget>.generate(3, (i) {
                          final prod = kProducts[i];
                          final on = _selectedVariant == i;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedVariant = i),
                            child: Container(
                              width: 62,
                              height: 88,
                              margin: const EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F3F3),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: on ? SairoColors.bl : const Color(0xFFE3E3E3),
                                  width: on ? 3 : 1.5,
                                ),
                              ),
                              child: CustomPaint(painter: OutfitIllustrationPainter(prod)),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        p.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF333333),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: <Widget>[
                          Text(
                            '₹${p.price}',
                            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '₹${p.mrp}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF888888),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            p.offText,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: SairoColors.ratingGreen,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: SairoColors.ratingGreen,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              '${p.rating} ★',
                              style: const TextStyle(
                                color: SairoColors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${p.ratingsCount} ratings · ${p.store}',
                            style: const TextStyle(fontSize: 13, color: Color(0xFF777777)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Select Size',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: p.sizes.map((sz) {
                          final on = _selectedSize == sz;
                          return InkWell(
                            onTap: () => setState(() => _selectedSize = sz),
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              constraints: const BoxConstraints(minWidth: 52),
                              height: 36,
                              alignment: Alignment.center,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                color: on ? SairoColors.sizeSelectedBg : SairoColors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: on ? SairoColors.bl : const Color(0xFFBBBBBB),
                                ),
                              ),
                              child: Text(
                                sz,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w600,
                                  color: on ? SairoColors.bl : const Color(0xFF333333),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Sticky Bottom Bar
          Container(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 14),
            decoration: const BoxDecoration(
              color: SairoColors.white,
              border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: SairoColors.bl,
                          side: const BorderSide(color: SairoColors.bl, width: 2),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () => _showToast('${p.shortName} ($selectedSizeLabel) added to cart'),
                        child: const Text('Add to Cart', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SairoColors.bl,
                          foregroundColor: SairoColors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () => _go(SairoScreen.checkout),
                        child: const Text('Buy Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String get selectedSizeLabel => _selectedSize;

  // --------------------------------------------------------------------------
  // SCREEN 13: ORDERS LIST (ordersScr)
  // --------------------------------------------------------------------------
  Widget _buildOrdersScreen() {
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.orderInk),
          onPressed: () => _go(SairoScreen.home),
        ),
        title: const Text(
          'MY ORDERS',
          style: TextStyle(
            fontSize: 17,
            letterSpacing: 0.4,
            fontWeight: FontWeight.w700,
            color: SairoColors.orderInk,
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => _showToast('Help center opened'),
            child: const Text(
              'HELP',
              style: TextStyle(color: SairoColors.bl, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: _orders.length,
        separatorBuilder: (_, __) => Container(height: 8, color: SairoColors.orderDiv),
        itemBuilder: (_, i) {
          final o = _orders[i];
          return InkWell(
            onTap: () {
              setState(() => _activeOrder = o);
              _go(SairoScreen.orderDetail);
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 82,
                    height: 82,
                    decoration: BoxDecoration(
                      color: SairoColors.pdpStage,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xFFDDDDDD)),
                    ),
                    child: CustomPaint(painter: OutfitIllustrationPainter(o.product)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          o.status,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: SairoColors.orderInk,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          o.product.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${o.dateLabel} · Size ${o.size}',
                          style: const TextStyle(fontSize: 13, color: Color(0xFF888888)),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Color(0xFF444444)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 14: ORDER DETAILS (orderDetScr)
  // --------------------------------------------------------------------------
  Widget _buildOrderDetailScreen() {
    final o = _activeOrder;
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.orderInk),
          onPressed: () => _go(SairoScreen.orders),
        ),
        title: Text(
          'ORDER #${o.orderId}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: SairoColors.orderInk),
        ),
      ),
      body: ListView(
        children: <Widget>[
          if (o.paid)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              color: SairoColors.paidBg,
              child: const Row(
                children: <Widget>[
                  Icon(Icons.check_circle, size: 18, color: SairoColors.paidInk),
                  SizedBox(width: 8),
                  Text(
                    'Payment Completed',
                    style: TextStyle(color: SairoColors.paidInk, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: <Widget>[
                Container(
                  width: 72,
                  height: 72,
                  color: SairoColors.pdpStage,
                  child: CustomPaint(painter: OutfitIllustrationPainter(o.product)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        o.product.title,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        'Size ${o.size} · ₹${o.product.price}',
                        style: const TextStyle(color: Color(0xFF555555)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(height: 8, color: SairoColors.orderDiv),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Tracking Status',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: SairoColors.orderInk),
                ),
                const SizedBox(height: 12),
                _timelineRow('Order Placed', 'Confirmed via ${o.paymentMode}', true),
                _timelineRow('Packed & Shipped', 'Dispatched from warehouse', true),
                _timelineRow(o.status, o.dateLabel, true),
              ],
            ),
          ),
          Container(height: 8, color: SairoColors.orderDiv),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: <Color>[SairoColors.codGradStart, SairoColors.codGradEnd],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.payments_outlined, color: SairoColors.paidInk),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Payment Mode: ${o.paymentMode}',
                      style: const TextStyle(fontWeight: FontWeight.w700, color: SairoColors.paidInk),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: SairoColors.logoutRed,
                side: const BorderSide(color: SairoColors.logoutRed),
              ),
              onPressed: () => _showToast('Cancellation request sent'),
              child: const Text('Cancel Order'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timelineRow(String title, String sub, bool done) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            done ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 20,
            color: done ? SairoColors.ratingGreen : SairoColors.avatarIcon,
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
              Text(sub, style: const TextStyle(fontSize: 12.5, color: Color(0xFF666666))),
            ],
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 15: CHECKOUT SUMMARY (checkoutScr)
  // --------------------------------------------------------------------------
  Widget _buildCheckoutScreen() {
    final p = _activeProduct;
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.orderInk),
          onPressed: () => _go(SairoScreen.product),
        ),
        title: const Text(
          'ORDER SUMMARY',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: SairoColors.orderInk),
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '$_userName · $_addressType',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              '24, MG Road, Near Metro Station\nBengaluru, Karnataka - 560001',
                              style: TextStyle(fontSize: 13.5, color: Color(0xFF555555)),
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () => _go(SairoScreen.address),
                        child: const Text('Change'),
                      ),
                    ],
                  ),
                ),
                Container(height: 8, color: SairoColors.orderDiv),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 72,
                        height: 72,
                        color: SairoColors.pdpStage,
                        child: CustomPaint(painter: OutfitIllustrationPainter(p)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(p.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                            Text('Size: $_selectedSize · Qty: 1',
                                style: const TextStyle(fontSize: 13, color: Color(0xFF666666))),
                            const SizedBox(height: 4),
                            Text('₹${p.price}',
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(height: 8, color: SairoColors.orderDiv),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text('Price Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 10),
                      _priceRow('MRP', '₹${p.mrp}'),
                      _priceRow('Discount', '-₹${p.mrp - p.price}', valueColor: SairoColors.ratingGreen),
                      _priceRow('Delivery', 'FREE', valueColor: SairoColors.ratingGreen),
                      const Divider(height: 20),
                      _priceRow('Total Amount', '₹${p.price}', bold: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: const BoxDecoration(
              color: SairoColors.white,
              border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: <Widget>[
                  Text('₹${p.price}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SairoColors.bl,
                      foregroundColor: SairoColors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => _go(SairoScreen.payment),
                    child: const Text('Continue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String label, String value, {Color? valueColor, bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(label, style: TextStyle(fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
              color: valueColor ?? SairoColors.orderInk,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 16: SELECT PAYMENT METHOD (payScr)
  // --------------------------------------------------------------------------
  Widget _buildPaymentScreen() {
    return Scaffold(
      backgroundColor: SairoColors.white,
      appBar: AppBar(
        backgroundColor: SairoColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.orderInk),
          onPressed: () => _go(SairoScreen.checkout),
        ),
        title: const Text(
          'SELECT PAYMENT METHOD',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: SairoColors.orderInk),
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: <Widget>[
                _payOption('Cash on Delivery', 'Pay when item arrives', Icons.local_shipping_outlined),
                _payOption('Ask Friends QR', 'Share payment QR link', Icons.qr_code_2),
                const SizedBox(height: 12),
                const Text(
                  'Pay Online',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: SairoColors.orderInk),
                ),
                const SizedBox(height: 8),
                ...kPaymentMethods.map(
                  (m) => _payOption(m, 'Instant secure checkout', Icons.account_balance_wallet_outlined),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: SairoColors.bl,
                    foregroundColor: SairoColors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    final newOrder = OrderItem(
                      orderId: 'SR-${88500 + _orders.length}',
                      product: _activeProduct,
                      status: 'Order Confirmed',
                      dateLabel: 'Arriving in 3 days',
                      paymentMode: _selectedPaymentMode,
                      size: _selectedSize,
                      paid: _selectedPaymentMode != 'Cash on Delivery',
                    );
                    setState(() {
                      _orders.insert(0, newOrder);
                      _activeOrder = newOrder;
                    });
                    _go(SairoScreen.orderDone);
                  },
                  child: Text(
                    'Place Order · ₹${_activeProduct.price}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _payOption(String title, String sub, IconData icon) {
    final active = _selectedPaymentMode == title;
    return InkWell(
      onTap: () => setState(() => _selectedPaymentMode = title),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: active ? SairoColors.sizeSelectedBg : SairoColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: active ? SairoColors.bl : SairoColors.ln),
        ),
        child: Row(
          children: <Widget>[
            Icon(icon, color: active ? SairoColors.bl : SairoColors.orderInk),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                  Text(sub, style: const TextStyle(fontSize: 12, color: Color(0xFF777777))),
                ],
              ),
            ),
            Icon(
              active ? Icons.radio_button_checked : Icons.radio_button_off,
              color: active ? SairoColors.bl : SairoColors.avatarIcon,
            ),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 17: ORDER PLACED DONE (doneScr)
  // --------------------------------------------------------------------------
  Widget _buildOrderDoneScreen() {
    return Container(
      color: SairoColors.bl,
      child: Stack(
        children: <Widget>[
          Positioned.fill(child: CustomPaint(painter: PolkaPatternPainter())),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    SizedBox(
                      width: 126,
                      height: 126,
                      child: CustomPaint(painter: StarburstCheckPainter()),
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'ऑर्डर हो गया!',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: SairoColors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Order #${_activeOrder.orderId} confirmed\n${_activeProduct.title}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: SairoColors.doneBadge2,
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SairoColors.white,
                          foregroundColor: SairoColors.bl,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        ),
                        onPressed: () => _go(SairoScreen.orderDetail),
                        child: const Text('View Order Details',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => _go(SairoScreen.home),
                      child: const Text(
                        'Back to Home',
                        style: TextStyle(
                          color: SairoColors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 18: DELIVERY ADDRESS FORM (profScr)
  // --------------------------------------------------------------------------
  Widget _buildAddressScreen() {
    return Scaffold(
      backgroundColor: SairoColors.addrBg,
      appBar: AppBar(
        backgroundColor: SairoColors.addrBg,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: SairoColors.navy),
          onPressed: _back,
        ),
        title: const Text(
          'Add Delivery Address',
          style: TextStyle(fontWeight: FontWeight.w700, color: SairoColors.navy),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          _addrField('1. Full Name'),
          _addrField('2. Mobile Number', suffix: TextButton(
            onPressed: () {
              setState(() => _otpVerified = true);
              _showToast('OTP Verified');
            },
            child: Text(_otpVerified ? 'Verified ✓' : 'Verify OTP'),
          )),
          _addrField('3. Alternate Mobile Number'),
          _addrField('4. Email Address'),
          _addrField('5. Pincode', suffix: IconButton(
            onPressed: () => _showToast('GPS location detected'),
            icon: const Icon(Icons.my_location, color: SairoColors.bl),
          )),
          _addrField('6. State'),
          _addrField('7. City / District'),
          _addrField('8. House No. / Building Name'),
          _addrField('9. Road Name / Area / Colony'),
          _addrField('10. Nearby Landmark'),
          const SizedBox(height: 8),
          const Text(
            '11. Address Type',
            style: TextStyle(fontWeight: FontWeight.w700, color: SairoColors.navy),
          ),
          const SizedBox(height: 8),
          Row(
            children: <String>['Home', 'Work'].map((t) {
              final on = _addressType == t;
              return Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ChoiceChip(
                  label: Text(t),
                  selected: on,
                  selectedColor: SairoColors.sizeSelectedBg,
                  onSelected: (_) => setState(() => _addressType = t),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: SairoColors.bl,
                foregroundColor: SairoColors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                _showToast('Address saved');
                _go(SairoScreen.checkout);
              },
              child: const Text('Save Address', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _addrField(String label, {Widget? suffix}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: suffix,
          filled: true,
          fillColor: SairoColors.addrInputBg,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: SairoColors.addrBorder, width: 1.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: SairoColors.addrBorder, width: 1.5),
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // SCREEN 19: FULL-SCREEN MEDIA VIEWER / EXPORT / RESIZE (#vw)
  // --------------------------------------------------------------------------
  Widget _buildViewerScreen() {
    const List<String> ratios = <String>['1:1', '3:4', '9:16', '4:3', '16:9'];
    return Container(
      color: SairoColors.black,
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: <Widget>[
                  _roundControl(Icons.close, SairoColors.viewerBtn, SairoColors.white, _back),
                  const Spacer(),
                  _roundControl(Icons.download_rounded, SairoColors.viewerBtn, SairoColors.white,
                      () => _showToast('Exported $_exportRes · $_exportFps · $_exportFmt')),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SairoColors.white,
                      foregroundColor: SairoColors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    ),
                    onPressed: () => _showToast('Share sheet opened'),
                    child: const Text('Share', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: _parseRatio(_viewerRatio),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: SairoColors.swatches[_viewerSwatch], width: 2),
                    ),
                    child: CustomPaint(painter: BlackHolePainter()),
                  ),
                ),
              ),
            ),
            // Swatches
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: SairoColors.swatches.length,
                itemBuilder: (_, i) {
                  final on = _viewerSwatch == i;
                  return GestureDetector(
                    onTap: () => setState(() => _viewerSwatch = i),
                    child: Container(
                      width: 30,
                      height: 30,
                      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
                      decoration: BoxDecoration(
                        color: SairoColors.swatches[i],
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: on ? SairoColors.bl : const Color(0x66FFFFFF),
                          width: on ? 3 : 1.5,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Ratios
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                children: ratios.map((r) {
                  final on = _viewerRatio == r;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(r),
                      selected: on,
                      selectedColor: SairoColors.bl,
                      backgroundColor: SairoColors.viewerBtn,
                      labelStyle: const TextStyle(color: SairoColors.white, fontSize: 12),
                      onSelected: (_) => setState(() => _viewerRatio = r),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            // Export bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  _exportChip(_exportRes, <String>['720p', '1080p', '1440p', '2160p', '4320p'],
                      (v) => setState(() => _exportRes = v)),
                  _exportChip(_exportFps, <String>['24 fps', '30 fps', '60 fps'],
                      (v) => setState(() => _exportFps = v)),
                  _exportChip(_exportFmt, <String>['MP4', 'MOV'],
                      (v) => setState(() => _exportFmt = v)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _exportChip(String current, List<String> items, ValueChanged<String> onPick) {
    return PopupMenuButton<String>(
      onSelected: onPick,
      itemBuilder: (_) => items
          .map((e) => PopupMenuItem<String>(value: e, child: Text(e)))
          .toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: SairoColors.viewerBtn,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          current,
          style: const TextStyle(color: SairoColors.white, fontSize: 12.5, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  double _parseRatio(String r) {
    final parts = r.split(':');
    return double.parse(parts[0]) / double.parse(parts[1]);
  }
}

// ============================================================================
// 5. CUSTOM PAINTERS (Zero external image packages required)
// ============================================================================
class SairoLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: <Color>[Color(0xFF5A9BFF), Color(0xFF1A5CFF), Color(0xFF0A18E0)],
      ).createShader(Offset.zero & size);

    final blade = Path()
      ..moveTo(w * 0.5, h * 0.04)
      ..lineTo(w * 0.62, h * 0.56)
      ..lineTo(w * 0.5, h * 0.72)
      ..lineTo(w * 0.38, h * 0.56)
      ..close();
    canvas.drawPath(blade, paint);

    final wingL = Path()
      ..moveTo(w * 0.42, h * 0.44)
      ..quadraticBezierTo(w * 0.14, h * 0.24, w * 0.06, h * 0.52)
      ..quadraticBezierTo(w * 0.24, h * 0.54, w * 0.42, h * 0.62)
      ..close();
    canvas.drawPath(wingL, paint);

    final wingR = Path()
      ..moveTo(w * 0.58, h * 0.44)
      ..quadraticBezierTo(w * 0.86, h * 0.24, w * 0.94, h * 0.52)
      ..quadraticBezierTo(w * 0.76, h * 0.54, w * 0.58, h * 0.62)
      ..close();
    canvas.drawPath(wingR, paint);

    final hilt = Paint()
      ..color = const Color(0xFF0B1A78)
      ..strokeWidth = w * 0.08
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.34, h * 0.66), Offset(w * 0.66, h * 0.66), hilt);
    canvas.drawLine(Offset(w * 0.5, h * 0.66), Offset(w * 0.5, h * 0.92), hilt);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LoginSkyTopPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p1 = Paint()..color = const Color(0x99BCD8FF);
    final p2 = Paint()..color = const Color(0x6698C2FF);

    canvas.drawPath(
      Path()
        ..lineTo(0, h * 0.75)
        ..quadraticBezierTo(w * 0.3, h * 0.45, w * 0.58, h * 0.78)
        ..quadraticBezierTo(w * 0.82, h * 0.98, w, h * 0.55)
        ..lineTo(w, 0)
        ..close(),
      p1,
    );
    canvas.drawPath(
      Path()
        ..lineTo(0, h * 0.5)
        ..quadraticBezierTo(w * 0.45, h * 0.92, w, h * 0.38)
        ..lineTo(w, 0)
        ..close(),
      p2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class LoginSkyBottomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p = Paint()..color = const Color(0x99C7DEFF);
    canvas.drawPath(
      Path()
        ..moveTo(0, h)
        ..lineTo(0, h * 0.45)
        ..quadraticBezierTo(w * 0.32, h * 0.12, w * 0.62, h * 0.5)
        ..quadraticBezierTo(w * 0.84, h * 0.76, w, h * 0.3)
        ..lineTo(w, h)
        ..close(),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final s = size.width * 0.2;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = s;
    p.color = const Color(0xFF4285F4);
    canvas.drawArc(rect.deflate(s / 2), -0.2, 1.5, false, p);
    p.color = const Color(0xFF34A853);
    canvas.drawArc(rect.deflate(s / 2), 1.3, 1.4, false, p);
    p.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect.deflate(s / 2), 2.7, 1.0, false, p);
    p.color = const Color(0xFFEA4335);
    canvas.drawArc(rect.deflate(s / 2), 3.7, 1.6, false, p);
    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.5),
      Offset(size.width * 0.92, size.height * 0.5),
      Paint()
        ..color = const Color(0xFF4285F4)
        ..strokeWidth = s,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MicrosoftLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width / 2 - 1;
    final h = size.height / 2 - 1;
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), Paint()..color = const Color(0xFFF25022));
    canvas.drawRect(Rect.fromLTWH(w + 2, 0, w, h), Paint()..color = const Color(0xFF7FBA00));
    canvas.drawRect(Rect.fromLTWH(0, h + 2, w, h), Paint()..color = const Color(0xFF00A4EF));
    canvas.drawRect(Rect.fromLTWH(w + 2, h + 2, w, h), Paint()..color = const Color(0xFFFFB900));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class QrMatrixPainter extends CustomPainter {
  final int seed;
  QrMatrixPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    const n = 21;
    final cell = size.width / n;
    final dark = Paint()..color = SairoColors.navy;
    final rand = math.Random(seed);

    for (var r = 0; r < n; r++) {
      for (var c = 0; c < n; c++) {
        final inTL = r < 7 && c < 7;
        final inTR = r < 7 && c >= n - 7;
        final inBL = r >= n - 7 && c < 7;
        bool fill;
        if (inTL || inTR || inBL) {
          final lr = r >= n - 7 ? r - (n - 7) : r;
          final lc = c >= n - 7 ? c - (n - 7) : c;
          final border = lr == 0 || lr == 6 || lc == 0 || lc == 6;
          final core = lr >= 2 && lr <= 4 && lc >= 2 && lc <= 4;
          fill = border || core;
        } else {
          fill = rand.nextBool();
        }
        if (fill) {
          canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell, cell), dark);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BlackHolePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = const Color(0xFF050816));
    final rand = math.Random(42);
    final star = Paint()..color = const Color(0xCCFFFFFF);
    for (var i = 0; i < 65; i++) {
      canvas.drawCircle(
        Offset(rand.nextDouble() * size.width, rand.nextDouble() * size.height),
        rand.nextDouble() * 1.4 + 0.4,
        star,
      );
    }
    final center = Offset(size.width / 2, size.height / 2);
    final r = math.min(size.width, size.height) * 0.42;
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = const RadialGradient(
          colors: <Color>[
            Color(0xFF000000),
            Color(0xFF000000),
            Color(0xFFFFB347),
            Color(0xFFE8590C),
            Color(0x00000000),
          ],
          stops: <double>[0.0, 0.28, 0.42, 0.62, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: r)),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DotWavePainter extends CustomPainter {
  final double progress;
  DotWavePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    const gap = 14.0;
    final cx = size.width / 2;
    final cy = size.height / 2;
    final maxR = size.width * 0.48;
    for (var y = 0.0; y < size.height; y += gap) {
      for (var x = 0.0; x < size.width; x += gap) {
        final ox = x + (progress * gap) % gap;
        final oy = y + (progress * gap) % gap;
        final d = math.sqrt((ox - cx) * (ox - cx) + (oy - cy) * (oy - cy));
        if (d < maxR) {
          final alpha = (1 - d / maxR).clamp(0.15, 1.0);
          canvas.drawCircle(
            Offset(ox, oy),
            3.2 * alpha + 1.0,
            Paint()..color = SairoColors.ink.withAlpha((alpha * 255).round()),
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant DotWavePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class PolkaPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = const Color(0x22FFFFFF);
    for (var y = 16.0; y < size.height; y += 36) {
      for (var x = 16.0; x < size.width; x += 36) {
        canvas.drawCircle(Offset(x, y), 3.2, p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class StarburstCheckPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outer = size.width * 0.48;
    final inner = size.width * 0.39;
    final path = Path();
    const spikes = 12;
    for (var i = 0; i < spikes * 2; i++) {
      final rad = i.isEven ? outer : inner;
      final angle = i * math.pi / spikes;
      final x = center.dx + rad * math.cos(angle);
      final y = center.dy + rad * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = SairoColors.doneBadge1);
    canvas.drawCircle(center, inner * 0.82, Paint()..color = SairoColors.white);

    final check = Path()
      ..moveTo(size.width * 0.33, size.height * 0.52)
      ..lineTo(size.width * 0.45, size.height * 0.64)
      ..lineTo(size.width * 0.68, size.height * 0.39);
    canvas.drawPath(
      check,
      Paint()
        ..color = SairoColors.bl
        ..strokeWidth = 8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class OutfitIllustrationPainter extends CustomPainter {
  final SairoProduct product;
  OutfitIllustrationPainter(this.product);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final main = Paint()..color = product.primaryColor;
    final shade = Paint()..color = product.primaryColor.withAlpha(185);

    if (product.category == 'Jeans') {
      final jeans = Path()
        ..moveTo(w * 0.28, h * 0.14)
        ..lineTo(w * 0.72, h * 0.14)
        ..lineTo(w * 0.76, h * 0.88)
        ..lineTo(w * 0.54, h * 0.88)
        ..lineTo(w * 0.5, h * 0.44)
        ..lineTo(w * 0.46, h * 0.88)
        ..lineTo(w * 0.24, h * 0.88)
        ..close();
      canvas.drawPath(jeans, main);
    } else if (product.category == 'Shoes') {
      final shoe = Path()
        ..moveTo(w * 0.16, h * 0.66)
        ..lineTo(w * 0.28, h * 0.38)
        ..lineTo(w * 0.52, h * 0.48)
        ..quadraticBezierTo(w * 0.82, h * 0.48, w * 0.86, h * 0.7)
        ..lineTo(w * 0.16, h * 0.7)
        ..close();
      canvas.drawPath(shoe, main);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.14, h * 0.68, w * 0.74, h * 0.1),
          const Radius.circular(6),
        ),
        Paint()..color = SairoColors.white,
      );
    } else {
      // Kurta / Top / Combo silhouette
      final shirt = Path()
        ..moveTo(w * 0.36, h * 0.14)
        ..lineTo(w * 0.64, h * 0.14)
        ..lineTo(w * 0.84, h * 0.36)
        ..lineTo(w * 0.72, h * 0.46)
        ..lineTo(w * 0.66, h * 0.34)
        ..lineTo(w * 0.68, h * 0.86)
        ..lineTo(w * 0.32, h * 0.86)
        ..lineTo(w * 0.34, h * 0.34)
        ..lineTo(w * 0.28, h * 0.46)
        ..lineTo(w * 0.16, h * 0.36)
        ..close();
      canvas.drawPath(shirt, main);
      canvas.drawCircle(Offset(w * 0.5, h * 0.18), w * 0.08, shade);
      canvas.drawLine(
        Offset(w * 0.5, h * 0.24),
        Offset(w * 0.5, h * 0.52),
        Paint()
          ..color = const Color(0x99FFFFFF)
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

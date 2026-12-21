import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'phone_frame.dart';

const _navy = Color(0xFF172033);
const _orange = Color(0xFFC94F25);
const _neonBlue = Color(0xFF5365C8);
const _muted = Color(0xFF748196);
const _fieldFill = Color(0xFFF2F4F8);
const _lightBackground = Color(0xFFF4F6FA);
const _darkBackground = Color(0xFF101722);
const _darkSurface = Color(0xFF1D2736);
const _darkSubtext = Color(0xFFB5C0D0);
const _lightBorder = Color(0xFFE3E8F0);
const _darkBorder = Color(0xFF344153);
const _lightField = Color(0xFFEDF0F5);
const _darkCardTint = Color(0xFF253248);
const _warmBorder = Color(0xFFF0C1AB);

ThemeData _appTheme(bool dark) {
  final background = dark ? _darkBackground : _lightBackground;
  final surface = dark ? _darkSurface : Colors.white;
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto',
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _orange,
      brightness: dark ? Brightness.dark : Brightness.light,
      primary: _orange,
      secondary: _neonBlue,
      surface: surface,
    ),
  );
}

extension _AppPalette on BuildContext {
  bool get isAppDark => Theme.of(this).brightness == Brightness.dark;
  Color get appBackground => isAppDark ? _darkBackground : _lightBackground;
  Color get appSurface => isAppDark ? _darkSurface : Colors.white;
  Color get appText => isAppDark ? Colors.white : _navy;
  Color get appSubtext => isAppDark ? _darkSubtext : _muted;
  Color get appBorder => isAppDark ? _darkBorder : _lightBorder;
}

void main() {
  runApp(const PhoneFrame(child: OctoMindApp()));
}

class OctoMindApp extends StatelessWidget {
  const OctoMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OctoMind',
      debugShowCheckedModeBanner: false,
      theme: _appTheme(false),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _studentController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _studentController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: _navy,
        ),
      );
  }

  void _signIn() {
    if (_formKey.currentState?.validate() ?? false) {
      _showMessage(
        'Нэвтрэх систем холбогдоогүй байна. Демо горимоор үргэлжлүүлээрэй.',
      );
    }
  }

  void _openDemo() {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const DemoHomePage()));
  }

  Future<void> _showPasswordHelp() async {
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Нууц үгээ мартсан уу?'),
        content: const Text(
          'Сурагчийн бүртгэлтэй утасны дугаараа ашиглан багш, сургуулийнхаа '
          'админтай холбогдоорой.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ойлголоо'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _navy,
      body: SafeArea(
        top: !PhoneFrame.isDesktopPreview(context),
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact =
                constraints.maxHeight < 850 || constraints.maxWidth < 390;
            return DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [_navy, Color(0xFF171D2C), Color(0xFF10192C)],
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const _StatusBar(),
                    SizedBox(height: compact ? 24 : 116),
                    _BrandHeader(compact: compact),
                    SizedBox(height: compact ? 24 : 40),
                    _buildLoginCard(compact: compact),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoginCard({required bool compact}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        compact ? 24 : 28,
        compact ? 28 : 36,
        compact ? 24 : 28,
        compact ? 24 : 28,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Тавтай морил! 👋',
              style: TextStyle(
                color: _navy,
                fontSize: 23,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Сурагчийн код эсвэл утасны дугаараар нэвтэрнэ үү',
              style: TextStyle(color: Color(0xFF70809A), fontSize: 15),
            ),
            const SizedBox(height: 24),
            const _FieldLabel('Утасны дугаар / Сурагчийн код'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _studentController,
              textInputAction: TextInputAction.next,
              keyboardType: TextInputType.text,
              autofillHints: const [AutofillHints.username],
              decoration: _inputDecoration(
                hint: 'Жишээ: OL112 ',
                icon: Icons.person_outline_rounded,
              ),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Утасны дугаар эсвэл сурагчийн кодоо оруулна уу'
                  : null,
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const _FieldLabel('Нууц үг'),
                GestureDetector(
                  onTap: _showPasswordHelp,
                  child: const Text(
                    'Мартсан уу?',
                    style: TextStyle(
                      color: _orange,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _passwordController,
              obscureText: _hidePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onFieldSubmitted: (_) => _signIn(),
              decoration:
                  _inputDecoration(
                    hint: 'Нууц үгээ оруулна уу',
                    icon: Icons.lock_outline_rounded,
                  ).copyWith(
                    suffixIcon: IconButton(
                      tooltip: _hidePassword
                          ? 'Нууц үг харуулах'
                          : 'Нууц үг нуух',
                      onPressed: () =>
                          setState(() => _hidePassword = !_hidePassword),
                      icon: Icon(
                        _hidePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: _muted,
                        size: 20,
                      ),
                    ),
                  ),
              validator: (value) => value == null || value.isEmpty
                  ? 'Нууц үгээ оруулна уу'
                  : null,
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [_orange, Color(0xFFAD3F20)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _orange.withValues(alpha: .22),
                      blurRadius: 14,
                      offset: Offset(0, 7),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _signIn,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.white,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Нэвтрэх',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_rounded, size: 20),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _openDemo,
                icon: const Icon(Icons.auto_awesome, color: Color(0xFFE0A14B)),
                label: const Text(
                  'Демо горимоор шууд орох',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _navy,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            const Divider(color: _lightBorder, height: 1),
            const SizedBox(height: 20),
            const Row(
              children: [
                Icon(Icons.circle, color: Color(0xFF16B981), size: 10),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Хэзээ ч, хаанаас ч суралцах боломжтой',
                    style: TextStyle(color: _muted, fontSize: 12),
                  ),
                ),
                Text(
                  'EduPuujin',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: _muted,
        fontWeight: FontWeight.w600,
        fontSize: 15,
      ),
      prefixIcon: Icon(icon, color: _muted, size: 21),
      filled: true,
      fillColor: _fieldFill,
      contentPadding: const EdgeInsets.symmetric(vertical: 17, horizontal: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(19),
        borderSide: const BorderSide(color: _lightBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(19),
        borderSide: const BorderSide(color: _orange, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(19),
        borderSide: const BorderSide(color: Color(0xFFE34646)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(19),
        borderSide: const BorderSide(color: Color(0xFFE34646), width: 1.5),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 62,
      child: Padding(
        padding: EdgeInsets.fromLTRB(28, 19, 28, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '10:44',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            Row(
              children: [
                Icon(Icons.signal_cellular_alt, color: Colors.white, size: 16),
                SizedBox(width: 5),
                Icon(Icons.wifi, color: Colors.white, size: 17),
                SizedBox(width: 6),
                Icon(Icons.battery_full, color: Colors.white, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GraduationLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 200, size.height / 200);

    final outerPaint = Paint()
      ..color = _neonBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;

    final bluePaint = Paint()
      ..color = _neonBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final orangePaint = Paint()
      ..color = _orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 15
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(12, 12, 176, 176),
        const Radius.circular(58),
      ),
      outerPaint,
    );

    final mortarboard = Path()
      ..moveTo(100, 68)
      ..lineTo(28, 112)
      ..quadraticBezierTo(20, 116, 29, 123)
      ..lineTo(100, 158)
      ..lineTo(171, 123)
      ..quadraticBezierTo(181, 119, 172, 112)
      ..close();
    canvas.drawPath(mortarboard, bluePaint);

    final cup = Path()
      ..moveTo(54, 132)
      ..lineTo(54, 158)
      ..quadraticBezierTo(54, 181, 100, 181)
      ..quadraticBezierTo(124, 181, 143, 168);
    canvas.drawPath(cup, bluePaint);

    final tassel = Path()
      ..moveTo(126, 112)
      ..quadraticBezierTo(150, 124, 150, 151)
      ..lineTo(150, 160);
    canvas.drawPath(tassel, orangePaint);

    canvas.drawCircle(const Offset(150, 169), 16, Paint()..color = _orange);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final logoSize = compact ? 112.0 : 156.0;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          SizedBox(
            width: logoSize,
            height: logoSize,
            child: CustomPaint(painter: _GraduationLogoPainter()),
          ),
          SizedBox(height: compact ? 12 : 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFF303442),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Text(
              'Octomind',
              style: TextStyle(
                color: Color(0xFFE0A14B),
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Хичээл Пуужин',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              style: TextStyle(
                color: _muted,
                height: 1.55,
                fontSize: compact ? 13 : 15,
                fontWeight: FontWeight.w500,
              ),
              children: [
                TextSpan(
                  text: compact
                      ? 'Ойлгоогүй болон үзэж чадаагүй хичээлээ '
                      : 'Ойлгоогүй болон үзэж чадаагүй хичээлээ\n',
                ),
                TextSpan(
                  text: 'сонирхолтой анимейшнаар',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                  text: compact
                      ? ' хурдан нөхөж ойлгоорой!'
                      : ' хурдан нөхөж\nойлгоорой!',
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF394860),
        fontWeight: FontWeight.w700,
        fontSize: 14,
      ),
    );
  }
}

class DemoHomePage extends StatefulWidget {
  const DemoHomePage({super.key});

  @override
  State<DemoHomePage> createState() => _DemoHomePageState();
}

class _DemoHomePageState extends State<DemoHomePage> {
  int _selectedIndex = 0;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const _HomeScreen(),
      const _ScheduleScreen(),
      const _AnimationScreen(),
      const _AiTutorScreen(),
      _ProfileScreen(
        darkMode: _darkMode,
        onDarkModeChanged: (value) => setState(() => _darkMode = value),
      ),
    ];
    return AnimatedTheme(
      data: _appTheme(_darkMode),
      duration: const Duration(milliseconds: 220),
      child: Scaffold(
        backgroundColor: _darkMode ? _darkBackground : _lightBackground,
        body: IndexedStack(index: _selectedIndex, children: pages),
        bottomNavigationBar: SafeArea(
          top: false,
          bottom: !PhoneFrame.isDesktopPreview(context),
          child: _BottomNav(
            selectedIndex: _selectedIndex,
            onTap: (index) => setState(() => _selectedIndex = index),
          ),
        ),
      ),
    );
  }
}

class _StatusTop extends StatelessWidget {
  const _StatusTop({this.dark});
  final bool? dark;

  @override
  Widget build(BuildContext context) {
    final color = (dark ?? context.isAppDark) ? Colors.white : _navy;
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '10:44',
              style: TextStyle(
                color: color,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            Row(
              children: [
                Icon(Icons.signal_cellular_alt, color: color, size: 17),
                const SizedBox(width: 6),
                Icon(Icons.wifi, color: color, size: 18),
                const SizedBox(width: 6),
                Icon(Icons.battery_full, color: color, size: 20),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.appBackground,
      child: SafeArea(
        top: !PhoneFrame.isDesktopPreview(context),
        bottom: false,
        child: Column(
          children: [
            const _StatusTop(),
            const SizedBox(height: 2),
            _homeHeader(context),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Ойлгоогүй сэдэв, хичээлээ хайх...',
                  hintStyle: const TextStyle(color: _muted, fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: _muted),
                  suffixIcon: Container(
                    margin: const EdgeInsets.all(7),
                    decoration: const BoxDecoration(
                      color: _orange,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.tune,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  filled: true,
                  fillColor: context.isAppDark ? _darkBackground : _lightField,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(28),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final compact = constraints.maxWidth < 300;
                          return Row(
                            children: [
                              const Icon(
                                Icons.circle,
                                color: _orange,
                                size: 14,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Нөхөж ойлгох хичээлүүд',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: compact ? 16 : 20,
                                    fontWeight: FontWeight.w900,
                                    color: context.appText,
                                  ),
                                ),
                              ),
                              SizedBox(width: compact ? 4 : 8),
                              Text(
                                '3 хичээл',
                                style: TextStyle(
                                  color: _orange,
                                  fontSize: compact ? 12 : 14,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: context.appSurface,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: _warmBorder),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x12000000),
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final compact = constraints.maxWidth < 300;
                                return Row(
                                  children: [
                                    const Icon(
                                      Icons.local_fire_department,
                                      color: _orange,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Өчигдрөөс тасалсан • Физик',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: _orange,
                                          fontWeight: FontWeight.w800,
                                          fontSize: compact ? 12 : 14,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: compact ? 6 : 12),
                                    const Icon(
                                      Icons.schedule,
                                      color: _orange,
                                      size: 17,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '4 мин',
                                      style: TextStyle(
                                        color: context.appSubtext,
                                        fontSize: compact ? 12 : 14,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Пуужингийн хөдөлгөөн ба Парабол траектор',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: context.appText,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Өнцгөөр шидэгдсэн биетийн хөдөлгөөнийг интерактив '
                              'анимейшнээр ойлгоорой.',
                              style: TextStyle(
                                color: context.appSubtext,
                                height: 1.45,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Expanded(
                            child: _smallLesson(
                              'Математик',
                              'Квадрат функц ба Парабол',
                              '3 мин',
                              const Color(0xFFEEF1FF),
                              context.isAppDark,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _smallLesson(
                              'Хими',
                              'Атомын бүтэц ба Электрон',
                              '5 мин',
                              const Color(0xFFEAFBF5),
                              context.isAppDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                      child: Text(
                        '💡 Сонирхолтой анимейшн баримт',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                          color: context.appText,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          Expanded(
                            child: _factCard(
                              'Сансар & Физик',
                              'Пуужин яагаад эгц дээшээ биш хазайж нисдэг вэ?',
                              const Color(0xFFE29149),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _factCard(
                              'Амьдрал дээрх',
                              'Сагсан бөмбөгийн шидэлт ба Парабол',
                              const Color(0xFF5866C7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _homeHeader(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 360;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 24),
      child: Row(
        children: [
          Container(
            width: compact ? 48 : 58,
            height: compact ? 48 : 58,
            decoration: BoxDecoration(
              color: _navy,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _orange, width: 2),
            ),
            alignment: Alignment.center,
            child: Text(
              'БТ',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: compact ? 18 : 20,
              ),
            ),
          ),
          SizedBox(width: compact ? 8 : 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Сайн уу, 10А анги 👋',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: context.appSubtext,
                    fontSize: compact ? 12 : 14,
                  ),
                ),
                Text(
                  'Б. Тэмүүлэн',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: context.appText,
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 16 : 19,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 7 : 10,
              vertical: compact ? 6 : 8,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: _warmBorder),
            ),
            child: Text(
              '⚡ 1,250 XP',
              style: TextStyle(
                color: _orange,
                fontWeight: FontWeight.w900,
                fontSize: compact ? 12 : 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallLesson(
    String subject,
    String title,
    String time,
    Color background,
    bool dark,
  ) {
    return Container(
      height: 130,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: dark ? _darkCardTint : background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: dark ? _darkBorder : _lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subject,
            style: const TextStyle(
              color: Color(0xFF4A61DF),
              fontWeight: FontWeight.w900,
            ),
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 2,
            style: TextStyle(
              color: dark ? Colors.white : _navy,
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(time, style: TextStyle(color: dark ? _darkSubtext : _muted)),
        ],
      ),
    );
  }

  Widget _factCard(String label, String title, Color color) {
    return Container(
      height: 180,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const Spacer(),
          Text(
            title,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Дэлхийн талаарх 3 амжилттай жишээ →',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _ScheduleScreen extends StatefulWidget {
  const _ScheduleScreen();

  @override
  State<_ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<_ScheduleScreen> {
  late final DateTime _weekStart;
  late DateTime _selectedDate;
  int _selectedFilter = 0;

  static const _weekdayLabels = ['Да', 'Мя', 'Лх', 'Пү', 'Ба', 'Бя', 'Ня'];
  static const _monthLabels = [
    '1-р сар',
    '2-р сар',
    '3-р сар',
    '4-р сар',
    '5-р сар',
    '6-р сар',
    '7-р сар',
    '8-р сар',
    '9-р сар',
    '10-р сар',
    '11-р сар',
    '12-р сар',
  ];

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _weekStart = DateTime(
      today.year,
      today.month,
      today.day,
    ).subtract(Duration(days: today.weekday - 1));
    _selectedDate = DateTime(today.year, today.month, today.day);
  }

  String _dateLabel(DateTime date) =>
      '${date.day} ${_monthLabels[date.month - 1]} ${date.year}';

  @override
  Widget build(BuildContext context) {
    final weekEnd = _weekStart.add(const Duration(days: 6));
    final lessons = [
      (
        _orange,
        'Тасалсан',
        'Физик',
        'Пуужингийн хөдөлгөөн ба парабол',
        'Д.Батболд • Интерактив туршилт',
        true,
      ),
      (
        const Color(0xFFD99429),
        'Ойлгоогүй',
        'Математик',
        'Квадрат функц ба график хувиргалт',
        '“a” коэффициентийн нөлөөг давтаарай',
        false,
      ),
      (
        _orange,
        'Тасалсан',
        'Хими',
        'Атомын бүтэц ба электрон давхарга',
        'С.Сарантуяа • 3D орбит загвар',
        true,
      ),
    ];
    final filteredLessons = lessons.where((lesson) {
      return _selectedFilter == 0 ||
          (_selectedFilter == 1 && lesson.$6) ||
          (_selectedFilter == 2 && !lesson.$6);
    }).toList();

    return Container(
      color: context.appBackground,
      child: SafeArea(
        top: !PhoneFrame.isDesktopPreview(context),
        child: Column(
          children: [
            const _StatusTop(),
            Container(
              margin: const EdgeInsets.fromLTRB(0, 4, 0, 16),
              padding: const EdgeInsets.fromLTRB(22, 10, 18, 18),
              decoration: BoxDecoration(
                color: context.appSurface,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(26),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Хичээл ба ирц',
                          style: TextStyle(
                            color: context.appText,
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Өнөөдрийг сонгох',
                        onPressed: () {
                          final today = DateTime.now();
                          setState(
                            () => _selectedDate = DateTime(
                              today.year,
                              today.month,
                              today.day,
                            ),
                          );
                        },
                        icon: const Icon(Icons.today, color: _orange),
                      ),
                    ],
                  ),
                  Text(
                    '${_dateLabel(_weekStart)} – ${_dateLabel(weekEnd)}',
                    style: TextStyle(color: context.appSubtext, fontSize: 14),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 72,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 7,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final date = _weekStart.add(Duration(days: index));
                        final selected = date == _selectedDate;
                        return InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => setState(() => _selectedDate = date),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 52,
                            decoration: BoxDecoration(
                              color: selected
                                  ? (context.isAppDark ? _darkBorder : _navy)
                                  : context.appSurface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: selected ? _neonBlue : context.appBorder,
                                width: selected ? 2 : 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _weekdayLabels[index],
                                  style: TextStyle(
                                    color: selected
                                        ? _neonBlue
                                        : context.appSubtext,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Text(
                                  '${date.day}',
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : context.appText,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: context.isAppDark ? _darkBackground : _lightField,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      children: [
                        for (var index = 0; index < 3; index++)
                          Expanded(
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedFilter = index),
                              child: _ScheduleTab(
                                [
                                  'Бүгд (3)',
                                  'Тасалсан (2)',
                                  'Ойлгоогүй (1)',
                                ][index],
                                _selectedFilter == index,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: filteredLessons.isEmpty
                  ? Center(
                      child: Text(
                        '${_dateLabel(_selectedDate)}-нд нөхөх хичээл алга.',
                        style: TextStyle(color: context.appSubtext),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 18),
                      itemCount: filteredLessons.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final lesson = filteredLessons[index];
                        return _scheduleCard(
                          lesson.$1,
                          '${_dateLabel(_selectedDate)} • ${lesson.$2}',
                          lesson.$3,
                          lesson.$4,
                          lesson.$5,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _scheduleCard(
    Color accent,
    String status,
    String subject,
    String title,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.appSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: accent.withValues(alpha: .35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 300;
              final subjectLabel = Text(
                subject,
                style: TextStyle(
                  color: context.appSubtext,
                  fontWeight: FontWeight.w800,
                ),
              );
              return Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.event_note, color: accent, size: 18),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.w900,
                            fontSize: compact ? 12 : 14,
                          ),
                        ),
                      ),
                      if (!compact) ...[const SizedBox(width: 8), subjectLabel],
                    ],
                  ),
                  if (compact)
                    Align(
                      alignment: Alignment.centerRight,
                      child: subjectLabel,
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              color: context.appText,
              fontSize: 17,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 5),
          Text(subtitle, style: TextStyle(color: context.appSubtext)),
        ],
      ),
    );
  }
}

class _ScheduleTab extends StatelessWidget {
  const _ScheduleTab(this.label, this.selected);
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) => Container(
    height: 38,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: selected
          ? (context.isAppDark ? _darkBorder : _navy)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Text(
      label,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: selected ? Colors.white : context.appSubtext,
        fontWeight: FontWeight.w800,
        fontSize: 12,
      ),
    ),
  );
}

enum _ExperimentType { projectile, freeFall, verticalThrow }

class _AnimationScreen extends StatefulWidget {
  const _AnimationScreen();

  @override
  State<_AnimationScreen> createState() => _AnimationScreenState();
}

class _AnimationScreenState extends State<_AnimationScreen>
    with SingleTickerProviderStateMixin {
  static const _gravity = 9.81;
  late final AnimationController _controller;
  _ExperimentType _experiment = _ExperimentType.projectile;
  double _angle = 45;
  double _speed = 25;
  double _dropHeight = 30;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _experimentName => switch (_experiment) {
    _ExperimentType.projectile => 'Өнцгөөр шидэх хөдөлгөөн',
    _ExperimentType.freeFall => 'Чөлөөт уналт',
    _ExperimentType.verticalThrow => 'Эгц дээш шидэлт',
  };

  double get _flightTime => switch (_experiment) {
    _ExperimentType.projectile => 2 * _speed * _sin(_angle) / _gravity,
    _ExperimentType.freeFall => math.sqrt(2 * _dropHeight / _gravity),
    _ExperimentType.verticalThrow => 2 * _speed / _gravity,
  };

  double get _maximumHeight => switch (_experiment) {
    _ExperimentType.projectile =>
      (math.pow(_speed * _sin(_angle), 2) / (2 * _gravity)).toDouble(),
    _ExperimentType.freeFall => _dropHeight,
    _ExperimentType.verticalThrow =>
      (math.pow(_speed, 2) / (2 * _gravity)).toDouble(),
  };

  double get _range => _experiment == _ExperimentType.projectile
      ? (math.pow(_speed, 2) * _sin(2 * _angle) / _gravity).toDouble()
      : 0;

  double _sin(double degrees) => math.sin(degrees * math.pi / 180);

  void _startSimulation() {
    final durationMs = (_flightTime * 500).clamp(700, 5000).round();
    _controller
      ..duration = Duration(milliseconds: durationMs)
      ..forward(from: 0);
  }

  void _resetSimulation() {
    _controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    final isDrop = _experiment == _ExperimentType.freeFall;
    final isProjectile = _experiment == _ExperimentType.projectile;

    return ColoredBox(
      color: context.appBackground,
      child: SafeArea(
        top: !PhoneFrame.isDesktopPreview(context),
        child: Column(
          children: [
            const _StatusTop(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              child: Row(
                children: [
                  const Icon(Icons.science_outlined, color: _neonBlue),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Физикийн лаборатори',
                      style: TextStyle(
                        color: context.appText,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Туршилтыг дахин эхлүүлэх',
                    onPressed: _resetSimulation,
                    icon: Icon(Icons.restart_alt, color: context.appText),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: context.appSurface,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                  children: [
                    Text(
                      'Туршилтаа сонго',
                      style: TextStyle(
                        color: context.appText,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<_ExperimentType>(
                      value: _experiment,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: context.appBackground,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: context.appBorder),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: _ExperimentType.projectile,
                          child: Text('Өнцгөөр шидэх хөдөлгөөн'),
                        ),
                        DropdownMenuItem(
                          value: _ExperimentType.freeFall,
                          child: Text('Чөлөөт уналт'),
                        ),
                        DropdownMenuItem(
                          value: _ExperimentType.verticalThrow,
                          child: Text('Эгц дээш шидэлт'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          _experiment = value;
                          _controller.reset();
                        });
                      },
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: context.appSurface,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: context.appBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.motion_photos_on_outlined,
                                color: _neonBlue,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _experimentName,
                                  style: TextStyle(
                                    color: context.appText,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              Text(
                                _controller.isAnimating ? 'ЯВЖ БАЙНА' : 'SIM',
                                style: const TextStyle(
                                  color: _neonBlue,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Нисэх хугацаа: ${_flightTime.toStringAsFixed(2)} с'
                            '   •   Дээд өндөр: ${_maximumHeight.toStringAsFixed(1)} м'
                            '${isProjectile ? '   •   Тусгал: ${_range.toStringAsFixed(1)} м' : ''}',
                            style: TextStyle(
                              color: context.appSubtext,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 150,
                            width: double.infinity,
                            child: AnimatedBuilder(
                              animation: _controller,
                              builder: (context, _) => CustomPaint(
                                painter: _TrajectoryPainter(
                                  experiment: _experiment,
                                  angle: _angle,
                                  speed: _speed,
                                  dropHeight: _dropHeight,
                                  progress: _controller.value,
                                  gravity: _gravity,
                                  dark: context.isAppDark,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: _startSimulation,
                                  icon: const Icon(Icons.play_arrow_rounded),
                                  label: const Text('Туршилт эхлүүлэх'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: _neonBlue,
                                    side: const BorderSide(color: _neonBlue),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                tooltip: 'Дахин эхлүүлэх',
                                onPressed: _resetSimulation,
                                icon: Icon(
                                  Icons.refresh,
                                  color: context.appText,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (isProjectile ||
                        _experiment == _ExperimentType.verticalThrow)
                      _parameterSlider(
                        title: 'Эхлэх хурд',
                        value: _speed,
                        min: 5,
                        max: 50,
                        divisions: 45,
                        valueLabel: '${_speed.toStringAsFixed(0)} м/с',
                        onChanged: (value) => setState(() {
                          _speed = value;
                          _resetSimulation();
                        }),
                      ),
                    if (isProjectile)
                      _parameterSlider(
                        title: 'Хөөрөх өнцөг',
                        value: _angle,
                        min: 10,
                        max: 80,
                        divisions: 70,
                        valueLabel: '${_angle.toStringAsFixed(0)}°',
                        onChanged: (value) => setState(() {
                          _angle = value;
                          _resetSimulation();
                        }),
                      ),
                    if (isDrop)
                      _parameterSlider(
                        title: 'Эхлэх өндөр',
                        value: _dropHeight,
                        min: 5,
                        max: 100,
                        divisions: 95,
                        valueLabel: '${_dropHeight.toStringAsFixed(0)} м',
                        onChanged: (value) => setState(() {
                          _dropHeight = value;
                          _resetSimulation();
                        }),
                      ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: context.appSurface,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Туршилтын тайлбар',
                            style: TextStyle(
                              color: _orange,
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isProjectile
                                ? 'Хэвтээ ба босоо хурдны бүрэлдэхүүн тус тусдаа өөрчлөгдөнө. '
                                      'Таталцлын улмаас бие парабол замаар хөдөлнө. '
                                      'Эхлэх хурд болон өнцгийг өөрчилж тусгал, дээд өндрийн өөрчлөлтийг ажиглаарай.'
                                : isDrop
                                ? 'Агаарын эсэргүүцлийг тооцохгүй үед бие зөвхөн таталцлын нөлөөгөөр унана. '
                                      'Эхлэх өндрийг сольж унах хугацаа болон хурд хэрхэн өөрчлөгдөхийг ажиглаарай.'
                                : 'Бие эгц дээш шидэгдээд таталцлын улмаас удааширч, түр зогсоод буцаж унана. '
                                      'Эхлэх хурдыг өөрчилж дээд өндрийг харьцуулаарай.',
                            style: TextStyle(
                              color: context.appSubtext,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            isProjectile
                                ? 'Томьёо: T = 2v·sin(θ)/g,  R = v²·sin(2θ)/g'
                                : isDrop
                                ? 'Томьёо: t = √(2h/g)'
                                : 'Томьёо: H = v²/(2g),  T = 2v/g',
                            style: TextStyle(
                              color: context.appText,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Тооцоололд g = 9.81 м/с² гэж авсан. Агаарын эсэргүүцлийг тооцоогүй.',
                            style: TextStyle(
                              color: context.appSubtext,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _parameterSlider({
    required String title,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required String valueLabel,
    required ValueChanged<double> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 4),
      decoration: BoxDecoration(
        color: context.appSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: context.appText,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                valueLabel,
                style: const TextStyle(
                  color: _orange,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            activeColor: _orange,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _TrajectoryPainter extends CustomPainter {
  const _TrajectoryPainter({
    required this.experiment,
    required this.angle,
    required this.speed,
    required this.dropHeight,
    required this.progress,
    required this.gravity,
    required this.dark,
  });

  final _ExperimentType experiment;
  final double angle;
  final double speed;
  final double dropHeight;
  final double progress;
  final double gravity;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    const inset = 12.0;
    final plot = Rect.fromLTRB(
      inset,
      inset,
      size.width - inset,
      size.height - inset,
    );
    final gridPaint = Paint()
      ..color = dark ? _darkBorder : _lightBorder
      ..strokeWidth = 1;
    for (var i = 0; i <= 4; i++) {
      final y = plot.top + plot.height * i / 4;
      canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), gridPaint);
    }

    final isDrop = experiment == _ExperimentType.freeFall;
    final isProjectile = experiment == _ExperimentType.projectile;
    final radians = angle * math.pi / 180;
    final totalTime = isProjectile
        ? 2 * speed * math.sin(radians) / gravity
        : isDrop
        ? math.sqrt(2 * dropHeight / gravity)
        : 2 * speed / gravity;
    final points = <Offset>[];
    var maxX = 0.0;
    var maxY = 0.0;
    for (var i = 0; i <= 60; i++) {
      final t = totalTime * i / 60;
      final x = isProjectile
          ? speed * math.cos(radians) * t
          : isDrop
          ? 0.0
          : 0.0;
      final y = isProjectile
          ? speed * math.sin(radians) * t - .5 * gravity * t * t
          : isDrop
          ? dropHeight - .5 * gravity * t * t
          : speed * t - .5 * gravity * t * t;
      points.add(Offset(x, y));
      maxX = math.max(maxX, x);
      maxY = math.max(maxY, y);
    }
    if (!isProjectile) maxX = 1;
    if (maxY <= 0) maxY = 1;

    final path = Path();
    for (var i = 0; i < points.length; i++) {
      final point = points[i];
      final dx = plot.left + (point.dx / maxX) * plot.width.toDouble();
      final dy = plot.bottom - (point.dy / maxY) * plot.height.toDouble();
      if (i == 0) {
        path.moveTo(dx, dy);
      } else {
        path.lineTo(dx, dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = _orange
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );

    final pointIndex = (progress * (points.length - 1)).floor();
    final current = points[pointIndex];
    final marker = Offset(
      plot.left + (current.dx / maxX) * plot.width.toDouble(),
      plot.bottom - (current.dy / maxY) * plot.height.toDouble(),
    );
    canvas.drawCircle(marker, 6, Paint()..color = _neonBlue);
  }

  @override
  bool shouldRepaint(covariant _TrajectoryPainter oldDelegate) =>
      oldDelegate.experiment != experiment ||
      oldDelegate.angle != angle ||
      oldDelegate.speed != speed ||
      oldDelegate.dropHeight != dropHeight ||
      oldDelegate.progress != progress;
}

// ignore: unused_element
class _LegacyAiTutorScreen extends StatelessWidget {
  const _LegacyAiTutorScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.appBackground,
      child: SafeArea(
        top: !PhoneFrame.isDesktopPreview(context),
        child: Column(
          children: [
            const _StatusTop(),
            Container(
              color: _navy,
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 16),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: _orange,
                    child: Text(
                      'AI',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'OctoMind AI Туслах',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'Ойлгоогүй хичээлээ ингэхээр асуу',
                          style: TextStyle(color: Color(0xFFBAC4D6)),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Шинэ чат',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
                children: [
                  _chatBubble(
                    false,
                    'Сайн уу, Төмүүлэн! 👋 Өнөөдрөө аль хичээл дээр эсрэгээхэй сэдэвтээ хэцүү болсон бэ?',
                  ),
                  const SizedBox(height: 12),
                  _chatBubble(
                    true,
                    'Маш их ойлголоогүй! Би өнөөгийн Физикийн пуужингийн пуужингийн замд төөрсөн байна.',
                    title: 'Пуужингийн траектор',
                    subtitle: '15 сек анимейшнээр үзэх',
                  ),
                  const SizedBox(height: 12),
                  _chatBubble(
                    false,
                    'Би өө нөөдрийн Физикийн хичээлийг сан хичнээгээ заяна уу!',
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: _orange,
                            side: const BorderSide(color: Color(0xFFFFB68C)),
                            shape: const StadiumBorder(),
                          ),
                          child: const Text('+ Квадрат функц гэж юу вэ?'),
                        ),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF5960DF),
                            side: const BorderSide(color: Color(0xFFC6C8FF)),
                            shape: const StadiumBorder(),
                          ),
                          child: const Text('+ Атом ба электрон'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Асуултаа энд бичнэ үү...',
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: _orange,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send_rounded, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chatBubble(
    bool user,
    String text, {
    String? title,
    String? subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: user ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!user)
          const CircleAvatar(
            radius: 20,
            backgroundColor: _orange,
            child: Icon(Icons.school, color: Colors.white, size: 18),
          ),
        if (!user) const SizedBox(width: 8),
        Flexible(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 330),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: user ? _orange : Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: TextStyle(
                    color: user ? Colors.white : _navy,
                    height: 1.45,
                  ),
                ),
                if (title != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _navy,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.play_arrow, color: _orange),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: const TextStyle(
                                  color: _orange,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              Text(
                                subtitle ?? '',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _AiTutorScreen extends StatefulWidget {
  const _AiTutorScreen();

  @override
  State<_AiTutorScreen> createState() => _AiTutorScreenState();
}

class _AiTutorScreenState extends State<_AiTutorScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _messages = <({bool fromUser, String text})>[
    (
      fromUser: false,
      text:
          'Сайн уу! Ойлгоогүй хичээл, бодлогоо асуугаарай. '
          'Жишээ нь: “Шидэлтийн тусгал юунаас хамаардаг вэ?”',
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String _demoReply(String question) {
    final normalized = question.toLowerCase();
    if (normalized.contains('тусгал') ||
        normalized.contains('парабол') ||
        normalized.contains('шид')) {
      return 'Өнцгөөр шидсэн биеийн хөдөлгөөнийг хэвтээ ба босоо хоёр '
          'чиглэлд салгаж бодно. Агаарын эсэргүүцлийг тооцохгүй үед '
          'босоо чиглэлд таталцал үйлчилж, зам нь парабол болно. '
          'Лабораторид өнцөг болон эхлэх хурдыг өөрчилж үр дүнг туршаарай.';
    }
    return 'Асуултыг хүлээн авлаа. Энэ хувилбар демо горимд байгаа тул '
        'AI үйлчилгээнд холбогдож хариу үүсгэх боломжгүй байна. '
        'Физикийн лабораторид параметрүүдийг өөрчлөн туршиж үзээрэй.';
  }

  void _sendMessage([String? suggestion]) {
    final message = (suggestion ?? _messageController.text).trim();
    if (message.isEmpty) return;

    setState(() {
      _messages
        ..add((fromUser: true, text: message))
        ..add((fromUser: false, text: _demoReply(message)));
      _messageController.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _newChat() {
    setState(() {
      _messages
        ..clear()
        ..add((
          fromUser: false,
          text: 'Шинэ яриа эхэллээ. Юуг хамтдаа ойлгох вэ?',
        ));
    });
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.appBackground,
      child: SafeArea(
        top: !PhoneFrame.isDesktopPreview(context),
        child: Column(
          children: [
            const _StatusTop(),
            Container(
              color: _navy,
              padding: const EdgeInsets.fromLTRB(18, 8, 14, 14),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundColor: _orange,
                    child: Icon(Icons.auto_awesome, color: Colors.white),
                  ),
                  const SizedBox(width: 11),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'OctoMind AI туслах',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          'Сэдвээ асуугаад хамтдаа ойлгоё',
                          style: TextStyle(
                            color: Color(0xFFBAC4D6),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _newChat,
                    child: const Text(
                      'Шинэ чат',
                      style: TextStyle(
                        color: _neonBlue,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              color: context.isAppDark
                  ? const Color(0xFF142536)
                  : const Color(0xFFEAF8FC),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              child: Text(
                'Демо хувилбар • AI үйлчилгээ холбогдоогүй',
                style: TextStyle(
                  color: context.isAppDark
                      ? const Color(0xFFB8EAF5)
                      : const Color(0xFF276277),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                itemCount: _messages.length + 1,
                itemBuilder: (context, index) {
                  if (index == _messages.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 2,
                        children: [
                          _suggestionChip('Парабол хөдөлгөөн гэж юу вэ?'),
                          _suggestionChip('Квадрат функцээ тайлбарлаач'),
                        ],
                      ),
                    );
                  }
                  final message = _messages[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _chatBubble(message.fromUser, message.text),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 6, 14, 10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Асуултаа энд бичнэ үү...',
                        filled: true,
                        fillColor: context.appSurface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _sendMessage,
                    style: IconButton.styleFrom(
                      backgroundColor: _orange,
                      foregroundColor: Colors.white,
                      fixedSize: const Size(48, 48),
                    ),
                    tooltip: 'Илгээх',
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _suggestionChip(String text) {
    return ActionChip(
      label: Text(text),
      onPressed: () => _sendMessage(text),
      side: BorderSide(color: context.appBorder),
      backgroundColor: context.appSurface,
      labelStyle: TextStyle(
        color: context.isAppDark
            ? const Color(0xFFB8EAF5)
            : const Color(0xFF276277),
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _chatBubble(bool user, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: user ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!user) ...[
          const CircleAvatar(
            radius: 18,
            backgroundColor: _navy,
            child: Icon(Icons.school, color: _neonBlue, size: 17),
          ),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 330),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: user ? _orange : context.appSurface,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              text,
              style: TextStyle(
                color: user ? Colors.white : context.appText,
                height: 1.45,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ignore: unused_element
class _LegacyProfileScreen extends StatelessWidget {
  const _LegacyProfileScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F7FB),
      child: SafeArea(
        top: false,
        child: Column(
          children: [
            const _StatusTop(),
            Container(
              margin: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
              decoration: BoxDecoration(
                color: _navy,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    '5 / 7',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 4),
                      child: Text(
                        'өдөр идэвхтэй',
                        style: TextStyle(
                          color: Color(0xFF35D6A0),
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 58,
                    height: 58,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: _orange, width: 5),
                    ),
                    child: const Text(
                      '1,250\nНИЙТ XP',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 18),
                children: [
                  const Text(
                    '📊 7 хоногийн хийсэн өдөр ба EXP',
                    style: TextStyle(
                      color: _navy,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 180,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (final item in const [
                          ('Да', 60),
                          ('Мя', 90),
                          ('Лх', 120),
                          ('Пү', 0),
                          ('Ба', 100),
                          ('Бя', 0),
                          ('Ня', 70),
                        ])
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  item.$2 == 0 ? '' : '+${item.$2}',
                                  style: const TextStyle(
                                    color: _orange,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Container(
                                  height: item.$2 == 0
                                      ? 18
                                      : item.$2.toDouble() * 1.05,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: item.$2 == 0
                                        ? const Color(0xFFE7EBF2)
                                        : _orange,
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(8),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item.$1,
                                  style: const TextStyle(
                                    color: _navy,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _settingTile(
                    Icons.nights_stay,
                    'Харанхуй горим (Dark Mode)',
                    'Нүд аядаахүй шөнийн харагдад',
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '🏅 Цуглуулсан цол тэмдэг',
                    style: TextStyle(
                      color: _navy,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _badge('🎓', 'Хичээл нөхөгч')),
                      const SizedBox(width: 8),
                      Expanded(child: _badge('🎬', 'Анимейшн мастер')),
                      const SizedBox(width: 8),
                      Expanded(child: _badge('🔥', '12 өдрийн цуваа')),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _settingTile(
                    Icons.share,
                    'Эцэг эх, Багшийн тайлан',
                    'Нөхөж хичээлийг автомаар илгээх',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingTile(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE7EBF2)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _navy,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: const Color(0xFFFA9B41)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _navy,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(subtitle, style: const TextStyle(color: _muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _badge(String emoji, String label) {
    return Container(
      height: 88,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFB98C)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _navy, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen({
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  Color get _background => darkMode ? _darkBackground : _lightBackground;
  Color get _card => darkMode ? _darkSurface : Colors.white;
  Color get _text => darkMode ? Colors.white : _navy;
  Color get _subtext => darkMode ? _darkSubtext : _muted;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: _background,
      child: SafeArea(
        top: !PhoneFrame.isDesktopPreview(context),
        child: Column(
          children: [
            _StatusTop(dark: darkMode),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 22),
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: _navy,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 62,
                          height: 62,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: _orange,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'БТ',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Б. Тэмүүлэн',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '10А анги • Сурагч',
                                style: TextStyle(color: Color(0xFFBAC4D6)),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Профайл засах',
                          onPressed: () => showDialog<void>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Профайл'),
                              content: const Text(
                                'Сурагчийн мэдээллийг шинэчлэхийн тулд '
                                'сургуулийн админтай холбогдоно уу.',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Хаах'),
                                ),
                              ],
                            ),
                          ),
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: _neonBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _statCard('1,250', 'Нийт XP', Icons.bolt),
                      const SizedBox(width: 9),
                      _statCard('8', 'Нөхсөн хичээл', Icons.menu_book),
                      const SizedBox(width: 9),
                      _statCard(
                        '5 өдөр',
                        'Идэвхтэй',
                        Icons.local_fire_department,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Энэ долоо хоногийн ахиц',
                    style: TextStyle(
                      color: _text,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                    decoration: BoxDecoration(
                      color: _card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: darkMode ? _darkBorder : _lightBorder,
                      ),
                    ),
                    child: SizedBox(
                      height: 145,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          for (final item in const [
                            ('Да', 45),
                            ('Мя', 68),
                            ('Лх', 82),
                            ('Пү', 34),
                            ('Ба', 60),
                            ('Бя', 18),
                            ('Ня', 48),
                          ])
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    height: item.$2.toDouble(),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: item.$1 == 'Лх'
                                          ? _neonBlue
                                          : _orange,
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(8),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    item.$1,
                                    style: TextStyle(
                                      color: _subtext,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Тохиргоо',
                    style: TextStyle(
                      color: _text,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _settingCard(
                    icon: Icons.dark_mode_outlined,
                    title: 'Харанхуй горим',
                    subtitle: 'Аппын бүх хэсгийн өнгийг өөрчлөх',
                    trailing: Switch.adaptive(
                      value: darkMode,
                      activeTrackColor: _orange,
                      onChanged: onDarkModeChanged,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _settingCard(
                    icon: Icons.send_outlined,
                    title: 'Нөхсөн хичээлийг багшид илгээх',
                    subtitle: 'Долоо хоногийн тайланг хуваалцах',
                    onTap: () => _showTeacherReport(context),
                    trailing: const Icon(Icons.chevron_right, color: _neonBlue),
                  ),
                  const SizedBox(height: 10),
                  _settingCard(
                    icon: Icons.workspace_premium_outlined,
                    title: 'Цуглуулсан тэмдэг',
                    subtitle: '🎓 Хичээл нөхөгч  •  🔥 5 өдрийн цуваа',
                    trailing: const Icon(Icons.chevron_right, color: _neonBlue),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label, IconData icon) {
    return Expanded(
      child: Container(
        height: 86,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _card,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: _orange),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: TextStyle(
                  color: _text,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: _subtext, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return Material(
      color: _card,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Icon(icon, color: _orange, size: 23),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: _text,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(color: _subtext, fontSize: 12),
                    ),
                  ],
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }

  void _showTeacherReport(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Багшид илгээх тайлан'),
        content: const Text(
          'Энэ долоо хоногт 8 хичээл нөхөж, 1,250 XP цуглуулсан байна. '
          'Тайлан илгээх үйлчилгээ демо хувилбарт холбогдоогүй.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Ойлголоо'),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.selectedIndex, required this.onTap});
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final items = const [
      (Icons.home_outlined, 'Нүүр'),
      (Icons.calendar_today_outlined, 'Хуваарь'),
      (Icons.smart_toy_outlined, 'Анимейшн'),
      (Icons.widgets_outlined, 'AI Туслах'),
      (Icons.workspace_premium_outlined, 'Профайл'),
    ];
    return Container(
      height: 84,
      decoration: BoxDecoration(
        color: context.appSurface,
        border: Border(top: BorderSide(color: context.appBorder)),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: i == 2 ? 58 : 44,
                      height: i == 2 ? 58 : 44,
                      margin: EdgeInsets.only(bottom: i == 2 ? 0 : 2),
                      decoration: i == 2
                          ? const BoxDecoration(
                              color: _orange,
                              shape: BoxShape.circle,
                            )
                          : null,
                      child: Icon(
                        items[i].$1,
                        color: i == selectedIndex
                            ? (i == 2 ? Colors.white : _orange)
                            : context.appSubtext,
                        size: i == 2 ? 28 : 24,
                      ),
                    ),
                    if (i != 2)
                      Text(
                        items[i].$2,
                        style: TextStyle(
                          color: i == selectedIndex
                              ? _orange
                              : context.appSubtext,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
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
}

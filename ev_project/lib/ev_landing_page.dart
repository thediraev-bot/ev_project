

import 'package:flutter/material.dart';
import 'admin_dashboard.dart'; // 👈 apne project ke folder structure ke hisaab se path adjust karo

/// ---------------------------------------------------------------
/// RESPONSIVE HELPER
/// Yeh class screen width ke hisaab se breakpoints aur "fluid" font
/// sizes calculate karti hai. Fluid ka matlab: value min se max ke
/// beech linearly scale hoti hai jab screen width badalti/ghatati hai
/// (jaisa CSS clamp() karta hai web pe).
/// ---------------------------------------------------------------
class Responsive {
  final double width;
  Responsive(this.width);

  static Responsive of(BuildContext context) =>
      Responsive(MediaQuery.of(context).size.width);

  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;

  /// Linearly scales a value between [minVal] (at [minWidth]) and
  /// [maxVal] (at [maxWidth]), clamped so it never goes outside range.
  double fluid({
    required double minVal,
    required double maxVal,
    double minWidth = 360,
    double maxWidth = 1440,
  }) {
    if (width <= minWidth) return minVal;
    if (width >= maxWidth) return maxVal;
    final t = (width - minWidth) / (maxWidth - minWidth);
    return minVal + (maxVal - minVal) * t;
  }
}

class EvLandingPage extends StatefulWidget {
  const EvLandingPage({super.key});

  @override
  State<EvLandingPage> createState() => _EvLandingPageState();
}

class _EvLandingPageState extends State<EvLandingPage>
    with TickerProviderStateMixin {
  late final AnimationController _entryController;
  late final AnimationController _floatController;

  late final Animation<Offset> _navSlide;
  late final Animation<double> _navFade;

  late final Animation<Offset> _textSlide;
  late final Animation<double> _textFade;

  late final Animation<Offset> _carSlide;
  late final Animation<double> _carFade;

  late final Animation<Offset> _statsSlide;
  late final Animation<double> _statsFade;

  late final Animation<double> _floatAnim;

  int _activeDot = 0;

  // ---- Login card state ----
  final _loginFormKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoggingIn = false;
  bool _rememberMe = false;
  String? _loginError;

  @override
  void initState() {
    super.initState();

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _navSlide = Tween<Offset>(begin: const Offset(0, -0.4), end: Offset.zero)
        .animate(CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOutCubic),
    ));
    _navFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOut),
    );

    _textSlide = Tween<Offset>(begin: const Offset(-0.3, 0), end: Offset.zero)
        .animate(CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.15, 0.6, curve: Curves.easeOutCubic),
    ));
    _textFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.15, 0.6, curve: Curves.easeOut),
    );

    _carSlide = Tween<Offset>(begin: const Offset(0.3, 0), end: Offset.zero)
        .animate(CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.25, 0.75, curve: Curves.easeOutCubic),
    ));
    _carFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.25, 0.75, curve: Curves.easeOut),
    );

    _statsSlide = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.55, 1.0, curve: Curves.easeOutCubic),
    ));
    _statsFade = CurvedAnimation(
      parent: _entryController,
      curve: const Interval(0.55, 1.0, curve: Curves.easeOut),
    );

    _entryController.forward();

    // Gentle continuous floating animation for the car
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _floatAnim = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _entryController.dispose();
    _floatController.dispose();
    _idController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    setState(() {
      _loginError = null;
      _isLoggingIn = true;
    });

    // Thoda fake delay taaki loading spinner dikhe
    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isLoggingIn = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login successful!")),
      );
      // Dashboard pe navigate — pushReplacement taaki back button se
      // wapas login screen pe na aa sake.
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const AdminDashboardPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder use kiya taaki jab bhi tab/window resize ho,
    // constraints ke hisaab se turant rebuild ho — sirf MediaQuery
    // pe depend karne se web pe resize kabhi kabhi lag karta hai.
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final r = Responsive(constraints.maxWidth);

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF0B1220),
                  Color(0xFF0F172A),
                ],
              ),
            ),
            child: Stack(
              children: [
                // Soft circular glow accent
                Positioned(
                  top: -r.width * 0.25,
                  right: -r.width * 0.15,
                  child: Container(
                    width: r.width * 0.9,
                    height: r.width * 0.9,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF22C55E).withOpacity(0.18),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),

                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: r.fluid(minVal: 16, maxVal: 60),
                      vertical: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildNavBar(r),
                        const SizedBox(height: 20),
                        Expanded(
                          child: r.isDesktop
                              ? _buildDesktopBody(r)
                              : _buildStackedBody(r),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ---------------- NAV BAR ----------------
  Widget _buildNavBar(Responsive r) {
    // Logo aur brand text ab screen width ke hisaab se fluid scale
    // hote hain — chhoti screen pe chhota, badi pe bada.
    final logoSize = r.fluid(minVal: 60, maxVal: 120);
    final brandFontSize = r.fluid(minVal: 22, maxVal: 35);

    return SlideTransition(
      position: _navSlide,
      child: FadeTransition(
        opacity: _navFade,
        child: Row(
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: logoSize,
              height: logoSize,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.bolt,
                    size: logoSize * 0.4, color: const Color(0xFF22C55E));
              },
            ),
            const SizedBox(width: 6),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "DIRA",
                    style: TextStyle(
                      fontSize: brandFontSize,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  TextSpan(
                    text: "EV",
                    style: TextStyle(
                      fontSize: brandFontSize,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF22C55E),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- DESKTOP / TABLET-WIDE BODY (side by side) ----------------
  Widget _buildDesktopBody(Responsive r) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 👈 Car + DIRAEV ab LEFT side
        Expanded(
          flex: 6,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildCarSection(r),
              const SizedBox(height: 30),
              _buildStatsRow(r),
            ],
          ),
        ),
        // 👉 Login card ab RIGHT side
        Expanded(
          flex: 2,
          child: Align(
            alignment: Alignment.topRight,
            child: _buildLeftText(r),
          ),
        ),
      ],
    );
  }

  // ---------------- MOBILE / TABLET-NARROW BODY (stacked, scrollable) ----------------
  Widget _buildStackedBody(Responsive r) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeftText(r),
          const SizedBox(height: 20),
          _buildCarSection(r),
          const SizedBox(height: 24),
          _buildStatsRow(r),
        ],
      ),
    );
  }

  // ---------------- LEFT LOGIN CARD ----------------
  Widget _buildLeftText(Responsive r) {
    final headingSize = r.fluid(minVal: 26, maxVal: 34);
    // Tablet/mobile pe card full width tak jaye, desktop pe max 420.
    final maxCardWidth = r.isDesktop ? 420.0 : double.infinity;

    return SlideTransition(
      position: _textSlide,
      child: FadeTransition(
        opacity: _textFade,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxCardWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ---- Heading above card ----
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Admin ",
                      style: TextStyle(
                        fontSize: headingSize,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    TextSpan(
                      text: "Panel",
                      style: TextStyle(
                        fontSize: headingSize,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF22C55E),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Platform Control Center",
                style: TextStyle(
                  fontSize: 15,
                  color: Color(0xFF22C55E),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                "Welcome back! Please sign in to continue",
                style: TextStyle(fontSize: 13, color: Colors.white70),
              ),
              const SizedBox(height: 24),

              // ---- Dark login card ----
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.35),
                      blurRadius: 30,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Form(
                  key: _loginFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Email field
                      const Text(
                        "Email Address",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _idController,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13),
                        decoration: _loginInputDecoration(
                          hint: "Enter your email",
                          icon: Icons.mail_outline,
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Password field
                      const Text(
                        "Password",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 13),
                        decoration: _loginInputDecoration(
                          hint: "Enter your password",
                          icon: Icons.lock_outline,
                          suffix: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              size: 18,
                              color: Colors.white38,
                            ),
                            onPressed: () {
                              setState(() =>
                                  _obscurePassword = !_obscurePassword);
                            },
                          ),
                        ),
                      ),

                      if (_loginError != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          _loginError!,
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],

                      const SizedBox(height: 14),

                      // Remember me + Forgot password
                      // Wrap se overflow nahi hoga chhoti screens pe.
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 18,
                                height: 18,
                                child: Checkbox(
                                  value: _rememberMe,
                                  onChanged: (v) => setState(
                                      () => _rememberMe = v ?? false),
                                  activeColor: const Color(0xFF22C55E),
                                  side:
                                      const BorderSide(color: Colors.white38),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "Remember Me",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 12),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: Color(0xFF22C55E),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Sign In button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoggingIn ? null : _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF22C55E),
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 0,
                          ),
                          child: _isLoggingIn
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.lock_outline,
                                        size: 16, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text(
                                      "Sign In",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // OR divider
                      Row(
                        children: [
                          Expanded(
                              child: Divider(
                                  color: Colors.white.withOpacity(0.1))),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "OR",
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.4),
                                  fontSize: 11),
                            ),
                          ),
                          Expanded(
                              child: Divider(
                                  color: Colors.white.withOpacity(0.1))),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // Sign in with OTP button
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF22C55E),
                            padding:
                                const EdgeInsets.symmetric(vertical: 15),
                            side: const BorderSide(
                                color: Color(0xFF22C55E), width: 1.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.shield_outlined, size: 16),
                              SizedBox(width: 8),
                              Text(
                                "Sign in with OTP",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.3),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Footer
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.verified_user_outlined,
                              size: 14,
                              color:
                                  const Color(0xFF22C55E).withOpacity(0.8)),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              "Secure admin access only",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white.withOpacity(0.4),
                                  fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _loginInputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white30, fontSize: 13),
      prefixIcon: Icon(icon, size: 18, color: Colors.white38),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white.withOpacity(0.04),
      contentPadding:
          const EdgeInsets.symmetric(vertical: 13, horizontal: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.08)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF22C55E), width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
      ),
    );
  }

  // ---------------- CAR SECTION ----------------
  Widget _buildCarSection(Responsive r) {
    // Background "DIRAEV" text aur car image dono fluid scale karte hain
    // — ab teeno breakpoints (mobile/tablet/desktop) ke beech smooth
    // transition hota hai, sirf do fixed values ke jump ki jagah.
    final bgTextSize = r.fluid(minVal: 40, maxVal: 220);
    final carWidth = r.isDesktop ? r.width * 0.38 : r.width * 0.82;
    final topPadding = r.fluid(minVal: 60, maxVal: 110);

    return SlideTransition(
      position: _carSlide,
      child: FadeTransition(
        opacity: _carFade,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: -bgTextSize * 0.26,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  "DIRAEV",
                  style: TextStyle(
                    fontSize: bgTextSize,
                    fontWeight: FontWeight.w900,
                    color: Colors.white.withOpacity(0.06),
                    letterSpacing: 4,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: topPadding),
              child: AnimatedBuilder(
                animation: _floatAnim,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _floatAnim.value),
                    child: child,
                  );
                },
                child: SizedBox(
                  width: carWidth,
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      'assets/images/car.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.center,
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(
                              "Apni car ki image yaha add karo\n(assets/images/car.png)",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.white54),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- STATS ROW ----------------
  Widget _buildStatsRow(Responsive r) {
    return SlideTransition(
      position: _statsSlide,
      child: FadeTransition(
        opacity: _statsFade,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            vertical: 18,
            horizontal: r.fluid(minVal: 10, maxVal: 20),
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              _StatItem(value: "120KM/HR", label: "SPEED"),
              _StatItem(value: "400KM", label: "BATTERY RANGE"),
              _StatItem(value: "12.5HR", label: "CHARGING TIME"),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Small reusable widgets ----------------

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              letterSpacing: 0.5,
              color: Colors.white.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}
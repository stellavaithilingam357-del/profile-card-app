import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ProfileCardApp());
}

/// Root application configuring the Royal Blue & Sky Blue Material theme.
class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card - V. Stella Mary',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1769D2),
          primary: const Color(0xFF1769D2),
          secondary: const Color(0xFFB9D9FF),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFEDF5FF),
      ),
      home: const ProfileCardScreen(),
    );
  }
}

/// Responsive single-screen student profile card for V. Stella Mary.
class ProfileCardScreen extends StatefulWidget {
  const ProfileCardScreen({super.key});

  @override
  State<ProfileCardScreen> createState() => _ProfileCardScreenState();
}

class _ProfileCardScreenState extends State<ProfileCardScreen>
    with SingleTickerProviderStateMixin {
  // Profile information
  static const String _fullName = 'V. Stella Mary';
  static const String _initials = 'SM';
  static const String _role = 'AI&DS Student';
  static const String _college = 'Thamirabharani Engineering College';
  static const String _education = '3rd Year / 5th Semester (3/5)';
  static const String _cgpa = '7.6';
  static const String _graduation = '2028';
  static const String _skills = 'C, C++, Python (Basics)';
  static const String _email = 'stellavaithilingam357@gmail.com';
  static const String _github = 'github.com/stellavaithilingam357-del';
  static const String _location = 'Tamil Nadu, India';
  static const String _footerQuote = 'Keep Going... ♡';

  // Royal Blue & Sky Blue design palette
  static const Color _royalBlue = Color(0xFF1769D2);
  static const Color _deepBlue = Color(0xFF0E4FA8);
  static const Color _horizonBlue = Color(0xFF5CA2F8);
  static const Color _skyBlue = Color(0xFFB9D9FF);
  static const Color _lightBlueBg = Color(0xFFEDF5FF);
  static const Color _darkNavyText = Color(0xFF142B55);
  static const Color _mutedNavyText = Color(0xFF536B93);
  static const Color _cardBorder = Color(0xFFD6E8FF);
  static const Color _rowSurface = Color(0xFFF6FAFF);
  static const Color _rowHoverSurface = Color(0xFFEAF3FF);
  static const Color _iconCircleBg = Color(0xFFE3F0FF);

  late final AnimationController _entranceController;
  late final Animation<double> _cardFade;
  late final Animation<Offset> _cardSlide;
  late final Animation<double> _avatarScale;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _cardFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.75, curve: Curves.easeOut),
    );

    _cardSlide = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.85, curve: Curves.easeOutCubic),
      ),
    );

    _avatarScale = Tween<double>(begin: 0.86, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.15, 1.0, curve: Curves.easeOutBack),
      ),
    );

    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  void _showFeedback(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: _royalBlue,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  void _copyToClipboard(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    _showFeedback('$label copied to clipboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _lightBlueBg,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF4F9FF),
              _lightBlueBg,
              Color(0xFFE2EEFF),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Soft ambient sky-blue glow orbs for subtle background depth
            const _BackgroundGlow(
              alignment: Alignment(-0.85, -0.8),
              size: 260,
              color: Color(0x66B9D9FF),
            ),
            const _BackgroundGlow(
              alignment: Alignment(0.9, 0.85),
              size: 300,
              color: Color(0x5596C6FF),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final bool isCompact = constraints.maxWidth < 360;
                  final bool isWide = constraints.maxWidth >= 600;

                  final double outerHorizontalPadding =
                      isCompact ? 14 : (isWide ? 32 : 20);
                  final double cardHorizontalPadding = isCompact ? 18 : 26;
                  final double avatarRadius = isCompact ? 42 : 48;
                  final double headerHeight = isCompact ? 118 : 134;
                  final double maxCardWidth = isWide ? 440 : 410;

                  return Center(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: outerHorizontalPadding,
                        vertical: 24,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxCardWidth),
                        child: FadeTransition(
                          opacity: _cardFade,
                          child: SlideTransition(
                            position: _cardSlide,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: _cardBorder,
                                  width: 1.4,
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x241769D2),
                                    blurRadius: 34,
                                    offset: Offset(0, 18),
                                  ),
                                  BoxShadow(
                                    color: Color(0x121769D2),
                                    blurRadius: 12,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(29),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Blue sunset gradient header + overlapping avatar
                                    _SunsetHeaderWithAvatar(
                                      headerHeight: headerHeight,
                                      avatarRadius: avatarRadius,
                                      initials: _initials,
                                      avatarScale: _avatarScale,
                                    ),
                                    const SizedBox(height: 14),

                                    // Name with blue verification badge & role badge
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: cardHorizontalPadding,
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  _fullName,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize:
                                                        isCompact ? 22 : 25,
                                                    fontWeight: FontWeight.w800,
                                                    color: _darkNavyText,
                                                    letterSpacing: -0.4,
                                                    height: 1.2,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              const Tooltip(
                                                message: 'Verified Student',
                                                child: Icon(
                                                  Icons.verified_rounded,
                                                  size: 21,
                                                  color: _royalBlue,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),

                                          // AI&DS Student blue pill badge
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 7,
                                            ),
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                colors: [
                                                  Color(0xFFE8F2FF),
                                                  Color(0xFFD6E9FF),
                                                ],
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(24),
                                              border: Border.all(
                                                color: _skyBlue,
                                                width: 1.1,
                                              ),
                                            ),
                                            child: const Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.auto_awesome_rounded,
                                                  size: 14,
                                                  color: _royalBlue,
                                                ),
                                                SizedBox(width: 6),
                                                Text(
                                                  _role,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: _royalBlue,
                                                    letterSpacing: 0.2,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 20),

                                          // Profile detail rows with blue circular icons
                                          _ProfileInfoRow(
                                            icon: Icons.account_balance_rounded,
                                            label: 'College',
                                            value: _college,
                                            onTap: () => _copyToClipboard(
                                              'College',
                                              _college,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          _ProfileInfoRow(
                                            icon: Icons.school_rounded,
                                            label: 'Education',
                                            value: _education,
                                            onTap: () => _copyToClipboard(
                                              'Education',
                                              _education,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          _ProfileInfoRow(
                                            icon:
                                                Icons.workspace_premium_rounded,
                                            label: 'CGPA',
                                            value: _cgpa,
                                            onTap: () => _copyToClipboard(
                                              'CGPA',
                                              _cgpa,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          _ProfileInfoRow(
                                            icon: Icons.event_available_rounded,
                                            label: 'Expected Graduation',
                                            value: _graduation,
                                            onTap: () => _copyToClipboard(
                                              'Expected Graduation',
                                              _graduation,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          _ProfileInfoRow(
                                            icon: Icons.code_rounded,
                                            label: 'Skills',
                                            value: _skills,
                                            onTap: () => _copyToClipboard(
                                              'Skills',
                                              _skills,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          ContactRow(
                                            icon: Icons.email_rounded,
                                            label: 'Email',
                                            value: _email,
                                            onTap: () => _copyToClipboard(
                                              'Email',
                                              _email,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          ContactRow(
                                            label: 'GitHub',
                                            value: _github,
                                            iconBuilder: (color) => CustomPaint(
                                              size: const Size(19, 19),
                                              painter: _GitHubMarkPainter(
                                                color: color,
                                              ),
                                            ),
                                            onTap: () => _copyToClipboard(
                                              'GitHub',
                                              _github,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          ContactRow(
                                            icon: Icons.location_on_rounded,
                                            label: 'Location',
                                            value: _location,
                                            onTap: () => _copyToClipboard(
                                              'Location',
                                              _location,
                                            ),
                                          ),
                                          const SizedBox(height: 20),

                                          // Light blue divider with heart icon
                                          const _HeartDivider(),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    // Light blue curved footer with quote & social buttons
                                    _CurvedBlueFooter(
                                      quote: _footerQuote,
                                      onGitHubTap: () => _showFeedback(
                                        'GitHub profile · V. Stella Mary',
                                      ),
                                      onLinkedInTap: () => _showFeedback(
                                        'LinkedIn profile · V. Stella Mary',
                                      ),
                                      onEmailTap: () =>
                                          _copyToClipboard('Email', _email),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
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
}

/// Soft ambient radial glow behind the main profile card.
class _BackgroundGlow extends StatelessWidget {
  const _BackgroundGlow({
    required this.alignment,
    required this.size,
    required this.color,
  });

  final Alignment alignment;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Align(
        alignment: alignment,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [color, color.withValues(alpha: 0)],
            ),
          ),
        ),
      ),
    );
  }
}

/// Curved blue sunset gradient banner with overlapping white-bordered avatar.
class _SunsetHeaderWithAvatar extends StatelessWidget {
  const _SunsetHeaderWithAvatar({
    required this.headerHeight,
    required this.avatarRadius,
    required this.initials,
    required this.avatarScale,
  });

  final double headerHeight;
  final double avatarRadius;
  final String initials;
  final Animation<double> avatarScale;

  @override
  Widget build(BuildContext context) {
    final double totalHeight = headerHeight + avatarRadius + 6;

    return SizedBox(
      height: totalHeight,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.topCenter,
        clipBehavior: Clip.none,
        children: [
          // Curved sunset blue gradient header
          ClipPath(
            clipper: _HeaderCurveClipper(),
            child: Container(
              height: headerHeight,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _ProfileCardScreenState._deepBlue,
                    _ProfileCardScreenState._royalBlue,
                    _ProfileCardScreenState._horizonBlue,
                    _ProfileCardScreenState._skyBlue,
                  ],
                  stops: [0.0, 0.42, 0.78, 1.0],
                ),
              ),
              child: Stack(
                children: [
                  // Soft sunset horizon sun-glow
                  Positioned(
                    right: -28,
                    top: -32,
                    child: Container(
                      width: 145,
                      height: 145,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.34),
                            _ProfileCardScreenState._skyBlue
                                .withValues(alpha: 0.18),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: -34,
                    bottom: -24,
                    child: Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.12),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 34,
                    top: 22,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 54,
                    top: 32,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Centered circular avatar with crisp white border
          Positioned(
            bottom: 0,
            child: ScaleTransition(
              scale: avatarScale,
              child: Container(
                padding: const EdgeInsets.all(4.5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x301769D2),
                      blurRadius: 18,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: avatarRadius,
                  backgroundColor: _ProfileCardScreenState._skyBlue,
                  child: Container(
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFD6E9FF),
                          _ProfileCardScreenState._skyBlue,
                          Color(0xFF8EC0FF),
                        ],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      initials,
                      style: TextStyle(
                        fontSize: avatarRadius * 0.62,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                        color: _ProfileCardScreenState._darkNavyText,
                      ),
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
}

/// Smooth concave curve along the bottom edge of the blue sunset header.
class _HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path()
      ..lineTo(0, size.height - 26)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height + 16,
        size.width,
        size.height - 26,
      )
      ..lineTo(size.width, 0)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// Interactive rounded row for student profile details.
class _ProfileInfoRow extends StatelessWidget {
  const _ProfileInfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _InteractiveInfoTile(
      icon: icon,
      label: label,
      value: value,
      onTap: onTap,
    );
  }
}

/// Reusable interactive contact row with a blue circular icon, label, and value.
class ContactRow extends StatelessWidget {
  const ContactRow({
    super.key,
    this.icon,
    this.iconBuilder,
    required this.label,
    required this.value,
    required this.onTap,
  }) : assert(icon != null || iconBuilder != null);

  final IconData? icon;
  final Widget Function(Color color)? iconBuilder;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _InteractiveInfoTile(
      icon: icon,
      iconBuilder: iconBuilder,
      label: label,
      value: value,
      onTap: onTap,
    );
  }
}

/// Shared interactive rounded tile with hover/press states and responsive sizing.
class _InteractiveInfoTile extends StatefulWidget {
  const _InteractiveInfoTile({
    this.icon,
    this.iconBuilder,
    required this.label,
    required this.value,
    required this.onTap,
  }) : assert(icon != null || iconBuilder != null);

  final IconData? icon;
  final Widget Function(Color color)? iconBuilder;
  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  State<_InteractiveInfoTile> createState() => _InteractiveInfoTileState();
}

class _InteractiveInfoTileState extends State<_InteractiveInfoTile> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final bool isActive = _isHovered || _isPressed;
    final bool isCompact = MediaQuery.sizeOf(context).width < 360;
    final double badgeSize = isCompact ? 36 : 40;
    final double iconSize = isCompact ? 17 : 19;
    final Color iconColor =
        isActive ? Colors.white : _ProfileCardScreenState._royalBlue;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _isPressed ? 0.985 : 1.0,
          duration: const Duration(milliseconds: 130),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 11 : 13,
              vertical: isCompact ? 10 : 11,
            ),
            decoration: BoxDecoration(
              color: isActive
                  ? _ProfileCardScreenState._rowHoverSurface
                  : _ProfileCardScreenState._rowSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isActive
                    ? _ProfileCardScreenState._skyBlue
                    : _ProfileCardScreenState._cardBorder,
              ),
            ),
            child: Row(
              children: [
                // Blue circular icon badge
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: badgeSize,
                  height: badgeSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive
                        ? _ProfileCardScreenState._royalBlue
                        : _ProfileCardScreenState._iconCircleBg,
                    border: Border.all(
                      color: isActive
                          ? _ProfileCardScreenState._royalBlue
                          : _ProfileCardScreenState._skyBlue,
                    ),
                  ),
                  child: Center(
                    child: widget.iconBuilder != null
                        ? widget.iconBuilder!(iconColor)
                        : Icon(
                            widget.icon,
                            size: iconSize,
                            color: iconColor,
                          ),
                  ),
                ),
                SizedBox(width: isCompact ? 10 : 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        softWrap: true,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: _ProfileCardScreenState._mutedNavyText,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.value,
                        softWrap: true,
                        style: TextStyle(
                          fontSize: isCompact ? 13.5 : 14.2,
                          fontWeight: FontWeight.w700,
                          color: _ProfileCardScreenState._darkNavyText,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Light blue horizontal divider accented with a centered heart icon.
class _HeartDivider extends StatelessWidget {
  const _HeartDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1.4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0x00B9D9FF),
                  _ProfileCardScreenState._skyBlue,
                ],
              ),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Icon(
            Icons.favorite_rounded,
            size: 16,
            color: _ProfileCardScreenState._royalBlue,
          ),
        ),
        Expanded(
          child: Container(
            height: 1.4,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _ProfileCardScreenState._skyBlue,
                  Color(0x00B9D9FF),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Curved light-blue footer displaying quote text and circular social icons.
class _CurvedBlueFooter extends StatelessWidget {
  const _CurvedBlueFooter({
    required this.quote,
    required this.onGitHubTap,
    required this.onLinkedInTap,
    required this.onEmailTap,
  });

  final String quote;
  final VoidCallback onGitHubTap;
  final VoidCallback onLinkedInTap;
  final VoidCallback onEmailTap;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _FooterArchClipper(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 22),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE6F1FF),
              Color(0xFFD7E9FF),
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              quote,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.italic,
                color: _ProfileCardScreenState._darkNavyText,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SocialCircleButton(
                  tooltip: 'GitHub',
                  onTap: onGitHubTap,
                  child: const CustomPaint(
                    size: Size(20, 20),
                    painter: _GitHubMarkPainter(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 16),
                _SocialCircleButton(
                  tooltip: 'LinkedIn',
                  onTap: onLinkedInTap,
                  child: const Text(
                    'in',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      height: 1.0,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                _SocialCircleButton(
                  tooltip: 'Email',
                  onTap: onEmailTap,
                  child: const Icon(
                    Icons.email_rounded,
                    size: 19,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Gentle upward curve along the top edge of the light-blue footer.
class _FooterArchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path()
      ..moveTo(0, 20)
      ..quadraticBezierTo(size.width * 0.5, -12, size.width, 20)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// Circular Royal Blue social icon button with hover and press feedback.
class _SocialCircleButton extends StatefulWidget {
  const _SocialCircleButton({
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  final String tooltip;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<_SocialCircleButton> createState() => _SocialCircleButtonState();
}

class _SocialCircleButtonState extends State<_SocialCircleButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: Semantics(
        button: true,
        label: widget.tooltip,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: GestureDetector(
            onTapDown: (_) => setState(() => _isPressed = true),
            onTapUp: (_) => setState(() => _isPressed = false),
            onTapCancel: () => setState(() => _isPressed = false),
            onTap: widget.onTap,
            child: AnimatedScale(
              scale: _isPressed ? 0.92 : (_isHovered ? 1.07 : 1.0),
              duration: const Duration(milliseconds: 140),
              curve: Curves.easeOut,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _isHovered
                        ? const [
                            Color(0xFF287EEB),
                            _ProfileCardScreenState._royalBlue,
                          ]
                        : const [
                            _ProfileCardScreenState._royalBlue,
                            _ProfileCardScreenState._deepBlue,
                          ],
                  ),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.75),
                    width: 1.5,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x331769D2),
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Vector GitHub octocat silhouette painted without extra icon packages.
class _GitHubMarkPainter extends CustomPainter {
  const _GitHubMarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final double w = size.width;
    final double h = size.height;

    final Path path = Path()
      ..moveTo(w * 0.50, h * 0.08)
      ..cubicTo(w * 0.25, h * 0.08, w * 0.06, h * 0.28, w * 0.06, h * 0.53)
      ..cubicTo(w * 0.06, h * 0.72, w * 0.19, h * 0.89, w * 0.36, h * 0.94)
      ..cubicTo(w * 0.38, h * 0.95, w * 0.39, h * 0.93, w * 0.39, h * 0.91)
      ..lineTo(w * 0.39, h * 0.82)
      ..cubicTo(w * 0.27, h * 0.85, w * 0.24, h * 0.76, w * 0.24, h * 0.76)
      ..cubicTo(w * 0.22, h * 0.71, w * 0.19, h * 0.70, w * 0.19, h * 0.70)
      ..cubicTo(w * 0.15, h * 0.67, w * 0.20, h * 0.67, w * 0.20, h * 0.67)
      ..cubicTo(w * 0.24, h * 0.67, w * 0.27, h * 0.72, w * 0.27, h * 0.72)
      ..cubicTo(w * 0.31, h * 0.79, w * 0.37, h * 0.77, w * 0.39, h * 0.76)
      ..cubicTo(w * 0.40, h * 0.73, w * 0.41, h * 0.71, w * 0.42, h * 0.70)
      ..cubicTo(w * 0.32, h * 0.69, w * 0.22, h * 0.65, w * 0.22, h * 0.48)
      ..cubicTo(w * 0.22, h * 0.43, w * 0.24, h * 0.39, w * 0.27, h * 0.36)
      ..cubicTo(w * 0.26, h * 0.35, w * 0.25, h * 0.30, w * 0.27, h * 0.24)
      ..cubicTo(w * 0.27, h * 0.24, w * 0.31, h * 0.23, w * 0.39, h * 0.28)
      ..cubicTo(w * 0.43, h * 0.27, w * 0.46, h * 0.27, w * 0.50, h * 0.27)
      ..cubicTo(w * 0.54, h * 0.27, w * 0.57, h * 0.27, w * 0.61, h * 0.28)
      ..cubicTo(w * 0.69, h * 0.23, w * 0.73, h * 0.24, w * 0.73, h * 0.24)
      ..cubicTo(w * 0.75, h * 0.30, w * 0.74, h * 0.35, w * 0.73, h * 0.36)
      ..cubicTo(w * 0.76, h * 0.39, w * 0.78, h * 0.43, w * 0.78, h * 0.48)
      ..cubicTo(w * 0.78, h * 0.65, w * 0.68, h * 0.69, w * 0.58, h * 0.70)
      ..cubicTo(w * 0.59, h * 0.71, w * 0.61, h * 0.74, w * 0.61, h * 0.79)
      ..lineTo(w * 0.61, h * 0.91)
      ..cubicTo(w * 0.61, h * 0.93, w * 0.62, h * 0.95, w * 0.64, h * 0.94)
      ..cubicTo(w * 0.81, h * 0.89, w * 0.94, h * 0.72, w * 0.94, h * 0.53)
      ..cubicTo(w * 0.94, h * 0.28, w * 0.75, h * 0.08, w * 0.50, h * 0.08)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _GitHubMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}

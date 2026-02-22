import 'package:flutter/material.dart';
import 'account.dart';

void main() {
  runApp(const SaveIQApp());
}

class SaveIQApp extends StatelessWidget {
  const SaveIQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SaveIQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const LandingPage(),
    );
  }
}

// ─────────────────────────────────────────
// COLORS
// ─────────────────────────────────────────
class AppColors {
  static const heroBgTop = Color(0xFF0A1628);
  static const heroBgBottom = Color(0xFF0D2157);
  static const primaryBlue = Color(0xFF2563EB);
  static const lightBlue = Color(0xFF60A5FA);
  static const white = Colors.white;
  static const navText = Color(0xFF9CA3AF);
  static const featsBg = Color(0xFFF3F4F6);
  static const featsTitle = Color(0xFF111827);
  static const featsSubtitle = Color(0xFF6B7280);
  static const cardBg = Colors.white;
  static const cardBorder = Color(0xFFE5E7EB);
  static const accentBlue = Color(0xFFEFF6FF);
  static const accentGreen = Color(0xFFECFDF5);
  static const iconBlue = Color(0xFF2563EB);
  static const iconGreen = Color(0xFF16A34A);
}

// ─────────────────────────────────────────
// LANDING PAGE
// ─────────────────────────────────────────
class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            FeaturesSection(),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// HERO SECTION
// ─────────────────────────────────────────
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0A1628),
            Color(0xFF0D2157),
            Color(0xFF1a3a7a),
          ],
        ),
      ),
      child: Column(
        children: [
          _buildNavbar(),
          _buildHeroBody(context),
        ],
      ),
    );
  }

  Widget _buildNavbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.08), width: 1),
        ),
      ),
      child: Row(
        children: [
          // Logo
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.bolt, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 10),
              const Text(
                'SaveIQ',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Nav links
          ...[
            'Features',
            'Testimonials',
            'Pricing',
          ].map(
            (label) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                label,
                style: const TextStyle(
                  color: AppColors.navText,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Log in',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 20),
          // CTA Button
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Get Started Free',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBody(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 80),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left: Text + CTA
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                    ),
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white.withOpacity(0.06),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.bolt, color: AppColors.lightBlue, size: 16),
                      SizedBox(width: 6),
                      Text(
                        'AI-Powered Savings Engine',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                // Headline
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'Stop Overpaying.\n',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 52,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                          letterSpacing: -1,
                        ),
                      ),
                      TextSpan(
                        text: 'Start Saving.',
                        style: TextStyle(
                          color: AppColors.lightBlue,
                          fontSize: 52,
                          fontWeight: FontWeight.w800,
                          height: 1.15,
                          letterSpacing: -1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Subtitle
                const Text(
                  'SaveIQ analyzes your business expenses and finds real\nsavings opportunities — automatically.',
                  style: TextStyle(
                    color: Color(0xFFCBD5E1),
                    fontSize: 16,
                    height: 1.6,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 36),
                // Buttons
                Row(
                  children: [
                    ElevatedButton.icon(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateAccountPage()),
    );
  },
  icon: const SizedBox.shrink(),
  label: Row(
    children: const [
      Text(
        'See Your Savings in 5 Minutes',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      SizedBox(width: 8),
      Icon(Icons.arrow_forward, size: 18),
    ],
  ),
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryBlue,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 16,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
    elevation: 0,
  ),
),
                    const SizedBox(width: 14),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white38, width: 1.5),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Learn More',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 60),
          // Right: Dashboard mockup card
          Expanded(
            flex: 5,
            child: _buildDashboardCard(),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard() {
    return Container(
      height: 340,
      decoration: BoxDecoration(
        color: const Color(0xFF0A1225),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withOpacity(0.2),
            blurRadius: 60,
            spreadRadius: -10,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Background grid lines
            CustomPaint(
              painter: _GridPainter(),
              child: const SizedBox.expand(),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Savings Overview',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Real-time cost reduction analysis',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Stats row
                  Row(
                    children: [
                      _statChip('Total Saved', '\$48,200', AppColors.lightBlue),
                      const SizedBox(width: 12),
                      _statChip('This Month', '\$6,340', const Color(0xFF34D399)),
                      const SizedBox(width: 12),
                      _statChip('Opportunities', '12 found', const Color(0xFFFBBF24)),
                    ],
                  ),
                  const Spacer(),
                  // Chart bars
                  SizedBox(
                    height: 120,
                    child: CustomPaint(
                      painter: _ChartPainter(),
                      child: const SizedBox.expand(),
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

  Widget _statChip(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: color.withOpacity(0.7),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────
// CUSTOM PAINTERS
// ─────────────────────────────────────────
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.04)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final barData = [0.3, 0.5, 0.4, 0.7, 0.6, 0.85, 0.75, 0.9, 0.8, 1.0, 0.95, 0.88];
    final barW = (size.width - (barData.length - 1) * 6) / barData.length;

    for (int i = 0; i < barData.length; i++) {
      final barH = size.height * barData[i];
      final x = i * (barW + 6);
      final rect = Rect.fromLTWH(x, size.height - barH, barW, barH);
      final gradient = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [
          const Color(0xFF2563EB).withOpacity(0.9),
          const Color(0xFF60A5FA).withOpacity(0.5),
        ],
      );
      final paint = Paint()
        ..shader = gradient.createShader(rect)
        ..style = PaintingStyle.fill;
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          rect,
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        ),
        paint,
      );
    }

    // Trend line
    final linePaint = Paint()
      ..color = const Color(0xFF34D399)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    for (int i = 0; i < barData.length; i++) {
      final x = i * (barW + 6) + barW / 2;
      final y = size.height - (size.height * barData[i]);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(_) => false;
}

// ─────────────────────────────────────────
// FEATURES SECTION
// ─────────────────────────────────────────
class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  static const _features = [
    _FeatureData(
      icon: Icons.bar_chart_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF2563EB),
      title: 'Spend Analysis',
      description:
          'Get a crystal-clear breakdown of every dollar your business spends, categorized and compared to industry benchmarks.',
    ),
    _FeatureData(
      icon: Icons.lightbulb_outline_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF2563EB),
      title: 'Savings Opportunities',
      description:
          'AI-powered recommendations that show you exactly where to cut costs and how much you\'ll save.',
    ),
    _FeatureData(
      icon: Icons.people_outline_rounded,
      iconBg: Color(0xFFEFF6FF),
      iconColor: Color(0xFF2563EB),
      title: 'Supplier Optimization',
      description:
          'Identify overpriced vendors, find cheaper alternatives, and get negotiation scripts to lower your bills.',
    ),
    _FeatureData(
      icon: Icons.eco_outlined,
      iconBg: Color(0xFFECFDF5),
      iconColor: Color(0xFF16A34A),
      title: 'Carbon as a Bonus',
      description:
          'Every dollar saved reduces your carbon footprint. Track your environmental impact for free.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF3F4F6),
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 80),
      child: Column(
        children: [
          // Section label
          const Text(
            'FEATURES',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Everything you need to cut costs',
            style: TextStyle(
              color: AppColors.featsTitle,
              fontSize: 36,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 56),
          // Feature cards grid
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: _features
                .map(
                  (f) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: _FeatureCard(data: f),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _FeatureData {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String description;

  const _FeatureData({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.description,
  });
}

class _FeatureCard extends StatefulWidget {
  final _FeatureData data;
  const _FeatureCard({required this.data});

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.primaryBlue.withOpacity(0.3)
                : const Color(0xFFE5E7EB),
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppColors.primaryBlue.withOpacity(0.08),
                    blurRadius: 24,
                    spreadRadius: 0,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon box
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: widget.data.iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                widget.data.icon,
                color: widget.data.iconColor,
                size: 26,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              widget.data.title,
              style: const TextStyle(
                color: AppColors.featsTitle,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.data.description,
              style: const TextStyle(
                color: AppColors.featsSubtitle,
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'dart:math' as math;

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with TickerProviderStateMixin {
  bool _isSidebarOpen = true;
  int _selectedNavIndex = 0;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> _navItems = [
    {'icon': Icons.dashboard_rounded, 'label': 'Dashboard'},
    {'icon': Icons.bar_chart_rounded, 'label': 'Spend Analysis'},
    {'icon': Icons.lightbulb_outline_rounded, 'label': 'Savings Opportunities'},
    {'icon': Icons.storefront_outlined, 'label': 'Suppliers'},
    {'icon': Icons.description_outlined, 'label': 'Reports'},
    {'icon': Icons.eco_outlined, 'label': 'Carbon Tracker'},
    {'icon': Icons.settings_outlined, 'label': 'Settings'},
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Row(
        children: [
          // Sidebar
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: _isSidebarOpen ? 240 : 0,
            child: _buildSidebar(),
          ),
          // Main Content
          Expanded(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: _buildMainContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      color: const Color(0xFF0F1929),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B82F6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.bolt, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 10),
                const Text(
                  'SaveIQ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() => _isSidebarOpen = false),
                  child: const Icon(
                    Icons.chevron_left_rounded,
                    color: Color(0xFF6B7280),
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
          // Nav Items
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: List.generate(_navItems.length, (i) {
                  final isSelected = i == _selectedNavIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedNavIndex = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF1E3A5F)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _navItems[i]['icon'],
                            color: isSelected
                                ? const Color(0xFF3B82F6)
                                : const Color(0xFF6B7280),
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            _navItems[i]['label'],
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF9CA3AF),
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          // Log out
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: const [
                  Icon(
                    Icons.logout_rounded,
                    color: Color(0xFF6B7280),
                    size: 20,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Log out',
                    style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Column(
      children: [
        // Top bar
        Container(
          height: 56,
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              if (!_isSidebarOpen)
                GestureDetector(
                  onTap: () => setState(() => _isSidebarOpen = true),
                  child: const Icon(
                    Icons.chevron_right_rounded,
                    color: Color(0xFF6B7280),
                  ),
                ),
              const Spacer(),
              CircleAvatar(
                radius: 16,
                backgroundColor: const Color(0xFF3B82F6),
                child: const Text(
                  'JD',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Scrollable Content
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSavingsBanner(),
                const SizedBox(height: 20),
                _buildMetricCards(),
                const SizedBox(height: 20),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _buildSpendChart()),
                    const SizedBox(width: 20),
                    Expanded(child: _buildAIInsights()),
                  ],
                ),
                const SizedBox(height: 20),
                _buildWasteAreas(),
                const SizedBox(height: 20),
                _buildSavingsTimeline(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSavingsBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1929),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Text('💰', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    children: [
                      TextSpan(text: 'We found '),
                      TextSpan(
                        text: '\$4,200',
                        style: TextStyle(color: Color(0xFF22C55E)),
                      ),
                      TextSpan(text: ' in potential monthly savings'),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'For your business, based on current spending patterns',
                  style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Text(
              'See Breakdown',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            label: const Icon(Icons.arrow_forward_rounded, size: 18),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3B82F6),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCards() {
    final cards = [
      {
        'label': 'Total Monthly Spend',
        'value': '\$17,000',
        'sub': '▲ 3.2% vs last month',
        'subColor': const Color(0xFFF97316),
        'valueColor': Colors.black,
        'icon': Icons.attach_money_rounded,
        'highlight': false,
      },
      {
        'label': 'Identified Savings',
        'value': '\$4,200',
        'sub': '12 opportunities found',
        'subColor': const Color(0xFF6B7280),
        'valueColor': const Color(0xFF22C55E),
        'icon': Icons.lightbulb_outline_rounded,
        'highlight': false,
      },
      {
        'label': 'Savings Captured',
        'value': '\$1,850',
        'sub': 'This month',
        'subColor': const Color(0xFF6B7280),
        'valueColor': const Color(0xFF22C55E),
        'icon': Icons.trending_down_rounded,
        'highlight': false,
      },
      {
        'label': 'Carbon Reduced',
        'value': '340 kg',
        'sub': 'CO₂e this month',
        'subColor': const Color(0xFF16A34A),
        'valueColor': const Color(0xFF16A34A),
        'icon': Icons.eco_outlined,
        'highlight': true,
      },
    ];

    return Row(
      children: cards.map((card) {
        final isHighlight = card['highlight'] as bool;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(
              right: card != cards.last ? 16 : 0,
            ),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isHighlight
                  ? const Color(0xFFF0FDF4)
                  : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: isHighlight
                  ? Border.all(color: const Color(0xFFBBF7D0), width: 1.5)
                  : null,
              boxShadow: [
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      card['label'] as String,
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(
                      card['icon'] as IconData,
                      color: const Color(0xFF9CA3AF),
                      size: 18,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  card['value'] as String,
                  style: TextStyle(
                    color: card['valueColor'] as Color,
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  card['sub'] as String,
                  style: TextStyle(
                    color: card['subColor'] as Color,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSpendChart() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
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
          const Text(
            'Monthly Spend by Category',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(height: 200, child: _SpendBarChart()),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            children: [
              _legend(const Color(0xFF2563EB), 'Software'),
              _legend(const Color(0xFF60A5FA), 'Marketing'),
              _legend(const Color(0xFF9CA3AF), 'Utilities'),
              _legend(const Color(0xFFD1D5DB), 'Logistics'),
              _legend(const Color(0xFFE5E7EB), 'Office'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legend(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
      ],
    );
  }

  Widget _buildAIInsights() {
    final insights = [
      'Your SaaS subscriptions are 40% above average for your industry',
      '3 duplicate software tools detected — consolidation could save \$420/mo',
      'Utility costs spiked 15% this month vs. last',
      'Top supplier raised prices 8% — alternatives available',
      'Annual billing switch on 5 tools could save \$840/mo',
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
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
          Row(
            children: const [
              Icon(Icons.lightbulb_outline_rounded, color: Color(0xFF3B82F6), size: 20),
              SizedBox(width: 8),
              Text(
                'AI Insights',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...insights.map(
            (insight) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Color(0xFF3B82F6),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      insight,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF374151),
                        height: 1.4,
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

  Widget _buildWasteAreas() {
    final areas = [
      {
        'title': 'SaaS Subscriptions',
        'overage': '+\$1,840/mo',
        'spend': '\$4,140/mo',
        'benchmark': '\$2,300/mo',
        'pct': '80% above industry average',
      },
      {
        'title': 'Cloud Infrastructure',
        'overage': '+\$1,200/mo',
        'spend': '\$3,000/mo',
        'benchmark': '\$1,800/mo',
        'pct': '67% above industry average',
      },
      {
        'title': 'Office Supplies',
        'overage': '+\$680/mo',
        'spend': '\$1,480/mo',
        'benchmark': '\$800/mo',
        'pct': '85% above industry average',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Biggest Waste Areas',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: areas.map((area) {
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: area != areas.last ? 16 : 0),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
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
                    Row(
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          color: Color(0xFFF59E0B),
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          area['title']!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      area['overage']!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFEF4444),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your spend: ${area['spend']} • Benchmark: ${area['benchmark']}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    Text(
                      area['pct']!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Fix This',
                          style: TextStyle(
                            color: Color(0xFF374151),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSavingsTimeline() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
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
          const Text(
            'Projected Savings Timeline',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(height: 200, child: _SavingsLineChart()),
        ],
      ),
    );
  }
}

// ─── Bar Chart Widget ─────────────────────────────────────────────────────────
class _SpendBarChart extends StatelessWidget {
  final List<String> months = const ['Aug', 'Sep', 'Oct', 'Nov', 'Dec', 'Jan'];
  final List<List<double>> data = const [
    [4200, 3100, 1800, 1400, 1100],
    [3200, 2800, 2200, 1600, 1200],
    [4500, 2900, 1900, 1500, 1000],
    [4300, 3300, 2000, 1700, 1300],
    [4700, 3800, 2100, 1800, 1400],
    [4800, 3200, 2300, 2000, 1600],
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxVal = 6000.0;
        final barGroupWidth = constraints.maxWidth / months.length;
        final barColors = [
          const Color(0xFF2563EB),
          const Color(0xFF60A5FA),
          const Color(0xFFBFDBFE),
          const Color(0xFFD1D5DB),
          const Color(0xFFE5E7EB),
        ];

        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(months.length, (i) {
            return SizedBox(
              width: barGroupWidth,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(data[i].length, (j) {
                      final height = (data[i][j] / maxVal) * 160;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 1),
                        child: Container(
                          width: 8,
                          height: height,
                          decoration: BoxDecoration(
                            color: barColors[j],
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(3),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    months[i],
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF9CA3AF),
                    ),
                  ),
                ],
              ),
            );
          }),
        );
      },
    );
  }
}

// ─── Line Chart Widget ────────────────────────────────────────────────────────
class _SavingsLineChart extends StatelessWidget {
  const _SavingsLineChart();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SavingsLinePainter(),
      size: Size.infinite,
    );
  }
}

class _SavingsLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final months = ['Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec', "Jan '27"];
    final values = [0.0, 1200, 2500, 4000, 5800, 8000, 10500, 13200, 16200, 19500, 22000, 24500];
    final maxVal = 24000.0;

    final gridPaint = Paint()
      ..color = const Color(0xFFE5E7EB)
      ..strokeWidth = 1;

    // Grid lines
    for (int i = 0; i <= 4; i++) {
      final y = size.height * 0.9 - (size.height * 0.85 * i / 4);
      canvas.drawLine(Offset(40, y), Offset(size.width, y), gridPaint);

      final label = '\$${(6 * i)}k';
      final tp = TextPainter(
        text: TextSpan(
          text: label,
          style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - 6));
    }

    // Line
    final linePaint = Paint()
      ..color = const Color(0xFF22C55E)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    final n = values.length;

    for (int i = 0; i < n; i++) {
      final x = 40 + (size.width - 40) * i / (n - 1);
      final y = size.height * 0.9 - (values[i] / maxVal) * size.height * 0.85;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    // Fill gradient
    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height * 0.9);
    fillPath.lineTo(40, size.height * 0.9);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF22C55E).withOpacity(0.15),
          const Color(0xFF22C55E).withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);

    // Month labels
    for (int i = 0; i < n; i++) {
      final x = 40 + (size.width - 40) * i / (n - 1);
      final tp = TextPainter(
        text: TextSpan(
          text: months[i],
          style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, size.height - 14));
    }

    // Tooltip at Mar
    const marIdx = 1;
    final marX = 40 + (size.width - 40) * marIdx / (n - 1);
    final marY = size.height * 0.9 - (values[marIdx] / maxVal) * size.height * 0.85;

    // Dot
    canvas.drawCircle(
      Offset(marX, marY),
      5,
      Paint()..color = const Color(0xFF22C55E),
    );

    // Tooltip box
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(marX - 10, marY - 56, 80, 46),
      const Radius.circular(8),
    );
    canvas.drawRRect(rect, Paint()..color = Colors.white);
    canvas.drawRRect(
      rect,
      Paint()
        ..color = const Color(0xFFE5E7EB)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    final ttTitle = TextPainter(
      text: const TextSpan(
        text: 'Mar',
        style: TextStyle(
          color: Color(0xFF111827),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    ttTitle.paint(canvas, Offset(marX - 2, marY - 52));

    final ttVal = TextPainter(
      text: const TextSpan(
        text: ': \$1,200',
        style: TextStyle(color: Color(0xFF22C55E), fontSize: 12, fontWeight: FontWeight.w600),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    ttVal.paint(canvas, Offset(marX - 2, marY - 36));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
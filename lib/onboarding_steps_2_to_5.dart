import 'package:flutter/material.dart';
import 'dart:math';
import 'dashboard_page.dart'; // ← ADD THIS LINE
// ─────────────────────────────────────────
// SHARED WIDGETS
// ─────────────────────────────────────────

Widget saveIQLogo() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: const Color(0xFF2563EB),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(Icons.bolt, color: Colors.white, size: 26),
      ),
      const SizedBox(width: 10),
      const Text(
        'SaveIQ',
        style: TextStyle(
          color: Color(0xFF111827),
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.4,
        ),
      ),
    ],
  );
}

Widget progressBar(int step) {
  return SizedBox(
    width: 560,
    child: Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: step / 5,
            minHeight: 6,
            backgroundColor: const Color(0xFFE5E7EB),
            valueColor:
                const AlwaysStoppedAnimation<Color>(Color(0xFF2563EB)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Step $step of 5',
          style: const TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

Widget navButtons({
  required BuildContext context,
  required VoidCallback onContinue,
  bool showBack = true,
  String continueLabel = 'Continue',
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      if (showBack)
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            'Back',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        )
      else
        const SizedBox(),
      ElevatedButton(
        onPressed: onContinue,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),
          foregroundColor: Colors.white,
          elevation: 0,
          padding:
              const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          continueLabel,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}

// ─────────────────────────────────────────
// STEP 2 — What do you spend on?
// ─────────────────────────────────────────

class OnboardingStep2Page extends StatefulWidget {
  const OnboardingStep2Page({super.key});

  @override
  State<OnboardingStep2Page> createState() => _OnboardingStep2PageState();
}

class _OnboardingStep2PageState extends State<OnboardingStep2Page> {
  final List<_SpendCategory> _categories = [
    _SpendCategory(icon: Icons.lightbulb_outline, label: 'Utilities'),
    _SpendCategory(icon: Icons.business_outlined, label: 'Rent & Office'),
    _SpendCategory(icon: Icons.badge_outlined, label: 'Salaries'),
    _SpendCategory(icon: Icons.desktop_mac_outlined, label: 'Software & Subs'),
    _SpendCategory(icon: Icons.campaign_outlined, label: 'Marketing'),
    _SpendCategory(icon: Icons.local_shipping_outlined, label: 'Logistics'),
    _SpendCategory(icon: Icons.inventory_2_outlined, label: 'Raw Materials'),
    _SpendCategory(icon: Icons.flight_outlined, label: 'Travel'),
    _SpendCategory(icon: Icons.monetization_on_outlined, label: 'Other'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              saveIQLogo(),
              const SizedBox(height: 24),
              progressBar(2),
              const SizedBox(height: 20),
              Container(
                width: 560,
                padding: const EdgeInsets.all(36),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 30,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'What do you spend on?',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Select all that apply',
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // 3-column grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.3,
                      ),
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final cat = _categories[index];
                        return _SpendTile(
                          category: cat,
                          onTap: () =>
                              setState(() => cat.selected = !cat.selected),
                        );
                      },
                    ),
                    const SizedBox(height: 28),
                    navButtons(
                      context: context,
                      onContinue: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const OnboardingStep3Page()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpendCategory {
  final IconData icon;
  final String label;
  bool selected;
  _SpendCategory(
      {required this.icon, required this.label, this.selected = false});
}

class _SpendTile extends StatelessWidget {
  final _SpendCategory category;
  final VoidCallback onTap;

  const _SpendTile({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          color: category.selected
              ? const Color(0xFFEFF6FF)
              : const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: category.selected
                ? const Color(0xFF2563EB)
                : const Color(0xFFE5E7EB),
            width: category.selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              category.icon,
              size: 26,
              color: category.selected
                  ? const Color(0xFF2563EB)
                  : const Color(0xFF6B7280),
            ),
            const SizedBox(height: 8),
            Text(
              category.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: category.selected
                    ? const Color(0xFF2563EB)
                    : const Color(0xFF374151),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// STEP 3 — Connect your data
// ─────────────────────────────────────────

class OnboardingStep3Page extends StatefulWidget {
  const OnboardingStep3Page({super.key});

  @override
  State<OnboardingStep3Page> createState() => _OnboardingStep3PageState();
}

class _OnboardingStep3PageState extends State<OnboardingStep3Page> {
  int? _selectedIndex;

  final _dataSources = [
    _DataSource(
        icon: Icons.upload_outlined,
        title: 'Upload Bank Statement',
        subtitle: 'CSV or PDF file'),
    _DataSource(
        icon: Icons.description_outlined,
        title: 'Connect QuickBooks',
        subtitle: 'Auto-sync transactions'),
    _DataSource(
        icon: Icons.description_outlined,
        title: 'Connect Xero',
        subtitle: 'Auto-sync transactions'),
    _DataSource(
        icon: Icons.table_chart_outlined,
        title: 'Google Sheets',
        subtitle: 'Import spreadsheet'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              saveIQLogo(),
              const SizedBox(height: 24),
              progressBar(3),
              const SizedBox(height: 20),
              Container(
                width: 560,
                padding: const EdgeInsets.all(36),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 30,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Connect your data',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Choose how to import your financial data',
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Data source rows
                    ...List.generate(_dataSources.length, (index) {
                      final ds = _dataSources[index];
                      final isSelected = _selectedIndex == index;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedIndex = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 16),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFEFF6FF)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF2563EB)
                                  : const Color(0xFFE5E7EB),
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(ds.icon,
                                    color: const Color(0xFF2563EB),
                                    size: 20),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ds.title,
                                      style: const TextStyle(
                                        color: Color(0xFF111827),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      ds.subtitle,
                                      style: const TextStyle(
                                        color: Color(0xFF6B7280),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              OutlinedButton(
                                onPressed: () =>
                                    setState(() => _selectedIndex = index),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFF374151),
                                  side: const BorderSide(
                                      color: Color(0xFFD1D5DB)),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18, vertical: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text('Connect',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13)),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 4),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const OnboardingStep4Page()),
                        );
                      },
                      child: const Text(
                        "I'll do this later",
                        style: TextStyle(
                          color: Color(0xFF2563EB),
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    navButtons(
                      context: context,
                      onContinue: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const OnboardingStep4Page()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DataSource {
  final IconData icon;
  final String title;
  final String subtitle;
  const _DataSource(
      {required this.icon, required this.title, required this.subtitle});
}

// ─────────────────────────────────────────
// STEP 4 — Set your savings goal
// ─────────────────────────────────────────

class OnboardingStep4Page extends StatefulWidget {
  const OnboardingStep4Page({super.key});

  @override
  State<OnboardingStep4Page> createState() => _OnboardingStep4PageState();
}

class _OnboardingStep4PageState extends State<OnboardingStep4Page> {
  double _goal = 5000;
  final double _min = 500;
  final double _max = 50000;

  String _formatAmount(double value) {
    if (value >= 1000) {
      return '\$${(value / 1000).toStringAsFixed(value % 1000 == 0 ? 0 : 1)}K';
    }
    return '\$${value.toInt()}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              saveIQLogo(),
              const SizedBox(height: 24),
              progressBar(4),
              const SizedBox(height: 20),
              Container(
                width: 560,
                padding: const EdgeInsets.all(36),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 30,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Set your savings goal',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'How much do you want to save each month?',
                      style: TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 40),
                    // Big amount display
                    Center(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  '\$${_goal.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}',
                              style: const TextStyle(
                                color: Color(0xFF16A34A),
                                fontSize: 42,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1,
                              ),
                            ),
                            const TextSpan(
                              text: '/mo',
                              style: TextStyle(
                                color: Color(0xFF6B7280),
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Slider
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: const Color(0xFF2563EB),
                        inactiveTrackColor: const Color(0xFFE5E7EB),
                        thumbColor: Colors.white,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 12,
                        ),
                        overlayColor:
                            const Color(0xFF2563EB).withOpacity(0.15),
                        trackHeight: 6,
                      ),
                      child: Slider(
                        value: _goal,
                        min: _min,
                        max: _max,
                        divisions: 99,
                        onChanged: (v) => setState(() => _goal = v),
                      ),
                    ),
                    // Range labels
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('\$500/mo',
                            style: TextStyle(
                                color: Color(0xFF9CA3AF), fontSize: 12)),
                        Text('\$50,000/mo',
                            style: TextStyle(
                                color: Color(0xFF9CA3AF), fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 36),
                    navButtons(
                      context: context,
                      onContinue: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const OnboardingStep5Page()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// STEP 5 — Ready to analyze!
// ─────────────────────────────────────────

class OnboardingStep5Page extends StatelessWidget {
  const OnboardingStep5Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            saveIQLogo(),
            const SizedBox(height: 24),
            progressBar(5),
            const SizedBox(height: 20),
            Container(
              width: 560,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 36),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 30,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Big bolt icon
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.bolt,
                      color: Color(0xFF2563EB),
                      size: 36,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Ready to analyze!',
                    style: TextStyle(
                      color: Color(0xFF111827),
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "We'll scan your data and find savings opportunities.",
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                 ElevatedButton(
  onPressed: () {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => const DashboardPage(),
      ),
      (Route<dynamic> route) => false,
    );
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF2563EB),
    foregroundColor: Colors.white,
    elevation: 0,
    padding: const EdgeInsets.symmetric(
        horizontal: 48, vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  ),
  child: const Text(
    'Start Analysis',
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
    ),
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
}
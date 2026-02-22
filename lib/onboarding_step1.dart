import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'onboarding_steps_2_to_5.dart';

class OnboardingStep1Page extends StatefulWidget {
  const OnboardingStep1Page({super.key});

  @override
  State<OnboardingStep1Page> createState() => _OnboardingStep1PageState();
}

class _OnboardingStep1PageState extends State<OnboardingStep1Page> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _employeesController = TextEditingController();
  final _countryController = TextEditingController(text: 'United States');

  String? _selectedIndustry;
  String? _selectedRevenueRange;

  final List<String> _industries = [
    'Technology',
    'Retail',
    'Healthcare',
    'Finance',
    'Manufacturing',
    'Education',
    'Hospitality',
    'Real Estate',
    'Transportation',
    'Other',
  ];

  final List<String> _revenueRanges = [
    'Under \$10K/month',
    '\$10K – \$50K/month',
    '\$50K – \$100K/month',
    '\$100K – \$500K/month',
    '\$500K – \$1M/month',
    'Over \$1M/month',
  ];

  @override
  void dispose() {
    _businessNameController.dispose();
    _employeesController.dispose();
    _countryController.dispose();
    super.dispose();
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
              // ── Logo ──
              Row(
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
              ),

              const SizedBox(height: 24),

              // ── Progress bar ──
              SizedBox(
                width: 560,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 1 / 5,
                        minHeight: 6,
                        backgroundColor: const Color(0xFFE5E7EB),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF2563EB),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Center(
                      child: Text(
                        'Step 1 of 5',
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ── Card ──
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
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Heading
                      const Text(
                        'Tell us about your business',
                        style: TextStyle(
                          color: Color(0xFF111827),
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Business Name
                      _buildLabel('Business Name'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _businessNameController,
                        hint: 'Acme Corp',
                        validator: (v) => v == null || v.isEmpty
                            ? 'Enter your business name'
                            : null,
                      ),

                      const SizedBox(height: 20),

                      // Industry dropdown
                      _buildLabel('Industry'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        value: _selectedIndustry,
                        hint: 'Select industry',
                        items: _industries,
                        onChanged: (v) =>
                            setState(() => _selectedIndustry = v),
                        validator: (v) =>
                            v == null ? 'Please select an industry' : null,
                      ),

                      const SizedBox(height: 20),

                      // Number of Employees
                      _buildLabel('Number of Employees'),
                      const SizedBox(height: 8),
                      _buildNumberField(
                        controller: _employeesController,
                        hint: '25',
                        validator: (v) => v == null || v.isEmpty
                            ? 'Enter number of employees'
                            : null,
                      ),

                      const SizedBox(height: 20),

                      // Monthly Revenue Range
                      _buildLabel('Monthly Revenue Range'),
                      const SizedBox(height: 8),
                      _buildDropdown(
                        value: _selectedRevenueRange,
                        hint: 'Select range',
                        items: _revenueRanges,
                        onChanged: (v) =>
                            setState(() => _selectedRevenueRange = v),
                        validator: (v) =>
                            v == null ? 'Please select a revenue range' : null,
                      ),

                      const SizedBox(height: 20),

                      // Country
                      _buildLabel('Country'),
                      const SizedBox(height: 8),
                      _buildTextField(
                        controller: _countryController,
                        hint: 'India',
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Enter your country' : null,
                      ),

                      const SizedBox(height: 32),

                      // ── Back / Continue buttons ──
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Back
                          OutlinedButton(
                            onPressed: () => Navigator.pop(context),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF6B7280),
                              side: const BorderSide(
                                color: Color(0xFFD1D5DB),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 28,
                                vertical: 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Back',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          // Continue
                          ElevatedButton(
  onPressed: () {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingStep2Page()),
      );
    }
  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2563EB),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 36,
                                vertical: 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Continue',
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Label ──
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF111827),
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // ── Text field ──
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      style: const TextStyle(color: Color(0xFF111827), fontSize: 14),
      decoration: _inputDecoration(hint),
    );
  }

  // ── Number field with up/down arrows ──
  Widget _buildNumberField({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      style: const TextStyle(color: Color(0xFF111827), fontSize: 14),
      decoration: _inputDecoration(hint).copyWith(
        suffixIcon: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                final current = int.tryParse(controller.text) ?? 0;
                controller.text = (current + 1).toString();
              },
              child: const Icon(Icons.keyboard_arrow_up,
                  size: 18, color: Color(0xFF9CA3AF)),
            ),
            GestureDetector(
              onTap: () {
                final current = int.tryParse(controller.text) ?? 0;
                if (current > 0) {
                  controller.text = (current - 1).toString();
                }
              },
              child: const Icon(Icons.keyboard_arrow_down,
                  size: 18, color: Color(0xFF9CA3AF)),
            ),
          ],
        ),
      ),
    );
  }

  // ── Dropdown ──
  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required void Function(String?) onChanged,
    String? Function(String?)? validator,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      validator: validator,
      onChanged: onChanged,
      icon: const Icon(Icons.keyboard_arrow_down,
          color: Color(0xFF6B7280), size: 20),
      decoration: _inputDecoration(hint),
      style: const TextStyle(color: Color(0xFF111827), fontSize: 14),
      dropdownColor: Colors.white,
      borderRadius: BorderRadius.circular(10),
      items: items
          .map(
            (item) => DropdownMenuItem(
              value: item,
              child: Text(item),
            ),
          )
          .toList(),
    );
  }

  // ── Shared input decoration ──
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
      filled: true,
      fillColor: const Color(0xFFF9FAFB),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFEF4444)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
      ),
    );
  }
}
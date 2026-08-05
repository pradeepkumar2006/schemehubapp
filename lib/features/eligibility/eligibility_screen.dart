import 'dart:async';
import 'package:flutter/material.dart';
import 'package:schemehub_app/features/schemes/scheme_details_screen.dart';

enum EligibilityState { form, loading, results, error, empty }

class EligibilityScreen extends StatefulWidget {
  const EligibilityScreen({super.key});

  @override
  State<EligibilityScreen> createState() => _EligibilityScreenState();
}

class _EligibilityScreenState extends State<EligibilityScreen> {
  static const Color pineColor = Color(0xFF00311F);
  static const Color milkColor = Color(0xFFFDFCF0);
  static const Color accentOrange = Color(0xFFEC5E27);

  EligibilityState _currentState = EligibilityState.form;
  
  // Loading texts
  final List<String> _loadingMessages = [
    "Scanning Central Government Schemes...",
    "Filtering by your state policies...",
    "Matching income & category criteria...",
    "Finalizing your personalized results..."
  ];
  int _currentLoadingIndex = 0;
  Timer? _loadingTimer;

  // Form State
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _occupationController = TextEditingController();
  
  String? _selectedGender;
  String? _selectedCategory;
  String? _selectedDisability = "No";
  String? _selectedMaritalStatus;
  
  String? _selectedIncome;
  String? _selectedEducation;
  String? _selectedState;

  final List<String> _states = [
    'Tamil Nadu', 'Kerala', 'Karnataka', 'Maharashtra', 'Delhi', 'Uttar Pradesh'
  ];
  final List<String> _categories = ['General', 'OBC', 'SC', 'ST', 'EWS'];
  final List<String> _educationLevels = [
    'Below 10th', '10th/12th', 'Undergraduate', 'Postgraduate', 'Not applicable'
  ];

  @override
  void dispose() {
    _ageController.dispose();
    _occupationController.dispose();
    _loadingTimer?.cancel();
    super.dispose();
  }

  void _runEligibilityCheck() {
    if (_ageController.text.isEmpty || _selectedState == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in at least Age and State.")),
      );
      return;
    }

    // Mock specific states based on age input for demonstration
    if (_ageController.text == "999") {
      setState(() => _currentState = EligibilityState.error);
      return;
    }
    if (_ageController.text == "0") {
      setState(() => _currentState = EligibilityState.empty);
      return;
    }

    setState(() {
      _currentState = EligibilityState.loading;
      _currentLoadingIndex = 0;
    });

    _loadingTimer = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      if (_currentLoadingIndex < _loadingMessages.length - 1) {
        setState(() {
          _currentLoadingIndex++;
        });
      } else {
        timer.cancel();
        setState(() {
          _currentState = EligibilityState.results;
        });
      }
    });
  }

  void _resetForm() {
    setState(() {
      _currentState = EligibilityState.form;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: milkColor,
      appBar: AppBar(
        backgroundColor: milkColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: pineColor),
        title: const Text(
          "Check your eligibility",
          style: TextStyle(color: pineColor, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    switch (_currentState) {
      case EligibilityState.form:
        return _buildForm();
      case EligibilityState.loading:
        return _buildLoading();
      case EligibilityState.results:
        return _buildResults();
      case EligibilityState.error:
        return _buildError();
      case EligibilityState.empty:
        return _buildEmpty();
    }
  }

  // =================== 1. FORM STATE ===================
  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Answer a few questions — AI matches you against every scheme in the database.",
            style: TextStyle(color: Colors.black87, fontSize: 15, height: 1.4),
          ),
          const SizedBox(height: 24),
          
          // Card 1: About You
          const Text("1. About You", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField("Age", _ageController, TextInputType.number, icon: Icons.cake),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildDropdownField("Gender", ['Male', 'Female', 'Transgender'], _selectedGender, (val) => setState(() => _selectedGender = val)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildDropdownField("Category", _categories, _selectedCategory, (val) => setState(() => _selectedCategory = val)),
                const SizedBox(height: 16),
                _buildDropdownField("Marital Status", ['Single', 'Married', 'Widow', 'Divorced'], _selectedMaritalStatus, (val) => setState(() => _selectedMaritalStatus = val)),
                const SizedBox(height: 16),
                _buildDropdownField("Differently Abled (Divyangjan)?", ['Yes', 'No'], _selectedDisability, (val) => setState(() => _selectedDisability = val)),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Card 2: Income & Education
          const Text("2. Income & Education", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Annual family income (₹)", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: pineColor)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ['Below 1L', '1L - 2.5L', '2.5L - 8L', 'Above 8L'].map((income) {
                    final isSelected = _selectedIncome == income;
                    return ChoiceChip(
                      label: Text(income),
                      selected: isSelected,
                      onSelected: (val) => setState(() => _selectedIncome = val ? income : null),
                      selectedColor: pineColor.withValues(alpha: 0.15),
                      backgroundColor: Colors.grey.shade100,
                      labelStyle: TextStyle(color: isSelected ? pineColor : Colors.black87, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
                      side: BorderSide(color: isSelected ? pineColor : Colors.transparent),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                _buildDropdownField("Education level", _educationLevels, _selectedEducation, (val) => setState(() => _selectedEducation = val)),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: _buildDropdownField("State", _states, _selectedState, (val) => setState(() => _selectedState = val)),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => setState(() => _selectedState = 'Tamil Nadu'), // Mock auto-detect
                      icon: const Icon(Icons.my_location, color: accentOrange),
                      tooltip: "Use my location",
                    )
                  ],
                ),
                const SizedBox(height: 16),
                _buildTextField("Occupation / student status", _occupationController, TextInputType.text, icon: Icons.work),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: pineColor,
                foregroundColor: milkColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _runEligibilityCheck,
              child: const Text("Check Eligibility", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  // Helper form builders
  Widget _buildTextField(String label, TextEditingController controller, TextInputType type, {IconData? icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: pineColor)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: type,
          decoration: InputDecoration(
            prefixIcon: icon != null ? Icon(icon, color: pineColor, size: 20) : null,
            filled: true,
            fillColor: milkColor,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.1))),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.1))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: pineColor)),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(String label, List<String> items, String? selectedValue, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: pineColor)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: milkColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black.withValues(alpha: 0.1)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: selectedValue,
              hint: const Text("Select"),
              items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  // =================== 2. LOADING STATE ===================
  Widget _buildLoading() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: pineColor),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20)],
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: accentOrange),
                  const SizedBox(width: 16),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: Text(
                        _loadingMessages[_currentLoadingIndex],
                        key: ValueKey<int>(_currentLoadingIndex),
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: pineColor),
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

  // =================== 3. RESULTS STATE ===================
  Widget _buildResults() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: pineColor.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: pineColor.withValues(alpha: 0.1)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 32),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("Eligible: 8 schemes", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: pineColor)),
                          const SizedBox(height: 4),
                          Text("Based on your provided details.", style: TextStyle(color: Colors.black.withValues(alpha: 0.6), fontSize: 14)),
                        ],
                      )
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                const Row(
                  children: [
                    Icon(Icons.star, color: accentOrange, size: 20),
                    SizedBox(width: 8),
                    Text("Perfect Matches (6)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor)),
                  ],
                ),
                const SizedBox(height: 12),
                _buildMockResultCard("PM Kisan Samman Nidhi", "Agriculture", "₹6,000 / year"),
                _buildMockResultCard("National Scholarship Portal 2026", "Education", "₹50,000 Grant"),
                
                const SizedBox(height: 24),
                
                const Row(
                  children: [
                    Icon(Icons.adjust, color: Colors.blue, size: 20),
                    SizedBox(width: 8),
                    Text("Partial Matches (2)", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor)),
                  ],
                ),
                const SizedBox(height: 12),
                _buildMockResultCard("Startup India Seed Fund", "Business", "Up to ₹50 Lakhs", missingCritera: "Requires registered DPIIT Startup"),
              ],
            ),
          ),
        ),
        
        // Save profile prompt & Disclaimer footer
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -4))],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.person_add_alt_1, color: pineColor),
                  const SizedBox(width: 12),
                  const Expanded(child: Text("Don't want to type this again?", style: TextStyle(fontWeight: FontWeight.bold))),
                  TextButton(onPressed: () {}, child: const Text("Save Profile", style: TextStyle(color: accentOrange, fontWeight: FontWeight.bold))),
                ],
              ),
              const Divider(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.black45),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Eligibility results are AI-generated guidance, not a final decision. Always confirm on the scheme's official page before applying.",
                      style: TextStyle(color: Colors.black.withValues(alpha: 0.5), fontSize: 11, height: 1.4),
                    ),
                  ),
                ],
              ),
            ],
          ),
        )
      ],
    );
  }

  Widget _buildMockResultCard(String title, String category, String amount, {String? missingCritera}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SchemeDetailsScreen(title: title)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(category, style: TextStyle(color: Colors.black.withValues(alpha: 0.5), fontSize: 12, fontWeight: FontWeight.bold)),
                Text(amount, style: const TextStyle(color: pineColor, fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: pineColor)),
            if (missingCritera != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, size: 16, color: Colors.orange),
                    const SizedBox(width: 8),
                    Expanded(child: Text(missingCritera, style: const TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold))),
                  ],
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  // =================== 4. EMPTY STATE ===================
  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 80, color: Colors.black26),
            const SizedBox(height: 24),
            const Text(
              "No matching schemes found for this profile yet.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor),
            ),
            const SizedBox(height: 8),
            const Text(
              "Try updating your details or check back later as new schemes are added.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: pineColor, foregroundColor: milkColor),
              onPressed: _resetForm,
              child: const Text("Update Details"),
            )
          ],
        ),
      ),
    );
  }

  // =================== 5. ERROR STATE ===================
  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_off, size: 80, color: Colors.redAccent),
            const SizedBox(height: 24),
            const Text(
              "Couldn't run the eligibility check right now.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor),
            ),
            const SizedBox(height: 8),
            const Text(
              "Our AI servers are currently busy. Please try again in a moment.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: pineColor, foregroundColor: milkColor),
              onPressed: _resetForm,
              child: const Text("Try Again"),
            )
          ],
        ),
      ),
    );
  }
}

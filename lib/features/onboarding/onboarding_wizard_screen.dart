import 'package:flutter/material.dart';
import 'package:schemehub_app/features/home/main_shell.dart';

class OnboardingWizardScreen extends StatefulWidget {
  const OnboardingWizardScreen({super.key});

  @override
  State<OnboardingWizardScreen> createState() => _OnboardingWizardScreenState();
}

class _OnboardingWizardScreenState extends State<OnboardingWizardScreen> {
  static const Color pineColor = Color(0xFF00311F);
  static const Color milkColor = Color(0xFFFDFCF0);
  static const Color accentOrange = Color(0xFFEC5E27);

  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isFinishing = false;

  // Form State
  String? _selectedGender;
  final TextEditingController _ageController = TextEditingController();
  String? _selectedOccupation;
  String? _selectedIncome;

  final List<String> occupations = [
    "Student",
    "Farmer",
    "Business Owner",
    "Private Employee",
    "Govt Employee",
    "Homemaker",
  ];

  final List<String> incomes = [
    "Below ₹1 Lakh / year",
    "₹1 Lakh - ₹2.5 Lakhs",
    "₹2.5 Lakhs - ₹5 Lakhs",
    "₹5 Lakhs - ₹8 Lakhs",
    "Above ₹8 Lakhs",
  ];

  void _nextPage() {
    if (_currentPage == 0) {
      if (_selectedGender == null || _ageController.text.isEmpty) {
        _showError("Please select gender and enter your age.");
        return;
      }
    } else if (_currentPage == 1) {
      if (_selectedOccupation == null) {
        _showError("Please select your occupation.");
        return;
      }
    }

    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage++);
    } else {
      if (_selectedIncome == null) {
        _showError("Please select an income bracket.");
        return;
      }
      _finishOnboarding();
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  void _finishOnboarding() async {
    setState(() => _isFinishing = true);
    
    // Simulate finding matching schemes
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainShell()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isFinishing) {
      return Scaffold(
        backgroundColor: pineColor,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.auto_awesome, color: milkColor, size: 64),
              const SizedBox(height: 24),
              const CircularProgressIndicator(color: accentOrange),
              const SizedBox(height: 24),
              Text(
                "Finding the best schemes\nfor $_selectedOccupation...",
                textAlign: TextAlign.center,
                style: const TextStyle(color: milkColor, fontSize: 18, fontWeight: FontWeight.bold, height: 1.5),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: milkColor,
      appBar: AppBar(
        backgroundColor: milkColor,
        elevation: 0,
        leading: _currentPage > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: pineColor),
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                  setState(() => _currentPage--);
                },
              )
            : null,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentPage == index ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentPage == index ? accentOrange : pineColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
              ),
            );
          }),
        ),
        centerTitle: true,
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildStep1(),
          _buildStep2(),
          _buildStep3(),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: pineColor,
              foregroundColor: milkColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            onPressed: _nextPage,
            child: Text(
              _currentPage == 2 ? "Show My Schemes ✨" : "Continue",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStep1() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Let's get to know you",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: pineColor),
          ),
          const SizedBox(height: 8),
          const Text(
            "This helps us filter 1000+ schemes down to the ones you actually qualify for.",
            style: TextStyle(fontSize: 15, color: Colors.black54, height: 1.4),
          ),
          const SizedBox(height: 40),
          const Text("GENDER", style: TextStyle(fontWeight: FontWeight.bold, color: pineColor, fontSize: 12, letterSpacing: 1)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildGenderCard("Male", Icons.male)),
              const SizedBox(width: 16),
              Expanded(child: _buildGenderCard("Female", Icons.female)),
            ],
          ),
          const SizedBox(height: 32),
          const Text("AGE", style: TextStyle(fontWeight: FontWeight.bold, color: pineColor, fontSize: 12, letterSpacing: 1)),
          const SizedBox(height: 12),
          TextField(
            controller: _ageController,
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: pineColor),
            decoration: InputDecoration(
              hintText: "Enter your age",
              hintStyle: TextStyle(color: pineColor.withValues(alpha: 0.3)),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: pineColor.withValues(alpha: 0.1)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: pineColor.withValues(alpha: 0.1)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: accentOrange, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenderCard(String label, IconData icon) {
    bool isSelected = _selectedGender == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedGender = label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? pineColor : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? pineColor : pineColor.withValues(alpha: 0.1)),
          boxShadow: isSelected
              ? [BoxShadow(color: pineColor.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))]
              : [],
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: isSelected ? milkColor : pineColor),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? milkColor : pineColor,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStep2() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "What do you do?",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: pineColor),
          ),
          const SizedBox(height: 8),
          const Text(
            "Many schemes are targeted at specific professions.",
            style: TextStyle(fontSize: 15, color: Colors.black54, height: 1.4),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.5,
              ),
              itemCount: occupations.length,
              itemBuilder: (context, index) {
                String occ = occupations[index];
                bool isSelected = _selectedOccupation == occ;
                return GestureDetector(
                  onTap: () => setState(() => _selectedOccupation = occ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? pineColor : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: isSelected ? pineColor : pineColor.withValues(alpha: 0.1)),
                    ),
                    child: Center(
                      child: Text(
                        occ,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? milkColor : pineColor,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStep3() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Family Income",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: pineColor),
          ),
          const SizedBox(height: 8),
          const Text(
            "Almost all financial aid schemes require this to verify eligibility.",
            style: TextStyle(fontSize: 15, color: Colors.black54, height: 1.4),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: ListView.builder(
              itemCount: incomes.length,
              itemBuilder: (context, index) {
                String inc = incomes[index];
                bool isSelected = _selectedIncome == inc;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIncome = inc),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    decoration: BoxDecoration(
                      color: isSelected ? pineColor : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: isSelected ? pineColor : pineColor.withValues(alpha: 0.1)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          inc,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isSelected ? milkColor : pineColor,
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_circle, color: accentOrange),
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:schemehub_app/features/schemes/my_schemes_screen.dart';
import 'package:schemehub_app/features/discover/discover_screen.dart';
import 'package:schemehub_app/features/schemes/scheme_details_screen.dart';
import 'package:schemehub_app/features/eligibility/eligibility_screen.dart';
import 'package:schemehub_app/features/profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isProfileComplete = false;
  String _selectedGovtType = 'Central';

  // Define our new colors here for easy access
  static const Color pineColor = Color(0xFF00311F);
  static const Color milkColor = Color(0xFFFDFCF0);
  static const Color accentOrange = Color(0xFFEC5E27);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: milkColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isProfileComplete) _buildProfileCtaCard(),
            if (!isProfileComplete) const SizedBox(height: 24),
            
            _buildSearchBar(),
            const SizedBox(height: 16),
            
            _buildGovtToggle(),
            const SizedBox(height: 24),
            
            _buildStatusTracker(),
            const SizedBox(height: 24),

            _buildDeadlineBanner(),
            const SizedBox(height: 24),

            _buildCategoryChips(),
            const SizedBox(height: 32),

            _buildSectionHeader(
              title: isProfileComplete ? "Recommended for you" : "Latest Schemes",
            ),
            const SizedBox(height: 16),
            
            _buildSchemeCard(
              title: "National Scholarship Portal 2026",
              description: "Financial assistance for meritorious students across India.",
              category: "Education",
              benefitAmount: "₹50,000 Grant",
              difficulty: "Easy Apply (5 mins)",
              isTrending: true,
              closesInDays: 12,
            ),
            const SizedBox(height: 16),
            _buildSchemeCard(
              title: "PM Kisan Samman Nidhi",
              description: "Income support to all landholding farmer families.",
              category: "Agriculture",
              benefitAmount: "₹6,000 / year",
              difficulty: "Requires Docs",
              isTrending: false,
              closesInDays: 7,
            ),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: milkColor,
      elevation: 0,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Good morning, User 👋",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: pineColor,
            ),
          ),
          Text(
            "Here are schemes that matter to you.",
            style: TextStyle(
              fontSize: 14,
              color: pineColor,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MySchemesScreen()),
            );
          },
          icon: const Icon(Icons.folder_special, color: pineColor),
          tooltip: 'My Schemes',
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16.0, left: 8.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
            child: const CircleAvatar(
              radius: 18,
              backgroundColor: pineColor,
              child: Text("AK", style: TextStyle(color: milkColor, fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCtaCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF004D31), pineColor],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: pineColor.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.bolt, color: accentOrange, size: 28),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  "Unlock Your Schemes!",
                  style: TextStyle(
                    color: milkColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            "Complete your profile to see personalized recommendations and check your eligibility in 2 minutes.",
            style: TextStyle(color: milkColor.withValues(alpha: 0.8), fontSize: 14),
          ),
          const SizedBox(height: 16),
          LinearProgressIndicator(
            value: 0.4,
            backgroundColor: milkColor.withValues(alpha: 0.2),
            valueColor: const AlwaysStoppedAnimation<Color>(accentOrange),
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 8),
          Text(
            "Profile 40% Complete",
            style: TextStyle(color: milkColor.withValues(alpha: 0.8), fontSize: 12),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: milkColor,
                foregroundColor: pineColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const EligibilityScreen()),
                );
              },
              child: const Text("Check Eligibility Now"),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      readOnly: true,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DiscoverScreen()),
        );
      },
      decoration: InputDecoration(
        hintText: "Search government schemes...",
        prefixIcon: const Icon(Icons.search, color: pineColor),
        filled: true,
        fillColor: Colors.black.withValues(alpha: 0.04),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
      ),
    );
  }

  Widget _buildGovtToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildToggleButton('Central'),
        const SizedBox(width: 12),
        _buildToggleButton('State (TN)'),
      ],
    );
  }

  Widget _buildToggleButton(String label) {
    bool isSelected = _selectedGovtType == label;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedGovtType = label;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? pineColor.withValues(alpha: 0.1) : Colors.transparent,
            border: Border.all(
              color: isSelected ? pineColor : Colors.black12,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? pineColor : Colors.black54,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusTracker() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: pineColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: pineColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.hourglass_top, color: pineColor),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(color: pineColor, fontSize: 14),
                children: [
                  TextSpan(text: "Your Post-Matric Scholarship is currently: "),
                  TextSpan(
                    text: "Under Review ⏳",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeadlineBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accentOrange.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentOrange.withValues(alpha: 0.3)),
      ),
      child: const Row(
        children: [
          Icon(Icons.timer_outlined, color: accentOrange),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              "⏰ PM Kisan closes in 7 days — apply now",
              style: TextStyle(
                color: accentOrange,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildChip("🎓 Student"),
          _buildChip("🚜 Farmer", showNewBadge: true),
          _buildChip("👩 Women"),
          _buildChip("👴 Senior Citizen"),
          _buildChip("♿ Disability"),
        ],
      ),
    );
  }

  Widget _buildChip(String label, {bool showNewBadge = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.black12),
            ),
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500, color: pineColor),
            ),
          ),
          if (showNewBadge)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: accentOrange,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  "N",
                  style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                ),
              ),
            )
        ],
      ),
    );
  }

  Widget _buildSectionHeader({required String title}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: pineColor,
          ),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(foregroundColor: pineColor),
          child: const Text("See All"),
        ),
      ],
    );
  }

  Widget _buildSchemeCard({
    required String title,
    required String description,
    required String category,
    required String benefitAmount,
    required String difficulty,
    required bool isTrending,
    required int closesInDays,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SchemeDetailsScreen(title: title),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: pineColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  benefitAmount,
                  style: const TextStyle(
                    color: pineColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () {},
                icon: const Icon(Icons.share, size: 20, color: Colors.grey),
              )
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: pineColor,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.verified, color: pineColor, size: 18),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(color: pineColor.withValues(alpha: 0.7), fontSize: 14),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildTag(category, pineColor),
              _buildTag(difficulty, const Color(0xFF6A0DAD)), // Keep purple for diff
              if (isTrending) _buildTag("🔥 10k+ applied", accentOrange),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Closes in $closesInDays days",
                style: const TextStyle(
                  color: accentOrange,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: pineColor,
                  foregroundColor: milkColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SchemeDetailsScreen(title: title),
                    ),
                  );
                },
                child: const Text("View Details"),
              )
            ],
          )
        ],
      ),
    ));
  }

  Widget _buildTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

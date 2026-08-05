import 'package:flutter/material.dart';
import 'package:schemehub_app/features/profile/my_vault_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color pineColor = Color(0xFF00311F);
  static const Color milkColor = Color(0xFFFDFCF0);
  static const Color accentOrange = Color(0xFFEC5E27);

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.exit_to_app, color: Colors.redAccent, size: 48),
              const SizedBox(height: 16),
              const Text(
                "Leaving so soon?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: pineColor),
              ),
              const SizedBox(height: 8),
              const Text(
                "If you log out, you might miss important deadline alerts and updates for your saved schemes. Are you sure you want to log out of SchemeHub?",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, height: 1.4),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pineColor,
                    foregroundColor: milkColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Stay Logged In", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  // Implement actual logout
                  Navigator.pop(context);
                },
                child: const Text("Log Out", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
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
        title: const Text("Profile", style: TextStyle(color: pineColor, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 24),
            _buildGroup1(),
            const SizedBox(height: 24),
            _buildGroup2(),
            const SizedBox(height: 24),
            _buildGroup3(),
            const SizedBox(height: 32),
            const Text(
              "SchemeHub v1.0.0",
              style: TextStyle(color: Colors.black26, fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 20, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          const Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: pineColor,
                child: Text("AK", style: TextStyle(color: milkColor, fontSize: 24, fontWeight: FontWeight.bold)),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Hello, Arun", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: pineColor)),
                    SizedBox(height: 4),
                    Text("arunkumar@example.com", style: TextStyle(color: Colors.black54, fontSize: 14)),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Profile Strength", style: TextStyle(fontWeight: FontWeight.bold, color: pineColor)),
              Text("80%", style: TextStyle(fontWeight: FontWeight.bold, color: pineColor.withValues(alpha: 0.5))),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 0.8,
            backgroundColor: pineColor.withValues(alpha: 0.1),
            valueColor: const AlwaysStoppedAnimation<Color>(accentOrange),
            borderRadius: BorderRadius.circular(4),
            minHeight: 8,
          ),
          const SizedBox(height: 8),
          const Text(
            "Add your family details to reach 100% and unlock more schemes.",
            style: TextStyle(color: Colors.black45, fontSize: 12),
          )
        ],
      ),
    );
  }

  Widget _buildGroup1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 8.0, bottom: 8.0),
          child: Text("DOCUMENTS & VERIFICATION", style: TextStyle(color: Colors.black45, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
          ),
          child: Column(
            children: [
              _buildListTile(
                icon: Icons.security,
                title: "My Vault",
                subtitle: "Upload and manage your encrypted documents",
                iconColor: pineColor,
                titleColor: pineColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MyVaultScreen()),
                  );
                }
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGroup2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 8.0, bottom: 8.0),
          child: Text("PERSONALIZATION", style: TextStyle(color: Colors.black45, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
          ),
          child: Column(
            children: [
              _buildListTile(
                icon: Icons.family_restroom,
                title: "Family Members",
                subtitle: "Check eligibility for your whole family",
                badgeText: "New",
                onTap: () {}
              ),
              const Divider(height: 1, indent: 56),
              _buildListTile(
                icon: Icons.language,
                title: "Language",
                trailingText: "English",
                onTap: () {}
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGroup3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 8.0, bottom: 8.0),
          child: Text("ALERTS & SETTINGS", style: TextStyle(color: Colors.black45, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
          ),
          child: Column(
            children: [
              _buildListTile(
                icon: Icons.notifications_none,
                title: "Notifications",
                subtitle: "Deadline alerts, new schemes, status updates",
                onTap: () {}
              ),
              const Divider(height: 1, indent: 56),
              _buildListTile(
                icon: Icons.logout,
                title: "Logout",
                iconColor: Colors.redAccent,
                titleColor: Colors.redAccent,
                showArrow: false,
                onTap: _showLogoutDialog
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Color iconColor = pineColor,
    Color titleColor = pineColor,
    String? badgeText,
    String? trailingText,
    Widget? trailing,
    bool showArrow = true,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.1), shape: BoxShape.circle),
        child: Icon(icon, color: iconColor, size: 22),
      ),
      title: Row(
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: titleColor)),
          if (badgeText != null) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: accentOrange, borderRadius: BorderRadius.circular(4)),
              child: Text(badgeText, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
            )
          ]
        ],
      ),
      subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 12)) : null,
      trailing: trailing ?? (trailingText != null 
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(trailingText, style: const TextStyle(color: Colors.black45, fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                const Icon(Icons.chevron_right, color: Colors.black26),
              ],
            )
          : (showArrow ? const Icon(Icons.chevron_right, color: Colors.black26) : null)),
      onTap: onTap,
    );
  }
}

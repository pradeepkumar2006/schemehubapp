import 'package:flutter/material.dart';
import 'package:schemehub_app/features/schemes/ai_assistant_screen.dart';

class SchemeDetailsScreen extends StatefulWidget {
  final String title;
  
  const SchemeDetailsScreen({
    super.key,
    this.title = "National Scholarship Portal 2026",
  });

  @override
  State<SchemeDetailsScreen> createState() => _SchemeDetailsScreenState();
}

class _SchemeDetailsScreenState extends State<SchemeDetailsScreen> {
  // Theme colors
  static const Color pineColor = Color(0xFF00311F);
  static const Color milkColor = Color(0xFFFDFCF0);
  static const Color accentOrange = Color(0xFFEC5E27);

  // Document states: 0: Missing, 1: In Vault
  Map<String, int> documentStates = {
    "Aadhaar Card": 1,
    "Income Certificate": 1,
    "First Graduate Certificate": 0,
  };

  bool isSaved = false;
  bool isApplied = false;

  void _toggleSave() {
    setState(() {
      isSaved = !isSaved;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    if (isSaved) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Added to My Schemes → Saved"),
          action: SnackBarAction(
            label: "Undo",
            textColor: accentOrange,
            onPressed: () {
              setState(() {
                isSaved = false;
              });
            },
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _markApplied() {
    String? missingDoc = documentStates.keys.firstWhere(
        (key) => documentStates[key] == 0,
        orElse: () => "");

    if (missingDoc.isNotEmpty) {
      _showUploadBottomSheet(missingDoc);
      return;
    }

    // Show success dialog / magic
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 80),
              const SizedBox(height: 16),
              const Text(
                "Successfully Applied!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: pineColor),
              ),
              const SizedBox(height: 8),
              const Text(
                "We'll remind you before any deadlines.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: pineColor,
                  foregroundColor: milkColor,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  )
                ),
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    isApplied = true;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Marked as Applied. We'll remind you before the deadline."),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: const Text("Got it", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _showUploadBottomSheet(String docName) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: accentOrange, size: 32),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    "One Document Missing!",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: pineColor),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                )
              ],
            ),
            const SizedBox(height: 12),
            Text(
              "To apply for this scheme, you need to upload your $docName.",
              style: const TextStyle(color: Colors.black87, fontSize: 16),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  _simulateVaultUpload(docName);
                },
                icon: const Icon(Icons.upload_file),
                label: const Text("Upload Certificate Now", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _simulateVaultUpload(String docName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Uploading $docName to My Vault..."),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          documentStates[docName] = 1;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("$docName saved to Vault & ready!"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
        // Automatically try to apply again
        _markApplied();
      }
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
        title: Text(
          widget.title,
          style: const TextStyle(color: pineColor, fontSize: 18, fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.green), // Share on WhatsApp idea
            onPressed: () {},
            tooltip: "Share on WhatsApp",
          ),
          IconButton(
            icon: const Icon(Icons.volume_up, color: pineColor), // Audio read-out idea
            onPressed: () {},
            tooltip: "Listen to details",
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderBanner(),
            const SizedBox(height: 16),
            _buildAccordions(),
            const SizedBox(height: 16),
            _buildDocumentsSection(),
            const SizedBox(height: 24),
            _buildHowToApply(),
            const SizedBox(height: 16),
            _buildAskAISection(),
          ],
        ),
      ),
      bottomNavigationBar: _buildStickyBottomBar(),
    );
  }

  Widget _buildHeaderBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: pineColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: pineColor.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 24),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  "You are 100% Eligible",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: accentOrange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "Closes in 4 Days",
                  style: TextStyle(color: accentOrange, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              )
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            "Based on your profile, you meet all criteria for this scheme.",
            style: TextStyle(color: Colors.black54, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildAccordions() {
    return Column(
      children: [
        _buildCustomExpansionTile(
          title: "Description",
          initiallyExpanded: false,
          child: const Text(
            "This scheme provides financial assistance to meritorious students from economically weaker sections. It aims to reduce dropouts and encourage higher education.",
            style: TextStyle(fontSize: 14, color: Colors.black87, height: 1.5),
          ),
        ),
        _buildCustomExpansionTile(
          title: "Benefits",
          initiallyExpanded: true,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.monetization_on, color: pineColor),
                title: Text("₹50,000 Annual Grant", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Transferred directly to bank account via DBT."),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.laptop_chromebook, color: pineColor),
                title: Text("Free Laptop", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("For students pursuing technical degrees."),
              )
            ],
          ),
        ),
        _buildCustomExpansionTile(
          title: "Eligibility",
          initiallyExpanded: true,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _BulletPoint("Must be a resident of India."),
              _BulletPoint("Family income should be less than ₹2.5 Lakhs/year."),
              _BulletPoint("Must have scored at least 60% in the previous board exam."),
              _BulletPoint("Age limit: 18-25 years."),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomExpansionTile({required String title, required Widget child, required bool initiallyExpanded}) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, color: pineColor, fontSize: 18),
        ),
        iconColor: pineColor,
        collapsedIconColor: pineColor,
        childrenPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0).copyWith(top: 0),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [child],
      ),
    );
  }

  Widget _buildDocumentsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Required Documents",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.security, size: 16, color: Colors.green),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  "Securely auto-fetched from your Vault.",
                  style: TextStyle(color: Colors.black.withValues(alpha: 0.6), fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (documentStates.isEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.black54),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "No specific documents listed — check the official page before applying.",
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),
                ],
              ),
            )
          else
            ...documentStates.keys.map((docName) => _buildDocumentRow(docName, documentStates[docName]!)),
        ],
      ),
    );
  }

  Widget _buildDocumentRow(String name, int state) {
    // state: 0 Missing, 1 In Vault
    IconData icon;
    Color iconColor;
    Widget actionWidget;

    if (state == 1) {
      icon = Icons.check_circle;
      iconColor = Colors.green;
      actionWidget = Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.green.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check, color: Colors.green, size: 16),
            SizedBox(width: 4),
            Text("In Vault", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
          ],
        ),
      );
    } else {
      icon = Icons.upload_file;
      iconColor = Colors.grey;
      actionWidget = ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: accentOrange.withValues(alpha: 0.1),
          foregroundColor: accentOrange,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        ),
        onPressed: () => _showUploadBottomSheet(name),
        child: const Text("Upload", style: TextStyle(fontWeight: FontWeight.bold)),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
              ],
            ),
          ),
          actionWidget,
        ],
      ),
    );
  }

  Widget _buildHowToApply() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "How to Apply",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor),
          ),
          const SizedBox(height: 16),
          _buildTimelineStep(1, "Check required documents from your Vault."),
          _buildTimelineStep(2, "Click 'Visit official website' below to open the application portal."),
          _buildTimelineStep(3, "Fill in the application and submit the reference number back here.", isLast: true),
          const SizedBox(height: 24),
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.05),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Visit official website",
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.open_in_new, color: Colors.blue, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineStep(int step, String text, {bool isLast = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: pineColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  step.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: pineColor.withValues(alpha: 0.2),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2.0, bottom: 16.0),
            child: Text(text, style: const TextStyle(fontSize: 14)),
          ),
        ),
      ],
    );
  }

  Widget _buildAskAISection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [pineColor.withValues(alpha: 0.8), pineColor],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome, color: milkColor, size: 28),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Still confused?", style: TextStyle(color: milkColor, fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 4),
                Text("Ask our AI assistant any doubts.", style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: milkColor,
              foregroundColor: pineColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AiAssistantScreen(schemeName: widget.title),
                ),
              );
            },
            child: const Text("Ask Now"),
          )
        ],
      ),
    );
  }

  Widget _buildStickyBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12).copyWith(
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            offset: const Offset(0, -4),
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: _toggleSave,
            icon: Icon(
              isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: isSaved ? accentOrange : Colors.grey,
              size: 28,
            ),
            tooltip: "Save Scheme",
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isApplied ? Colors.green : pineColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              onPressed: isApplied ? null : _markApplied,
              child: Text(
                isApplied ? "Applied ✓" : "Mark Applied",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;
  const _BulletPoint(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6.0, right: 8.0),
            child: Icon(Icons.circle, size: 6, color: Color(0xFF00311F)),
          ),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14, height: 1.5))),
        ],
      ),
    );
  }
}

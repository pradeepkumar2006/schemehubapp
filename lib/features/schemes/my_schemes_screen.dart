import 'package:flutter/material.dart';
import 'package:schemehub_app/features/discover/discover_screen.dart';

class MySchemesScreen extends StatefulWidget {
  const MySchemesScreen({super.key});

  @override
  State<MySchemesScreen> createState() => _MySchemesScreenState();
}

class _MySchemesScreenState extends State<MySchemesScreen> with SingleTickerProviderStateMixin {
  static const Color pineColor = Color(0xFF00311F);
  static const Color milkColor = Color(0xFFFDFCF0);
  static const Color accentOrange = Color(0xFFEC5E27);

  late TabController _tabController;

  // Dummy data
  List<Map<String, dynamic>> eligibleSchemes = [
    {
      "title": "National Scholarship Portal 2026",
      "status": "Eligible",
      "deadlineDays": 3,
    },
    {
      "title": "PM Awas Yojana",
      "status": "Eligible",
      "deadlineDays": 45,
    }
  ];

  List<Map<String, dynamic>> appliedSchemes = [
    {
      "title": "PM Kisan Samman Nidhi",
      "status": "Applied",
      "deadlineDays": null,
      "requiresAction": false,
    },
    {
      "title": "State Post-Matric Scholarship",
      "status": "Action Required",
      "deadlineDays": 2,
      "requiresAction": true,
    }
  ];

  List<Map<String, dynamic>> savedSchemes = [
    {
      "title": "Startup India Seed Fund",
      "status": "Saved",
      "deadlineDays": 12,
    }
  ];

  List<Map<String, dynamic>> rejectedSchemes = [
    {
      "title": "Mudra Loan Scheme",
      "status": "Rejected",
      "deadlineDays": null,
      "reason": "Income criteria mismatch. Certificate shows higher income.",
    }
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showTrackerSheet(String schemeTitle) {
    showModalBottomSheet(
      context: context,
      backgroundColor: milkColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Tracking Application", style: TextStyle(color: Colors.black.withValues(alpha: 0.5), fontSize: 14)),
              const SizedBox(height: 4),
              Text(schemeTitle, style: const TextStyle(color: pineColor, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              _buildMilestone("Application Submitted", true, true),
              _buildMilestone("Document Verification (Under Review)", true, false, isCurrent: true),
              _buildMilestone("Final Approval", false, false),
              _buildMilestone("Funds Disbursed", false, false, isLast: true),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pineColor,
                    foregroundColor: milkColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Close", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildMilestone(String title, bool isCompleted, bool isPast, {bool isLast = false, bool isCurrent = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isCompleted ? Colors.green : (isCurrent ? accentOrange : Colors.grey.shade300),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCompleted ? Icons.check : (isCurrent ? Icons.more_horiz : Icons.circle),
                color: Colors.white,
                size: 16,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 36,
                color: isPast ? Colors.green : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 2.0, bottom: 16.0),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                color: isCurrent ? pineColor : (isCompleted ? Colors.black87 : Colors.black45),
              ),
            ),
          ),
        ),
      ],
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
        title: const Text("My Schemes", style: TextStyle(color: pineColor, fontWeight: FontWeight.bold)),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: pineColor,
          unselectedLabelColor: Colors.black45,
          indicatorColor: accentOrange,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: [
            Tab(text: "Eligible (${eligibleSchemes.length})"),
            Tab(text: "Applied (${appliedSchemes.length})"),
            Tab(text: "Saved (${savedSchemes.length})"),
            Tab(text: "Rejected (${rejectedSchemes.length})"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildEligibleTab(),
          _buildAppliedTab(),
          _buildSavedTab(),
          _buildRejectedTab(),
        ],
      ),
    );
  }

  Widget _buildEligibleTab() {
    if (eligibleSchemes.isEmpty) return _buildEmptyState();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: eligibleSchemes.length,
      itemBuilder: (context, index) {
        final scheme = eligibleSchemes[index];
        return _buildSchemeCard(scheme, "Eligible");
      },
    );
  }

  Widget _buildAppliedTab() {
    if (appliedSchemes.isEmpty) return _buildEmptyState();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: appliedSchemes.length,
      itemBuilder: (context, index) {
        final scheme = appliedSchemes[index];
        return _buildSchemeCard(scheme, "Applied");
      },
    );
  }

  Widget _buildSavedTab() {
    if (savedSchemes.isEmpty) return _buildEmptyState();
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: savedSchemes.length,
      itemBuilder: (context, index) {
        final scheme = savedSchemes[index];
        return Dismissible(
          key: Key(scheme["title"]),
          direction: DismissDirection.endToStart,
          background: Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.red.shade100,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 24),
            child: const Icon(Icons.delete_outline, color: Colors.red),
          ),
          onDismissed: (direction) {
            setState(() {
              savedSchemes.removeAt(index);
            });
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Scheme removed from saved.")));
          },
          child: _buildSchemeCard(scheme, "Saved"),
        );
      },
    );
  }

  Widget _buildRejectedTab() {
    if (rejectedSchemes.isEmpty) return _buildEmptyState(isRejected: true);
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: rejectedSchemes.length,
      itemBuilder: (context, index) {
        final scheme = rejectedSchemes[index];
        return _buildSchemeCard(scheme, "Rejected");
      },
    );
  }

  Widget _buildSchemeCard(Map<String, dynamic> scheme, String tabType) {
    bool isUrgent = scheme["deadlineDays"] != null && scheme["deadlineDays"] <= 7;
    bool isActionReq = scheme["requiresAction"] == true;

    Color chipBgColor = Colors.grey.shade200;
    Color chipTextColor = Colors.black54;

    if (scheme["status"] == "Applied") {
      chipBgColor = Colors.amber.shade100;
      chipTextColor = Colors.amber.shade900;
    } else if (scheme["status"] == "Action Required") {
      chipBgColor = Colors.red.shade100;
      chipTextColor = Colors.red.shade700;
    } else if (scheme["status"] == "Rejected") {
      chipBgColor = Colors.red.shade100;
      chipTextColor = Colors.red.shade700;
    } else if (scheme["status"] == "Approved") {
      chipBgColor = Colors.green.shade100;
      chipTextColor = Colors.green.shade800;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isActionReq ? Colors.red.withValues(alpha: 0.3) : Colors.black.withValues(alpha: 0.05)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  scheme["title"],
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: chipBgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  scheme["status"],
                  style: TextStyle(color: chipTextColor, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              )
            ],
          ),
          
          if (scheme["reason"] != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.red, size: 16),
                  const SizedBox(width: 8),
                  Expanded(child: Text(scheme["reason"], style: const TextStyle(color: Colors.red, fontSize: 13))),
                ],
              ),
            )
          ],

          const SizedBox(height: 16),
          const Divider(height: 1),
          const SizedBox(height: 12),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (scheme["deadlineDays"] != null)
                Row(
                  children: [
                    Icon(isUrgent ? Icons.alarm : Icons.event, color: isUrgent ? Colors.red : Colors.black54, size: 16),
                    const SizedBox(width: 6),
                    Text(
                      "Closes in ${scheme["deadlineDays"]} days",
                      style: TextStyle(
                        color: isUrgent ? Colors.red : Colors.black54,
                        fontSize: 13,
                        fontWeight: isUrgent ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                )
              else
                const Text("No deadline", style: TextStyle(color: Colors.black54, fontSize: 13)),
              
              if (tabType == "Applied")
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isActionReq ? Colors.red : pineColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () => _showTrackerSheet(scheme["title"]),
                  child: Text(isActionReq ? "Fix Now" : "Track"),
                )
              else if (tabType == "Rejected")
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: pineColor,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {},
                  child: const Text("Read Guidelines"),
                )
              else
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: accentOrange,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    minimumSize: Size.zero,
                  ),
                  onPressed: () {},
                  child: const Text("Apply Now", style: TextStyle(fontWeight: FontWeight.bold)),
                )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildEmptyState({bool isRejected = false}) {
    if (isRejected) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.thumb_up_off_alt, size: 64, color: Colors.black26),
            SizedBox(height: 16),
            Text("Nothing here yet.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor)),
            SizedBox(height: 8),
            Text("Great job! None of your applications have been rejected.", style: TextStyle(color: Colors.black54)),
          ],
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.folder_open, size: 80, color: Colors.black26),
            const SizedBox(height: 24),
            const Text(
              "Nothing here yet.",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: pineColor),
            ),
            const SizedBox(height: 12),
            const Text(
              "Your journey starts here. Discover schemes tailored to you and start saving them!",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, height: 1.5),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: pineColor,
                foregroundColor: milkColor,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const DiscoverScreen()),
                );
              },
              child: const Text("Find Schemes", style: TextStyle(fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

const Color pineColor = Color(0xFF00311F);
const Color milkColor = Color(0xFFFDFCF0);
const Color accentOrange = Color(0xFFEC5E27);

class MyVaultScreen extends StatefulWidget {
  const MyVaultScreen({super.key});

  @override
  State<MyVaultScreen> createState() => _MyVaultScreenState();
}

class _MyVaultScreenState extends State<MyVaultScreen> {
  // Mock state for uploaded documents
  final Map<String, bool> _documents = {
    'Aadhaar Card': true,
    'Income Certificate': false,
    'Community Certificate': true,
    'First Graduate Certificate': false,
    'Bank Passbook': false,
  };

  bool _isUploading = false;
  String? _uploadingDoc;

  void _simulateUpload(String docName) async {
    setState(() {
      _isUploading = true;
      _uploadingDoc = docName;
    });

    // Simulate 2 second upload time
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isUploading = false;
        _uploadingDoc = null;
        _documents[docName] = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$docName uploaded and secured!'),
          backgroundColor: Colors.green.shade700,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: milkColor,
      appBar: AppBar(
        backgroundColor: milkColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Vault",
          style: TextStyle(color: pineColor, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: pineColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTrustBanner(),
            const SizedBox(height: 24),
            const Text(
              "Required Documents",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: pineColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Keep these ready to instantly apply for schemes.",
              style: TextStyle(color: Colors.black54, fontSize: 14),
            ),
            const SizedBox(height: 16),
            ..._documents.keys.map((doc) => _buildDocumentSlot(doc)),
          ],
        ),
      ),
    );
  }

  Widget _buildTrustBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: pineColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: pineColor.withValues(alpha: 0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lock_outline, color: pineColor.withValues(alpha: 0.8), size: 24),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "100% Secure & Private",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: pineColor,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Your documents are end-to-end encrypted. We only use them when you explicitly apply for a scheme.",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSlot(String title) {
    final isUploaded = _documents[title] ?? false;
    final isCurrentlyUploading = _isUploading && _uploadingDoc == title;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUploaded ? Colors.green.withValues(alpha: 0.3) : Colors.black.withValues(alpha: 0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isUploaded ? Colors.green.shade50 : pineColor.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isUploaded ? Icons.verified_user : Icons.description_outlined,
                color: isUploaded ? Colors.green.shade700 : pineColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: pineColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isUploaded ? "Uploaded & Verified" : "Not uploaded",
                    style: TextStyle(
                      color: isUploaded ? Colors.green.shade700 : Colors.black54,
                      fontSize: 12,
                      fontWeight: isUploaded ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            if (isCurrentlyUploading)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2, color: accentOrange),
              )
            else if (isUploaded)
              Icon(Icons.check_circle, color: Colors.green.shade700, size: 28)
            else
              TextButton.icon(
                onPressed: _isUploading ? null : () => _simulateUpload(title),
                icon: const Icon(Icons.upload_file, size: 18),
                label: const Text("Upload"),
                style: TextButton.styleFrom(
                  foregroundColor: accentOrange,
                  backgroundColor: accentOrange.withValues(alpha: 0.1),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

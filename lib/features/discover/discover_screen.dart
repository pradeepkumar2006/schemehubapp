import 'package:flutter/material.dart';
import 'package:schemehub_app/features/schemes/scheme_details_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  static const Color pineColor = Color(0xFF00311F);
  static const Color milkColor = Color(0xFFFDFCF0);
  static const Color accentOrange = Color(0xFFEC5E27);

  final TextEditingController _searchController = TextEditingController();
  
  // Filters
  final List<String> _filters = ['State', 'Category', 'Income', 'Age', 'Department'];
  String? _selectedFilter;

  // Mock data states
  bool _isLoading = false;
  List<Map<String, dynamic>> _schemes = [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    setState(() {
      _isLoading = true;
    });

    // Simulate network delay
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          // Mocking empty state if search is "empty"
          if (_searchController.text.toLowerCase().trim() == 'empty' || 
              _searchController.text.toLowerCase().trim() == 'nothing') {
            _schemes = [];
          } else {
            _schemes = [
              {
                "title": "National Scholarship Portal 2026",
                "description": "Financial assistance for meritorious students across India.",
                "category": "Education",
                "amount": "₹50,000 Grant",
              },
              {
                "title": "PM Kisan Samman Nidhi",
                "description": "Income support to all landholding farmer families.",
                "category": "Agriculture",
                "amount": "₹6,000 / year",
              },
              {
                "title": "Startup India Seed Fund",
                "description": "Financial assistance to startups for proof of concept, prototype development, product trials.",
                "category": "Business",
                "amount": "Up to ₹50 Lakhs",
              }
            ];
          }
        });
      }
    });
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: milkColor,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20.0,
                right: 20.0,
                top: 20.0,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Filter schemes",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: pineColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setModalState(() {
                            _selectedFilter = null;
                          });
                        },
                        child: const Text(
                          "Clear all",
                          style: TextStyle(color: accentOrange, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _filters.map((filter) {
                      return ChoiceChip(
                        label: Text(filter),
                        selected: _selectedFilter == filter,
                        onSelected: (selected) {
                          setModalState(() {
                            _selectedFilter = selected ? filter : null;
                          });
                        },
                        selectedColor: pineColor.withValues(alpha: 0.15),
                        backgroundColor: Colors.white,
                        side: BorderSide(
                          color: _selectedFilter == filter ? pineColor : Colors.black12,
                        ),
                        labelStyle: TextStyle(
                          color: _selectedFilter == filter ? pineColor : Colors.black87,
                          fontWeight: _selectedFilter == filter ? FontWeight.bold : FontWeight.w500,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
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
                      onPressed: () {
                        Navigator.pop(context);
                        _performSearch();
                      },
                      child: const Text("Show results", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).then((_) {
      // To reflect filter changes if needed when sheet closes
      setState(() {});
    });
  }

  @override
  void initState() {
    super.initState();
    // Preload some schemes if needed, or leave it for user to search
    _performSearch(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: milkColor,
      appBar: AppBar(
        backgroundColor: milkColor,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "Discover",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: pineColor,
          ),
        ),
      ),
      body: Column(
        children: [
          _buildSearchAndFilters(),
          Expanded(
            child: _buildBodyContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Container(
      color: milkColor,
      padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _searchController,
            onSubmitted: (_) => _performSearch(),
            decoration: InputDecoration(
              hintText: "Search schemes, department, category...",
              hintStyle: TextStyle(color: Colors.black.withValues(alpha: 0.4), fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: pineColor),
              // No voice search icon as requested
              filled: true,
              fillColor: Colors.black.withValues(alpha: 0.04),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                GestureDetector(
                  onTap: _showFilterSheet,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: pineColor.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.tune, color: pineColor, size: 20),
                  ),
                ),
                const SizedBox(width: 12),
                ..._filters.map((filter) => _buildFilterChip(filter)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ActionChip(
        label: Text(label),
        backgroundColor: isSelected ? pineColor.withValues(alpha: 0.1) : Colors.white,
        side: BorderSide(color: isSelected ? pineColor : Colors.black12),
        labelStyle: TextStyle(
          color: isSelected ? pineColor : Colors.black87, 
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500
        ),
        onPressed: () {
          setState(() {
            if (_selectedFilter == label) {
              _selectedFilter = null;
            } else {
              _selectedFilter = label;
            }
          });
          _performSearch();
        },
      ),
    );
  }

  Widget _buildBodyContent() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: pineColor),
            SizedBox(height: 16),
            Text("Loading schemes...", style: TextStyle(color: pineColor, fontWeight: FontWeight.w500)),
          ],
        ),
      );
    }

    if (_schemes.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 64, color: Colors.black26),
              SizedBox(height: 16),
              Text(
                "No schemes match your search. Try different filters.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            "${_schemes.length} schemes found",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: pineColor,
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0).copyWith(bottom: 24),
            itemCount: _schemes.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final scheme = _schemes[index];
              return _buildSchemeCard(scheme);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSchemeCard(Map<String, dynamic> scheme) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SchemeDetailsScreen(title: scheme["title"]),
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
                  scheme["amount"],
                  style: const TextStyle(
                    color: pineColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.04),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  scheme["category"],
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            scheme["title"],
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: pineColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            scheme["description"],
            style: TextStyle(color: pineColor.withValues(alpha: 0.7), fontSize: 14),
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Colors.black12),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SchemeDetailsScreen(title: scheme["title"]),
                  ),
                );
              },
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "View Details",
                    style: TextStyle(
                      color: accentOrange,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward, color: accentOrange, size: 16),
                ],
              ),
            ),
          )
        ],
      ),
    ));
  }
}

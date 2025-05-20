import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ExploreView extends StatefulWidget {
  final VoidCallback onBackPressed;
  final String selectedCategory;

  const ExploreView({
    super.key,
    required this.onBackPressed,
    required this.selectedCategory,
  });

  @override
  State<ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<ExploreView> {
  List<Map<String, dynamic>> charities = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchCharities();
  }

  Future<void> fetchCharities() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance
              .collection('charities')
              .where('category', isEqualTo: widget.selectedCategory)
              .get();

      final data =
          snapshot.docs.map((doc) {
            final charity = doc.data();
            charity['isFavorited'] = false;
            return charity;
          }).toList();

      setState(() {
        charities = data;
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching charities: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  void toggleFavorite(int index) {
    setState(() {
      charities[index]['isFavorited'] = !charities[index]['isFavorited'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        widget.onBackPressed();
        return false; // Prevent default pop
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent, // Transparent background
          elevation: 0,
          title: Text(
            widget.selectedCategory,
            style: GoogleFonts.poppins(
              fontSize: 18.0,
              color: Colors.black.withOpacity(0.6), // Same color as card text
              fontWeight: FontWeight.normal,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: widget.onBackPressed,
            color: Colors.black.withOpacity(0.6), // Match text color
          ),
          foregroundColor: Colors.black.withOpacity(0.6), // Match text color
        ),
        body:
            isLoading
                ? const Center(child: CircularProgressIndicator())
                : charities.isEmpty
                ? Center(
                  child: Text(
                    'Nenhuma instituição encontrada na categoria selecionada.',
                    style: TextStyle(color: Colors.grey[700]),
                    textAlign: TextAlign.center,
                  ),
                )
                : ListView.builder(
                  padding: const EdgeInsets.all(14.0),
                  itemCount: charities.length,
                  itemBuilder: (context, index) {
                    final charity = charities[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                          ), // Match card content
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if ((charity['sigla'] ?? '')
                                        .toString()
                                        .isNotEmpty) ...[
                                      Text(
                                        charity['sigla']
                                            .toString()
                                            .toUpperCase(),
                                        style: GoogleFonts.bebasNeue(
                                          fontSize: 24.0,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black.withOpacity(
                                            0.6,
                                          ), // Use the same gray as description
                                        ),
                                      ),
                                      if ((charity['name'] ?? '')
                                          .toString()
                                          .isNotEmpty)
                                        Text(
                                          charity['name'].toString(),
                                          style: GoogleFonts.poppins(
                                            fontSize: 14.0,
                                            color: Colors.black54,
                                          ),
                                        ),
                                    ] else if ((charity['name'] ?? '')
                                        .toString()
                                        .isNotEmpty) ...[
                                      Text(
                                        charity['name']
                                            .toString()
                                            .toUpperCase(),
                                        style: GoogleFonts.bebasNeue(
                                          fontSize: 24.0,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black.withOpacity(
                                            0.6,
                                          ), // Use the same gray as description
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  charity['isFavorited']
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: const Color(
                                    0xFF64C8D8,
                                  ), // Always use the blue color for both filled and border
                                ),
                                onPressed: () => toggleFavorite(index),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 4.0),
                        Container(
                          margin: const EdgeInsets.only(bottom: 16.0),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFF9F9F9,
                            ), // light grey background
                            borderRadius: BorderRadius.circular(20.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12.0),
                                child: Image.network(
                                  charity['imageUrl'] ?? '',
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) =>
                                          const Icon(
                                            Icons.broken_image,
                                            size: 70,
                                          ),
                                ),
                              ),
                              const SizedBox(width: 16.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      charity['description'] ?? '',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14.0,
                                        color: Colors.black.withOpacity(0.6),
                                      ),
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 12.0),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          size: 16,
                                          color: Color(0xFF64C8D8),
                                        ),
                                        const SizedBox(width: 4),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 4.0,
                                            horizontal: 10.0,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFE5FAFC),
                                            borderRadius: BorderRadius.circular(
                                              20.0,
                                            ),
                                          ),
                                          child: Text(
                                            charity['location'] ?? '',
                                            style: GoogleFonts.poppins(
                                              fontSize: 12.0,
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFF64C8D8),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
      ),
    );
  }
}

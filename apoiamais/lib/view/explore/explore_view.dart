import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ExploreView extends StatefulWidget {
  final VoidCallback onBackPressed;

  const ExploreView({super.key, required this.onBackPressed});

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
          await FirebaseFirestore.instance.collection('charities').get();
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
    return Scaffold(
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: charities.length,
                itemBuilder: (context, index) {
                  final charity = charities[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      // Charity Name and Favorite Icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if ((charity['sigla'] ?? '')
                                    .toString()
                                    .isNotEmpty)
                                  Text(
                                    charity['sigla'].toString().toUpperCase(),
                                    style: GoogleFonts.bebasNeue(
                                      fontSize: 24.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                if ((charity['sigla'] ?? '')
                                        .toString()
                                        .isNotEmpty &&
                                    (charity['name'] ?? '')
                                        .toString()
                                        .isNotEmpty)
                                  Text(
                                    charity['name'].toString(),
                                    style: const TextStyle(
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.black54,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                if ((charity['sigla'] ?? '').toString().isEmpty)
                                  Text(
                                    (charity['name'] ?? '')
                                        .toString()
                                        .toUpperCase(),
                                    style: GoogleFonts.bebasNeue(
                                      fontSize: 24.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              charity['isFavorited']
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color:
                                  charity['isFavorited']
                                      ? const Color(0xFF64C8D8)
                                      : Colors.grey,
                            ),
                            onPressed: () => toggleFavorite(index),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4.0),
                      // Charity Card
                      Card(
                        margin: const EdgeInsets.only(bottom: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Charity Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.network(
                                  charity['imageUrl'] ?? '',
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) =>
                                          const Icon(
                                            Icons.broken_image,
                                            size: 80,
                                          ),
                                ),
                              ),
                              const SizedBox(width: 16.0),
                              // Charity Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 8.0),
                                    Text(
                                      charity['description'] ?? '',
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        color: Colors.grey,
                                      ),
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8.0),
                                    Text(
                                      charity['location'] ?? '',
                                      style: const TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blueGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
    );
  }
}

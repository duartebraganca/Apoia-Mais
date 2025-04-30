import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Import Google Fonts package

class ExploreView extends StatefulWidget {
  const ExploreView({super.key});

  @override
  State<ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<ExploreView> {
  // List of charities with their details
  final List<Map<String, dynamic>> charities = [
    {
      'name': 'Charity 1',
      'image': 'https://i.insider.com/61b104920ee537001845596d?width=800&format=jpeg&auto=webp',
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Cascais',
      'isFavorited': false,
    },
    {
      'name': 'Charity 2',
      'image': 'https://i.insider.com/61b104920ee537001845596d?width=800&format=jpeg&auto=webp',
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Cascais',
      'isFavorited': false,
    },
    {
      'name': 'Charity 3',
      'image': 'https://i.insider.com/61b104920ee537001845596d?width=800&format=jpeg&auto=webp',
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Cascais',
      'isFavorited': false,
    },
    {
      'name': 'Charity 4',
      'image': 'https://i.insider.com/61b104920ee537001845596d?width=800&format=jpeg&auto=webp',
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Cascais',
      'isFavorited': false,
    },
  ];

  // Toggle favorite status
  void toggleFavorite(int index) {
    setState(() {
      charities[index]['isFavorited'] = !charities[index]['isFavorited'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Charity List
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: charities.length,
        itemBuilder: (context, index) {
          final charity = charities[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Charity Name and Favorite Icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      charity['name'].toUpperCase(), // Convert name to uppercase
                      style: GoogleFonts.bebasNeue(
                        fontSize: 24.0, // Font size for Bebas Neue
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      charity['isFavorited']
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: charity['isFavorited'] ? Colors.red : Colors.grey,
                    ),
                    onPressed: () => toggleFavorite(index),
                  ),
                ],
              ),
              const SizedBox(height: 8.0),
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
                          charity['image'],
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      // Charity Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 8.0),
                            // Charity Description
                            Text(
                              charity['description'],
                              style: const TextStyle(
                                fontSize: 14.0,
                                color: Colors.grey,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8.0),
                            // Charity Location
                            Text(
                              charity['location'],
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
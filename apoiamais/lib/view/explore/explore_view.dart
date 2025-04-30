import 'package:flutter/material.dart';

class ExploreView extends StatefulWidget {
  const ExploreView({super.key});

  @override
  State<ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<ExploreView> {
  // List of charities with their details
  final List<Map<String, dynamic>> charities = [
    {
      'name': 'Charity Name',
      'image': 'https://via.placeholder.com/80', // Replace with actual image URLs
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Caecais',
      'isFavorited': false,
    },
    {
      'name': 'Charity Name',
      'image': 'https://via.placeholder.com/80',
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Caecais',
      'isFavorited': false,
    },
    {
      'name': 'Charity Name',
      'image': 'https://via.placeholder.com/80',
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Caecais',
      'isFavorited': false,
    },
    {
      'name': 'Charity Name',
      'image': 'https://via.placeholder.com/80',
      'description': 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
      'location': 'Caecais',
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
          return Card(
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
                        // Charity Name and Favorite Icon
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                charity['name'],
                                style: const TextStyle(
                                  fontSize: 16.0,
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
                                color: charity['isFavorited']
                                    ? Colors.red
                                    : Colors.grey,
                              ),
                              onPressed: () => toggleFavorite(index),
                            ),
                          ],
                        ),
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
          );
        },
      ),
    );
  }
}
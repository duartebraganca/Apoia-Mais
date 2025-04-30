import 'package:flutter/material.dart';

class CTypesView extends StatelessWidget {
  const CTypesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(20.0), // Increased padding around the search bar
            child: SizedBox(
              height: 40.0, // Keep the search bar slightly smaller
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.grey.shade200, // Light background for the search bar
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0), // Rounded edges for the search bar
                    borderSide: BorderSide.none, // Remove the border
                  ),
                ),
              ),
            ),
          ),
          // Buttons Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0), // More space between buttons and screen edges
              child: GridView.count(
                crossAxisCount: 2, // 2 columns
                crossAxisSpacing: 16.0, // Space between columns
                mainAxisSpacing: 16.0, // Space between rows
                childAspectRatio: 0.8, // Make buttons taller (height > width)
                children: [
                  _buildButton(context, 'Ambiente & Bem-Estar Animal', Colors.pink.shade50),
                  _buildButton(context, 'Cultura', Colors.blue.shade50),
                  _buildButton(context, 'Educação', Colors.green.shade50),
                  _buildButton(context, 'Serviços Sociais', Colors.amber.shade50),
                  _buildButton(context, 'Comunidade', Colors.purple.shade50),
                  _buildButton(context, 'Saúde', Colors.teal.shade50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context, String text, Color color) {
    const Color borderColor = Color(0xFF9FBBCC); // Border color
    const Color textColor = Color(0xFF9FBBCC); // Text color
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color, // Lighter button color
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0), // Rounded edges for buttons
          side: const BorderSide(color: borderColor, width: 1.0), // Thinner border
        ),
        padding: const EdgeInsets.symmetric(vertical: 24.0), // Larger height for buttons
      ),
      onPressed: () {
        // Handle button press
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$text pressed')),
        );
      },
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 16.0, // Smaller text size
            fontWeight: FontWeight.bold,
            color: textColor, // Text color #9FBBCC
          ),
        ),
      ),
    );
  }
}
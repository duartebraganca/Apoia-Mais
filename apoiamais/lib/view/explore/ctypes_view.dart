import 'package:apoiamais/view/explore/explore_view.dart';
import 'package:flutter/material.dart';

class CTypesView extends StatelessWidget {
  const CTypesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(20.0), // Padding around the search bar
            child: SizedBox(
              height: 50.0, // Taller search bar
              child: TextField(
                style: const TextStyle(
                  color: Color(0xFFD9D9D9), // Text color inside the search bar
                ),
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: const TextStyle(
                    color: Color(0xFFD9D9D9), // Hint text color
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFFD9D9D9), // Icon color
                  ),
                  filled: true,
                  fillColor: Colors.white, // White background for the search bar
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0), // Rounded edges for the search bar
                    borderSide: const BorderSide(
                      color: Color(0xFFD9D9D9), // Border color
                      width: 1.5, // Border thickness
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0), // Rounded edges for the enabled state
                    borderSide: const BorderSide(
                      color: Color(0xFFD9D9D9), // Border color
                      width: 1.5, // Border thickness
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0), // Rounded edges for the focused state
                    borderSide: const BorderSide(
                      color: Color(0xFFD9D9D9), // Border color
                      width: 1.5, // Border thickness
                    ),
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
}

  Widget _buildButton(BuildContext context, String text, Color color) {
  const Color borderColor = Color(0xFF9FBBCC); // Border color
  const Color textColor = Color(0xFF9FBBCC); // Text color

  // Split the text into two lines for "Ambiente & Bem-estar Animal"
  final isMultiLine = text == 'Ambiente & Bem-Estar Animal';
  final textParts = isMultiLine ? ['Ambiente &', 'Bem-estar Animal'] : [text];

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
      // Navigate to the ExploreView page
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ExploreView()),
      );
    },
    child: Center(
      child: isMultiLine
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: textParts
                  .map((line) => Text(
                        line,
                        style: const TextStyle(
                          fontSize: 16.0, // Smaller text size
                          fontWeight: FontWeight.bold,
                          color: textColor, // Text color #9FBBCC
                        ),
                        textAlign: TextAlign.center,
                      ))
                  .toList(),
            )
          : Text(
              text,
              style: const TextStyle(
                fontSize: 16.0, // Smaller text size
                fontWeight: FontWeight.bold,
                color: textColor, // Text color #9FBBCC
              ),
              textAlign: TextAlign.center,
            ),
    ),
  );
}
import 'package:flutter/material.dart';

class CTypesView extends StatelessWidget {
  // Add a callback function parameter
  final VoidCallback onCategorySelected;
  
  const CTypesView({
    super.key, 
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              height: 50.0,
              child: TextField(
                style: const TextStyle(
                  color: Color(0xFFD9D9D9),
                ),
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: const TextStyle(
                    color: Color(0xFFD9D9D9),
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFFD9D9D9),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0),
                    borderSide: const BorderSide(
                      color: Color(0xFFD9D9D9),
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0),
                    borderSide: const BorderSide(
                      color: Color(0xFFD9D9D9),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24.0),
                    borderSide: const BorderSide(
                      color: Color(0xFFD9D9D9),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Buttons Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
                childAspectRatio: 0.8,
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
    const Color borderColor = Color(0xFF9FBBCC);
    const Color textColor = Color(0xFF9FBBCC);

    final isMultiLine = text == 'Ambiente & Bem-Estar Animal';
    final textParts = isMultiLine ? ['Ambiente &', 'Bem-estar Animal'] : [text];

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.0),
          side: const BorderSide(color: borderColor, width: 1.0),
        ),
        padding: const EdgeInsets.symmetric(vertical: 24.0),
      ),
      onPressed: () {
        // Call the callback function instead of Navigator.push
        onCategorySelected();
        
        // You can also pass the category name if needed
        // onCategorySelected(text);
      },
      child: Center(
        child: isMultiLine
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: textParts
                    .map((line) => Text(
                          line,
                          style: const TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                          textAlign: TextAlign.center,
                        ))
                    .toList(),
              )
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
                textAlign: TextAlign.center,
              ),
      ),
    );
  }
}
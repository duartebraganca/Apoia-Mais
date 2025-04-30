import 'package:flutter/material.dart';

class SharedAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SharedAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        backgroundColor: const Color(0xFF4A5759),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Apoia',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '+',
              style: TextStyle(
                color: Color(0xFF5BA1AB),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 2,
      );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

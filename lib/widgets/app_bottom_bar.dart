import 'package:flutter/material.dart';

// Shared navigation bar used on the main screens.
class AppBottomBar extends StatelessWidget {
  const AppBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: BottomAppBar(
        height: 56,
        padding: EdgeInsets.zero,
        color: Colors.transparent,
        elevation: 0,
        child: Row(
          children: [
            Expanded(
              child: IconButton(
                onPressed: () {},
                tooltip: 'Favoritter',
                icon: const Stack(
                  alignment: Alignment.center,
                  children: [
                    // The filled heart shows red through the black outline.
                    Icon(Icons.favorite, color: Colors.red),
                    Icon(Icons.favorite_border, color: Colors.black),
                  ],
                ),
              ),
            ),
            const VerticalDivider(color: Colors.black, thickness: 1),
            Expanded(
              child: IconButton(
                onPressed: () {
                  // Return to the first screen in the navigation stack.
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                tooltip: 'Hjem',
                icon: const Icon(Icons.home),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.black),
              ),
            ),
            const VerticalDivider(color: Colors.black, thickness: 1),
            Expanded(
              child: IconButton(
                onPressed: () {},
                tooltip: 'Indkøbsliste',
                icon: const Icon(Icons.shopping_cart_outlined),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

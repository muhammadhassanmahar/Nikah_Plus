import 'package:flutter/material.dart';
import 'discover_matches_screen.dart';
import 'quick_matches_screen.dart';
import 'swipe_matches_screen.dart';

class SwipeScreensWrapper extends StatelessWidget {
  const SwipeScreensWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        children: const [
          DiscoverMatchesScreen(),
          QuickMatchesScreen(),
          SwipeMatchesScreen(),
        ],
      ),
    );
  }
}

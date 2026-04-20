import 'package:flutter/material.dart';
import '../widgets/custom_bottom_nav.dart';
import 'explore_screen.dart';
import 'match_screen.dart';
import 'saved_screen.dart';
import 'profile_screen.dart';

class HomePage extends StatefulWidget {
  final int initialIndex;
  const HomePage({Key? key, this.initialIndex = 0}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  final List<Widget> _screens = [
    const ExploreScreen(),
    const MatchScreen(),
    const SavedScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // The selected tab's body
          IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          
          // Reusable Bottom Navigation overlays the content
          CustomBottomNav(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ],
      ),
    );
  }
}

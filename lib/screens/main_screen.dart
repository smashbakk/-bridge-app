import 'package:flutter/material.dart';

import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'library_screen.dart';
import 'profile_screen.dart';
import 'reflection_screen.dart';
import 'session_screen.dart';

/// Hosts the bottom navigation bar and coordinates the 5 main tabs.
///
/// Each tab's widget is kept alive via [IndexedStack] so switching tabs
/// preserves scroll position and in-progress state (e.g. a partially typed
/// search query in the Library tab).
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  static const _pages = [
    HomeScreen(),
    SessionScreen(),
    ReflectionScreen(),
    LibraryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BridgeBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

class Curvednavigation extends StatefulWidget {
  const Curvednavigation({super.key});

  @override
  State<Curvednavigation> createState() => _CurvednavigationState();
}

class _CurvednavigationState extends State<Curvednavigation> {
  int _currentIndex = 0;

  // List of icons for the navigation bar
  final List<Widget> _navigationItems = const [
    Icon(Icons.home),
    Icon(Icons.dashboard),
    Icon(Icons.shopping_cart),
    Icon(Icons.settings),
    Icon(Icons.person)
  ];

  // List of pages corresponding to the navigation items
  final List<Widget> _pages = const [
    Center(child: Text('Home Page')),
    Center(child: Text('Dashboard Page')),
    Center(child: Text('Shopping Cart Page')),
    Center(child: Text('Settings Page')),
    Center(child: Text('Profile Page')),
  ];

  // List of colors corresponding to each page
  final List<Color> _colors = const [
    Colors.blue,
    Colors.green,
    Colors.red,
    Color.fromARGB(255, 249, 229, 55),
    Colors.purple
  ];

  // Variable for background and appbar color
  Color bgColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Bottom Navigation",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30, // Font size for AppBar
          ),
        ),
        backgroundColor: bgColor, // AppBar color changes dynamically
      ),
      body: Container(
        color: bgColor, // Set background color dynamically
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        animationDuration: const Duration(milliseconds: 250),
        items: _navigationItems,
        backgroundColor: bgColor, // Match the background color
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Update current page index
            bgColor = _colors[index]; // Change background and AppBar color
          });
        },
      ),
    );
  }
}

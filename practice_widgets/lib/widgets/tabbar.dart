import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // Number of tabs
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal[700], // Custom AppBar color
          title: const Text(
            "WhatsApp",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: const TabBar(
            indicatorColor: Colors.white, // Custom indicator color
            indicatorWeight: 3.0, // Thicker indicator
            labelColor: Colors.white, // Selected tab label color
            unselectedLabelColor: Colors.grey, // Unselected tab label color
            tabs: [
              Tab(icon: Icon(Icons.camera_alt), text: 'CAMERA'),
              Tab(icon: Icon(Icons.chat_bubble_outline), text: 'CHATS'),
              Tab(icon: Icon(Icons.update), text: 'STATUS'),
              Tab(icon: Icon(Icons.call), text: 'CALLS'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // First Tab: CAMERA
            Center(
              child: Icon(
                Icons.camera_alt,
                size: 100.0,
                color: Colors.grey,
              ),
            ),
            // Second Tab: CHATS
            Center(
              child: Text(
                'Your Chats will appear here',
                style: TextStyle(fontSize: 18.0, color: Colors.teal),
              ),
            ),
            // Third Tab: STATUS
            Center(
              child: Text(
                'Your Status updates will appear here',
                style: TextStyle(fontSize: 18.0, color: Colors.teal),
              ),
            ),
            // Fourth Tab: CALLS
            Center(
              child: Text(
                'Your Call logs will appear here',
                style: TextStyle(fontSize: 18.0, color: Colors.teal),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



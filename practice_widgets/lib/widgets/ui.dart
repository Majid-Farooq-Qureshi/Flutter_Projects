import 'package:flutter/material.dart';

class UI extends StatelessWidget {
  const UI({super.key});

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;
    
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Align items to start (left)
          children: [
            Stack(
              children: [
                // White container (background)
                SizedBox(
                  height: 700, // Adjust the height
                  width: w, // Take full screen width
                  //color: const Color.fromARGB(208, 255, 255, 255),
                ),
                // Red container inside stack
                Positioned(
                  child: Container(
                    height: 650, // Adjust the height
                    width: w,
        
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image : NetworkImage('https://image.cdn2.seaart.ai/2023-09-10/16776776335287301/2cddd0d77eb7d7b6e2d245e7d868625d14a555ff_high.webp'),
                    ),
                  ),
                ),
              ),
                // CircleAvatar at the bottom right
                const Positioned(
                  bottom: 0,
                  right: 20,
                  child: CircleAvatar(
                    backgroundColor: Color.fromARGB(255, 8, 186, 213),
                    radius: 50,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20), // Add space between stack and text
            const Padding(
              padding: EdgeInsets.only(left: 16),
              child: Text(
                "Madrid city tour\nfor Designers",
                style: TextStyle(
                  fontSize: 30, // Reduced size to fit better
                  fontWeight: FontWeight.bold, // Make it bold
                ),
              ),
            ),
            const SizedBox(height: 20), // Add more spacing for future content
            // Add additional content here if needed
        
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                rowIconText('20', Icons.favorite_rounded),
                rowIconText('50', Icons.inbox),
                rowIconText('23', Icons.message_rounded),
                rowIconText('89', Icons.emoji_emotions),
              ],
            ),
            const Divider(),
            const Text("The sun dipped below the horizon, casting hues of orange and pink across the sky. A gentle breeze rustled through the trees, whispering secrets of the past to anyone willing to listen. In the distance, the faint hum of city life continued, but here, in this quiet corner of the world, time seemed to slow down. The old wooden bench, weathered by years of rain and sun, stood as a silent witness to countless conversations and moments of solitude. A lone figure sat there, lost in thought, watching the world transition from day to night, as the first stars began to appear, twinkling like distant lanterns in the vast expanse of the universe.")
          ],
        ),
      ),
    );
  }
}

Widget rowIconText(String text, IconData icon){
  return  Row(
                children: [
                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                   Icon(icon),
                ],
              );
}

import 'package:flutter/material.dart';

class Content extends StatelessWidget {
  const Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Stack(
        children: [
          // Background Circles
          Positioned(
            right: -50,
            top: -50,
            child: Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            left: -100,
            bottom: -150,
            child: Container(
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),

          // VISA logo
          const Positioned(
            left: 40,
            top: 20,
            child: Text(
              'VISA',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 60,
                color: Color.fromARGB(255, 6, 12, 198),
                letterSpacing: 2.0,
              ),
            ),
          ),

          // Sim Image
          const Positioned(
            right: 30,
            top: 30,
            child: SizedBox(
              height: 40,
              child: Image(image: AssetImage('assets/sim.png')),
            ),
          ),

          // Card description
          const Positioned(
            left: 40,
            top: 90,
            child: Text(
              'It\'s where you want to be',
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ),

          // Card number and name
          const Positioned(
            left: 40,
            bottom: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '5678 3489 0126 8906',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'MAJID FAROOQ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

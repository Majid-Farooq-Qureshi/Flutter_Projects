import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class Animationtext extends StatelessWidget {
  const Animationtext({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text("Animation ",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 50,
        )),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        children: [
          AnimatedTextKit(animatedTexts:[TypewriterAnimatedText("MAJID")
          ],
          ),
        ],
      ),
    );
  }
}
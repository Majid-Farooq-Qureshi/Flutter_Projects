import 'package:flutter/material.dart';
import 'package:practice_widgets/widgets/visa_content.dart';

class VisaCard extends StatelessWidget {
  const VisaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 162, 231, 82),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          width: double.infinity,
          height: 400,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 191, 255, 118),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Content(),
        ),
      ),
    );
  }
}

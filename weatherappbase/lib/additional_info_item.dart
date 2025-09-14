import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AdditionalInfoItem extends StatelessWidget {
    final IconData icon;
    final String text;
    final String value;

  const AdditionalInfoItem({
    super.key,
    required this.icon,
    required this.text,
    required this.value,});

  @override
  Widget build(BuildContext context) {
    return Column(
                        children: [
                          Icon(
                            icon,
                            size: 40,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            text,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            value,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
    );
  }
}
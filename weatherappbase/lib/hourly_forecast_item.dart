import 'package:flutter/material.dart';

class HourlyForecastItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String temp;  
  const HourlyForecastItem({super.key, required this.time, required this.icon, required this.temp,});

  @override
  Widget build(BuildContext context) {
    return  Card(
                      elevation: 100,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            const SizedBox(height: 5,width: 150,),
                            Text(
                               time,
                               style: const TextStyle(
                                 fontSize: 25,
                               fontWeight: FontWeight.bold,
                               ),
                             ),
                             const SizedBox(height: 5),
                             Icon(
                               icon,
                               size: 40,
                             ),
                            const SizedBox(height: 5),
                             Text(
                               temp,
                               style: const TextStyle(
                                 fontSize: 15,
                                 fontWeight: FontWeight.bold,
                               ),
                             ),
                          ],
                        ),
                      ),
                    );
  }
}


 
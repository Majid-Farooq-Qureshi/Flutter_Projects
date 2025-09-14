import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:weatherappbase/additional_info_item.dart';
import 'package:weatherappbase/hourly_forecast_item.dart';
import 'package:http/http.dart' as http;
import 'package:weatherappbase/secrets.dart';


class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  double temp = 0;

  @override
  void initState(){
    super.initState();
    getCurrentWeather();
  }

  Future getCurrentWeather() async {
    try {
      String cityName = 'London';
    final res = await http.get(
      Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$openWeatherAPIKey'),
    );
      final data = jsonDecode(res.body);
      if (int.parse(data['cod'])!=200) {
        throw 'An unexpected error occurred';
        
      }
      setState(() {
              temp =(data['list'][0]['main']['temp']);
      });
    } catch (e) {
      throw e.toString();
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Add your onPressed code here!
              print('Settings icon pressed');
            },
          ),
        ],
      ),
      body: temp == 0?
      const CircularProgressIndicator() :
       SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      children: [
                        // Apply the blur effect
                        BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.0),
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        // Center the content inside the Card
                         Center(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '$temp K',
                                  style: const TextStyle(
                                    fontSize: 70,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Icon(
                                  Icons.cloud,
                                  size: 88,
                                ),
                               const  SizedBox(height: 10),
                                const Text(
                                  'rain',
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],  
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Weather Forecast',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              const SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.cloud,
                      temp: '301',
                      
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.sunny,
                      temp: '301',
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.cloud,
                      temp: '301',
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.sunny,
                      temp: '301',
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.cloud,
                      temp: '301',
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.sunny,
                      temp: '301',
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.cloud,
                      temp: '301',
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.sunny,
                      temp: '301',
                    ),
                    HourlyForecastItem(
                      time: '9:00', 
                      icon: Icons.cloud,
                      temp: '301',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Additional Information',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                    AdditionalInfoItem(
                      icon: Icons.water_drop,
                      text: 'Humidity',
                      value: '91',
                      ),
                    AdditionalInfoItem(
                      icon: Icons.air,
                      text: 'Wind Speed',
                      value: '7.5',
                    ),
                    AdditionalInfoItem(
                      icon:Icons.beach_access,
                      text: 'Pressure',
                      value: '1000',
                    ),
                ]
              ),
              
              
            ],
          ),
        ),
      ),
    );
  }
}


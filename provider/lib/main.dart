import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/home_page.dart';
import 'package:provider_practice/user_name.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(  
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 89, 65, 128)),
        useMaterial3: true,
      ),
      
      home: ChangeNotifierProvider(
        create:(context)=>Username(),
        child: Homepage(),
      )
    );
  }
}



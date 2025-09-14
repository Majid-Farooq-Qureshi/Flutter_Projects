import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:practice_widgets/widgets/ui.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensure Flutter binding is initialized
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAmlNUtSXe130ufZwzF0qmceoC2gpc855U",
      projectId: "days-73e4d",
      messagingSenderId: "768427515580",
      appId: "1:768427515580:web:e141014707c06bdb6cfab9",
  ));
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.light, primaryColor: const Color.fromARGB(255, 18, 194, 94),
      ),
      debugShowCheckedModeBanner: false,
      home: const UI(),
    );
  }
}


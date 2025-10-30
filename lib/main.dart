import 'package:flutter/material.dart';
import 'package:shop_now/Screens/home.dart';
import 'package:shop_now/Screens/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
      routes: {
        '/home': (context)=>HomeScreen(),
      },
    );
  }
}

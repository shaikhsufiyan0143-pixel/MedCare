import 'package:flutter/material.dart';
import 'package:med_care/home%20&%20navigation/bottom_navigation.dart';
import 'sign_up_screens/splash_screen.dart';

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
      home: BottomNavigation()

    );
  }
}

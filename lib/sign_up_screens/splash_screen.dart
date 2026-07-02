import 'dart:async';

import 'package:flutter/material.dart';
import 'package:med_care/sign_up_screens/screen_1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  

  @override
  
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Timer(
      Duration(seconds: 5),
        ()=> Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Screen1()))
    );
  }
  
  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF26408B),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/Logo.png'),
            SizedBox(height: 10,),

          ],
        ),
      ),
    );
  }
}

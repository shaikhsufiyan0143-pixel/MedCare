import 'package:flutter/material.dart';

class VideocallScreen extends StatefulWidget {
  const VideocallScreen({super.key});

  @override
  State<VideocallScreen> createState() => _VideocallScreenState();
}

class _VideocallScreenState extends State<VideocallScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      body: Column(
        children: [
          Container(
            height: 804,
            width: double.infinity,
            child: Image.asset('assets/video_call.png',
              fit: BoxFit.cover,
            ),
          )
        ],
      ),
    );
  }
}

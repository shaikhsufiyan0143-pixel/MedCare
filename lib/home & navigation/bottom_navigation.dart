import 'package:flutter/material.dart';
import 'package:med_care/history_screen/history_upcoming_screen.dart';
import 'package:med_care/home & navigation/deshboard_screen.dart';
import 'package:med_care/home & navigation/history_screen.dart' hide HistoryScreen;
import 'package:med_care/home & navigation/profile_screen.dart';
import 'package:med_care/home & navigation/service_screen.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {

  int selectedIndex = 0;

  final List<Widget> pages = [
    DeshboardScreen(),
    ServiceScreen(),
    HistoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,


        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home,size: 38,),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.cleaning_services),
            label: 'Services',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
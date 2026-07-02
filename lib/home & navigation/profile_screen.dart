import 'package:flutter/material.dart';

// ✅ Your separate screens
import 'package:med_care/Profile/prescriptionhistory_screen.dart';
import 'package:med_care/Profile/healthhistory_screen.dart';
import 'package:med_care/Profile/transaction_screen.dart';
import 'package:med_care/Profile/accountsetting_screen.dart';
import 'package:med_care/Profile/notification_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      /// APPBAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.black),
        ),
      ),

      /// BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// PROFILE CARD
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage("assets/sufiyan.jpeg"),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sufiyan Shaikh",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "sufiyanshaikh@example.com",
                        style: TextStyle(color: Colors.grey),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "+91 9376509868",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// MENU TITLE
            const Text(
              "Menu",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 15),

            /// PRESCRIPTION
            menuButton(
              context,
              Icons.description,
              "Prescription History",
              "Check all prescriptions",
              const PrescriptionHistoryScreen(),
            ),

            const SizedBox(height: 12),

            /// HEALTH HISTORY
            menuButton(
              context,
              Icons.favorite_border,
              "Health History",
              "View medical history",
              const HealthHistoryScreen(),
            ),

            const SizedBox(height: 12),

            /// TRANSACTION
            menuButton(
              context,
              Icons.receipt_long,
              "Transactions",
              "View payment history",
              const TransactionScreen(), // ✅ FIXED
            ),

            const SizedBox(height: 25),

            /// GENERAL INFO
            const Text(
              "General Information",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 15),

            /// ACCOUNT SETTINGS
            menuButton(
              context,
              Icons.settings,
              "Account Settings",
              "Manage your account",
              const AccountSettingScreen(),
            ),

            const SizedBox(height: 12),

            /// NOTIFICATIONS
            menuButton(
              context,
              Icons.notifications_none,
              "Notifications",
              "Manage notification settings",
              const NotificationScreen(),
            ),

            const SizedBox(height: 20),

            /// DARK MODE
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.dark_mode_outlined,
                    color: Color(0xff243c96),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Text(
                      "Dark Mode",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Switch(
                    value: isDarkMode,
                    activeColor: const Color(0xff243c96),
                    onChanged: (value) {
                      setState(() {
                        isDarkMode = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// 🔥 LOGOUT BUTTON
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.green.shade100),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {

                  /// 👉 simple logout action
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Logged Out Successfully"),
                    ),
                  );

                  /// 👉 OPTIONAL (navigate to login screen)
                  // Navigator.pushAndRemoveUntil(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => const LoginScreen()),
                  //   (route) => false,
                  // );
                },
                child: const Text(
                  "Log Out",
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 COMMON MENU BUTTON
  Widget menuButton(
      BuildContext context,
      IconData icon,
      String title,
      String subtitle,
      Widget screen,
      ) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        elevation: 1,
        padding: const EdgeInsets.all(15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      },
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold)),
                Text(subtitle,
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios,
              size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}
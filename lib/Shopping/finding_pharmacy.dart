import 'package:flutter/material.dart';

class FindingPharmacyScreen extends StatelessWidget {
  const FindingPharmacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // outer background
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              /// 🔹 IMAGE (pharmacy icon)
              Image.asset('assets/phar.png'),
              SizedBox(height: 10,),

              const SizedBox(height: 20),

              /// 🔹 TITLE
              const Text(
                "Finding Nearest Pharmacy...",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 25),

              /// 🔹 INFO 1
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.add_circle_outline, size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Pricing, product availability, and shipping methods may differ.",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              /// 🔹 INFO 2
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.add_circle_outline, size: 18),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Select the delivery method that fits your requirements. Same-Day Delivery and Next-Day Delivery",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
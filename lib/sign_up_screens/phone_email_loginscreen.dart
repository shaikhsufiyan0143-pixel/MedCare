import 'package:flutter/material.dart';
import 'package:med_care/sign_up_screens/verification_screen.dart';

class PhoneEmailLoginScreen extends StatefulWidget {
  const PhoneEmailLoginScreen({super.key});

  @override
  State<PhoneEmailLoginScreen> createState() => _PhoneEmailLoginScreenState();
}

class _PhoneEmailLoginScreenState extends State<PhoneEmailLoginScreen> {

  bool isPhone = true;

  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 10),

            const Text(
              "Enter your phone number or email",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            /// TAB BAR
            Row(
              children: [

                /// PHONE TAB
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isPhone = true;
                      });
                    },
                    child: Column(
                      children: [
                        Text(
                          "No Phone",
                          style: TextStyle(
                            color: isPhone ? Colors.blue : Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 2,
                          color: isPhone ? Colors.blue : Colors.grey.shade300,
                        )
                      ],
                    ),
                  ),
                ),

                /// EMAIL TAB
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isPhone = false;
                      });
                    },
                    child: Column(
                      children: [
                        Text(
                          "Email",
                          style: TextStyle(
                            color: !isPhone ? Colors.blue : Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 2,
                          color: !isPhone ? Colors.blue : Colors.grey.shade300,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// PHONE FIELD
            if (isPhone)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text("No Phone"),

                  const SizedBox(height: 8),

                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: "Enter phone number",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Is there an issue with your phone number?",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),

            /// EMAIL FIELD
            if (!isPhone)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const Text("Email"),

                  const SizedBox(height: 8),

                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: "Enter your email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Is there an issue with your email?",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),

            const Spacer(),

            /// LOGIN BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>VerificationScreen()));

                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Login",
                  style: TextStyle(fontSize: 16,color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 15),

            Center(
              child: RichText(
                text: const TextSpan(
                  text: "Don't have a MedCare account yet? ",
                  style: TextStyle(color: Colors.grey),
                  children: [
                    TextSpan(
                      text: "Sign up,",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
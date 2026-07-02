import 'package:flutter/material.dart';
import 'package:med_care/sign_up_screens/phone_email_loginscreen.dart';

class OtpScreen extends StatefulWidget {

  final bool isPhone;
  final String value;

  const OtpScreen({
    Key? key,
    required this.isPhone,
    required this.value,
  }) : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  Widget otpBox() {

    return SizedBox(
      width: 60,

      child: TextField(
        textAlign: TextAlign.center,
        maxLength: 1,
        keyboardType: TextInputType.number,

        decoration: const InputDecoration(
          counterText: "",
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Register"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height: 40),

            Text(
              widget.isPhone
                  ? "Enter the 4-digit verification code (OTP) sent to your phone"
                  : "Enter the 4-digit verification code (OTP) sent to your email",

              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 10),

            Text(
              widget.value,

              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                otpBox(),
                otpBox(),
                otpBox(),
                otpBox(),
              ],
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>PhoneEmailLoginScreen()));
                },

                child: const Text("Continue"),
              ),
            ),

            const SizedBox(height: 10),

            const Text("Resend in 60 seconds")

          ],
        ),
      ),
    );
  }
}
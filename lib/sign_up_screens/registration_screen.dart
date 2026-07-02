import 'package:flutter/material.dart';
import 'otp_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  bool isPhoneSelected = true;

  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  bool isChecked = false;

  @override
  void dispose() {
    phoneController.dispose();
    emailController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Complete Personal Identification",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 5),

              const Text(
                "You can connect with all healthcare facilities you've previously visited.",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 25),

              Row(
                children: [

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isPhoneSelected = true;
                      });
                    },

                    child: Column(
                      children: [

                        Text(
                          "No Phone",
                          style: TextStyle(
                            color: isPhoneSelected
                                ? Colors.blue
                                : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Container(
                          height: 2,
                          width: 80,
                          color: isPhoneSelected
                              ? Colors.blue
                              : Colors.transparent,
                        )

                      ],
                    ),
                  ),

                  const SizedBox(width: 30),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isPhoneSelected = false;
                      });
                    },

                    child: Column(
                      children: [

                        Text(
                          "Email",
                          style: TextStyle(
                            color: !isPhoneSelected
                                ? Colors.blue
                                : Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Container(
                          height: 2,
                          width: 80,
                          color: !isPhoneSelected
                              ? Colors.blue
                              : Colors.transparent,
                        )

                      ],
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 20),

              isPhoneSelected
                  ? TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Phone Number",
                  border: OutlineInputBorder(),
                ),
              )

                  : TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField(
                items: const [

                  DropdownMenuItem(
                      value: "Male",
                      child: Text("Male")),

                  DropdownMenuItem(
                      value: "Female",
                      child: Text("Female")),

                ],

                onChanged: (value) {},

                decoration: const InputDecoration(
                  labelText: "Gender",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                decoration: const InputDecoration(
                  labelText: "Date of Birth",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [

                  Checkbox(
                    value: isChecked,

                    onChanged: (v) {
                      setState(() {
                        isChecked = v!;
                      });
                    },
                  ),

                  const Expanded(
                    child: Text(
                      "You agree to receive information and notifications sent by MedCare",
                      style: TextStyle(fontSize: 12),
                    ),
                  )

                ],
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[800],
                  ),

                  onPressed: () {

                    String value = isPhoneSelected
                        ? phoneController.text
                        : emailController.text;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OtpScreen(
                          isPhone: isPhoneSelected,
                          value: value,
                        ),
                      ),
                    );
                  },

                  child: const Text(
                    "Register",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                      "Already have an account? Click here to log in"),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
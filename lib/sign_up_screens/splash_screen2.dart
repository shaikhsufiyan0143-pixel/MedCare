import 'package:flutter/material.dart';
import 'package:med_care/sign_up_screens/registration_screen.dart';

class SplashScreen2 extends StatefulWidget {
  const SplashScreen2({super.key});

  @override
  State<SplashScreen2> createState() => _SplashScreen2State();
}

class _SplashScreen2State extends State<SplashScreen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Column(
              children: [
                SizedBox(height: 280,),
                Container(
                  child: Image.asset('assets/logo (3).png') ,
                  
                ),
                SizedBox(height: 10,),
                Text('Where here to help keep your health'),


                SizedBox(height: 140,),

                SizedBox(
                  height: 40,
                  width: 350,
                  child:  ElevatedButton(onPressed: (){


                  },
                    child: Text('Next',style: TextStyle(color:Colors.white),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF26408B),



                    ),
                  ),
                ),
                SizedBox(height: 10,),
                SizedBox(
                  height: 40,
                  width: 350,
                  child:  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));


                  },
                    child: Text('Register',style: TextStyle(color: Color(0xFF26408B)),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,



                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

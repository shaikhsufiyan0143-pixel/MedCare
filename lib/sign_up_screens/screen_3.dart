import 'package:flutter/material.dart';
import 'package:med_care/sign_up_screens/splash_screen2.dart';

class Screen3 extends StatefulWidget {
  const Screen3({super.key});

  @override
  State<Screen3> createState() => _Screen3State();
}

class _Screen3State extends State<Screen3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
              child: Column(
                children: [
                  SizedBox(height: 150,),
                  Container(
                    child:Image.asset('assets/layer2.png'),


                  ),
                  SizedBox(height: 10,),

                  Text('Medical Record Data Patient',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),

                  SizedBox(height: 10,),

                  Text('              Easy manage and access \n'
                      'comprehensive health records, including \n'
                      '       medical history, test results, and \n'
                      'treatment plans, all in one secure place. '),


                  SizedBox(height: 130,),

                  SizedBox(
                    height: 40,
                    width: 350,
                    child:  ElevatedButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SplashScreen2()));

                    },
                      child: Text('START',style: TextStyle(color:Colors.white),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF26408B),
                      ),
                    ),
                  )
                ],
              )
          )
        ],
      ),
    );
  }
}

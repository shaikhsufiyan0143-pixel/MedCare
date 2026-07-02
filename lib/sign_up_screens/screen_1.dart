import 'package:flutter/material.dart';
import 'package:med_care/sign_up_screens/screen_2.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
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
                  child:Image.asset('assets/layer1.png'),
                  
                ),
                SizedBox(height: 10,),
                
                Text('Online Consultation',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                
                SizedBox(height: 10,),
                
                Text('Connect with healthcare professional \nvirtually for convenient medical advice \n '
                    '                   and support '),
                SizedBox(height: 130,),

               SizedBox(
                 height: 40,
                 width: 350,
                 child:  ElevatedButton(onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>Screen2()));
                 },
                     child: Text('Next',style: TextStyle(color:Colors.white),),
                 style: ElevatedButton.styleFrom(
                   backgroundColor: Color(0xFF26408B),
                 ),),
               )

                
              ],
            ),
          )
        ],
      ),
    );
  }
}

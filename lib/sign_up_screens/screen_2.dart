import 'package:flutter/material.dart';
import 'package:med_care/sign_up_screens/screen_3.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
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

                Text('24 Hours Ready to serve',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),

                SizedBox(height: 10,),

                Text('        Insent access to expert medical \n assistance.Get the care you need , when \n'
                    '         you need it, with our app'),


                SizedBox(height: 140,),

                SizedBox(
                  height: 40,
                  width: 350,
                  child:  ElevatedButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Screen3()));

                  },
                    child: Text('Next',style: TextStyle(color:Colors.white),),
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

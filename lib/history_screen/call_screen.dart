import 'package:flutter/material.dart';

class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
backgroundColor: Colors.black,
      body: Column(
        children: [
          SizedBox(height: 150,),
         Center(
           child:  Container(
             height: 90,
             width: 200,
             child: Column(
               children: [
               Text('Dr. Giovanni Bianchi',style: TextStyle(color: Colors.white,
                 fontSize: 20,
                 fontWeight: FontWeight.bold),
               ),
                 SizedBox(height: 20,),
                 Text('10:30 mins',style: TextStyle(color: Colors.white70),)
               ],
             )
           ),
           
         ),
          CircleAvatar(
            radius: 70,
            backgroundImage: AssetImage('assets/doc2.png'),
          ),
          SizedBox(height: 300,),
         Center(

           child:  Container(

             child: Row(
               mainAxisAlignment: MainAxisAlignment.center,
               children: [
                 CircleAvatar(
                   radius: 30,
                   backgroundColor: Colors.grey,
                   child: Icon(Icons.volume_up,color: Colors.white,),
                 ),
                 SizedBox(width: 20,),
                 CircleAvatar(
                   radius: 30,
                   backgroundColor: Colors.grey,
                   child: Icon(Icons.mic,color: Colors.white,),
                 ),
                 SizedBox(width: 20,),
                 CircleAvatar(
                   radius: 30,
                   backgroundColor: Colors.red,
                   child: Icon(Icons.call_end,color: Colors.white,),
                 ),
               ],
             ),
           )
         )
        ],
      ),
    );
  }
}

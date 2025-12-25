

import 'package:flutter/material.dart';
import 'package:task_enr_abdrahman/Widget/Welcome_image_widget.dart';
import 'package:task_enr_abdrahman/screens/levels.screen.dart';
 class HomeScreen extends StatelessWidget {
   const HomeScreen({super.key});

   @override
   Widget build(BuildContext context) {
     return SafeArea(
       child: Scaffold(
         backgroundColor: Color(0xff1f1147),
         body: Column(

           children: [
             WelcomeImageWidget(),

             Text.rich(
                 textAlign: TextAlign.center,
                 TextSpan(
               text: "lets Play",
               style: TextStyle(
                 color:Colors.white,
                 fontSize: 40,
                 fontWeight: .bold
               ),
               children: [
                 TextSpan(
                   text: "\nplay Now and Level UP",style: TextStyle(
                   fontSize: 20,
                 )
                 )
               ]
             )),
             SizedBox(height: 30,),

             Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 20),

               child: Column(
                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                 children: <Widget>[
                   ElevatedButton(onPressed:(){
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                         builder: (_) => const LevelsScreen(),
                       ),
                     );
                   },  child:
                   Text("Lest Play",
                     style: TextStyle(
                         color: Colors.white,
                         fontSize: 20),

                   ),
                     style: ElevatedButton.styleFrom(
                         fixedSize: Size(double.maxFinite,60),
                         backgroundColor: Colors.indigoAccent,
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18),
                         )
                     ),),
                   SizedBox(height: 20,),
                   ElevatedButton(onPressed:(){},  child:
                   Text("About",
                     style: TextStyle(
                         color: Colors.indigo,
                         fontSize: 20),

                   ),
                     style: ElevatedButton.styleFrom(
                         fixedSize: Size(double.maxFinite,60),
                         backgroundColor:Color(0xff1f1147),
                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18),
                             side: BorderSide(width: 5,color: Colors.deepPurple))
                     ),),


                 ],
               ),
             )
             
           ],
         ),
       ),
     );
   }
 }


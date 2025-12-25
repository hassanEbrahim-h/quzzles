
import 'package:flutter/material.dart';
import 'package:task_enr_abdrahman/Widget/my_wave_paint_widget.dart';
import 'package:task_enr_abdrahman/gen/assets.gen.dart';

class WelcomeImageWidget extends StatelessWidget {
  const WelcomeImageWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: MyWavePaintWidget(),
      child: Container(
        width: double.maxFinite,
        height: 350,
        decoration: BoxDecoration(
          image: DecorationImage(
              fit:BoxFit .fitWidth ,
              image:Image.asset(Assets.image.screenshot20251225154505.path).image,),
      
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Image.asset(Assets.image.whatsAppImage20251225At21206PM.path,height: 150,),
               SizedBox(height: 10,),
            Text("Quizzles",
              style: TextStyle(
                color: Colors.lightGreenAccent,
                fontSize: 35,
                fontWeight: .bold
            ),)
          ],
        ),
      ),
    );
  }
}
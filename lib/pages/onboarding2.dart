import 'dart:math';

import 'package:day_15/pages/onboarding3.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui_helper/colors.dart';
import '../ui_helper/padding.dart';
import '../ui_helper/utile.dart';
import 'onboarding1.dart';

class onboarding2 extends StatelessWidget {
  const onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(

        // padding: body_padding().padding,
        width: double.infinity,
        height: double.infinity,
        child: Stack(

          alignment: Alignment.bottomLeft,

          children: [


            Positioned(


                top: -150,

                left: -70,


                child: Transform.rotate(

                  angle: pi/7,


                  child: Container(
                    width:480 ,
                    height: 400,
                    decoration: BoxDecoration(
                        color: secondary_color,
                        borderRadius: BorderRadius.circular(40)
                    ),
                  ),
                )
            ),



            Padding(

              padding:body_padding().padding,

              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Create a Task and Assign it to Your Team Members",style: GoogleFonts.nunito(textStyle: custom_text(text_size: 36,text_weight: FontWeight.w700,text_color:text_color )),),
                  SizedBox(height: 12,),
                  Image.asset("assets/images/slider2.png"),

                  SizedBox(height: 16,),

                  custom_button_widget(title: "Sign Up",isOutline: false,

                    onpressed: (){

                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>onboarding3()));

                    },

                  ),
                  SizedBox(height: 16,),

                  custom_button_widget(title: "Login",isOutline: true,),




                ],
              ),
            )

          ],





        ),
      ),




    );
  }
}

import 'dart:math';

import 'package:day_15/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui_helper/colors.dart';
import '../ui_helper/padding.dart';
import '../ui_helper/utile.dart';
import 'onboarding1.dart';
import 'onboarding2.dart';

class onboarding3 extends StatelessWidget {
  const onboarding3({super.key});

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

                  Text("Get Notified when You Get a New Assignment",style: GoogleFonts.nunito(textStyle: custom_text(text_size: 36,text_weight: FontWeight.w700,text_color:text_color )),),
                  SizedBox(height: 12,),
                  Image.asset("assets/images/slider3.png"),

                  SizedBox(height: 16,),

                  custom_button_widget(title: "Sign Up",isOutline: false,

                    onpressed: (){

                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>login_page()));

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

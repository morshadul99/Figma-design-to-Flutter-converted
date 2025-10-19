import 'dart:math';

import 'package:day_15/pages/onboarding2.dart';
import 'package:day_15/ui_helper/colors.dart';
import 'package:day_15/ui_helper/padding.dart';
import 'package:day_15/ui_helper/utile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class onboarding1 extends StatelessWidget {
  const onboarding1({super.key});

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

                  Text("Update progress Your Work for the Team",style: GoogleFonts.nunito(textStyle: custom_text(text_size: 36,text_weight: FontWeight.w700,text_color:text_color )),),
                  SizedBox(height: 12,),
                  Image.asset("assets/images/slider1.png"),

                  SizedBox(height: 16,),

                  custom_button_widget(title: "Sign Up",isOutline: false,

                    onpressed: (){

                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>onboarding2()));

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

// custom_button_widget start now

class custom_button_widget extends StatelessWidget {
   custom_button_widget({
    super.key, this.title,this.isOutline,this.onpressed
  });

   VoidCallback? onpressed;
   bool? isOutline=true;
  String? title;


  @override
  Widget build(BuildContext context) {
    return MaterialButton(


      padding: button_padding().padding,
      minWidth: double.infinity,
      color:isOutline == true?button_transparent_color: button_color,
      height: 56,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40),
            side: BorderSide(

              color: isOutline == true? white_color:transparent_color,
              width: 1.5

            )
      ),


        onPressed: onpressed,

      child: Text("$title",style: GoogleFonts.nunito(textStyle: custom_text(text_size: 17,text_color: Colors.white,text_weight: FontWeight.w600)),),
    );
  }
}

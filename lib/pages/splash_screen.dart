import 'package:day_15/pages/onboarding1.dart';
import 'package:day_15/ui_helper/colors.dart';
import 'package:day_15/ui_helper/padding.dart';
import 'package:day_15/ui_helper/utile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class splash_screen extends StatelessWidget {
  const splash_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: Container(
padding: body_padding().padding,
width: double.infinity,
        height: double.infinity,
        child: Stack(

          alignment: Alignment.center,
          children: [


            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(

                  width: 96,
                  height: 96,

                  decoration: BoxDecoration(

                    color:splash_logo,
                    borderRadius: BorderRadius.circular(8),

                  ),
                  child: Image.asset("assets/images/splash_logo.png",fit: BoxFit.none,),
                ),
                SizedBox(height: 5,),
                Text("RANCANG",style:GoogleFonts.nunito(textStyle: custom_text(text_size: 36,text_color: text_color,text_weight: FontWeight.w700) ,),
                ),

                Text("Your Personal Task Manager",style: GoogleFonts.nunito(textStyle: custom_text(text_weight: FontWeight.w400,text_size: 17,text_color: text_color)),)

              ],
            ),


            Positioned(

              bottom: 50,
              left: 0,
              right: 0,


              child: MaterialButton(


                color: button_color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40)
                ),
                minWidth: double.infinity,
                height: 56,

                onPressed: (){

                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>onboarding1()));

                },

                child: Padding(
                padding: button_padding().padding,
                  child: Row(

                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Get Started",style: GoogleFonts.nunito(textStyle: custom_text(text_size: 17,text_color: white_color,text_weight: FontWeight.w700)),),
                      SizedBox(width: 10,),
                      Icon(Icons.arrow_forward_ios_outlined,color: white_color,size: 17,)
                    ],
                  ),
                ),

            ),
            )



          ],
        ),
      ),
    );
  }
}

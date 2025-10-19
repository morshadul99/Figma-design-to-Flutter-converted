import 'package:day_15/pages/onboarding1.dart';
import 'package:day_15/pages/stepper1.dart';
import 'package:day_15/pages/stepper3.dart';
import 'package:day_15/ui_helper/padding.dart';
import 'package:day_15/ui_helper/utile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui_helper/colors.dart';


class stepper2 extends StatelessWidget {
  const stepper2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(


      appBar: AppBar(


        backgroundColor: primary_color,


        leading: IconButton(

          onPressed: (){

            Navigator.of(context).pop();

          },
          icon: Icon(Icons.arrow_back_ios_new_outlined,color: Colors.white,),),

        title: Image.asset("assets/images/stepper2.png"),
        centerTitle: true,
        toolbarHeight: 100,
      ),


      body: Container(

        width: double.infinity,
        height: double.infinity,

        padding: body_padding().padding,
        child: Column(

          children: [


            custom_button_widget(

              isOutline: false,
              title: "Create Your Own Team",
              onpressed: (){

                Navigator.of(context).push(MaterialPageRoute(builder: (context)=>stepper3()));

              },
            ),


            SizedBox(height: 16,),

            Text("Or",style: GoogleFonts.nunito(textStyle: custom_text(text_weight: FontWeight.w700,text_size: 16,text_color: text_color )),),

            SizedBox(height: 16,),
            custom_button_widget(

              title: "Join Team",
              isOutline: true,
              onpressed: (){


              },

            )


          ],

        ),



      ),

    );
  }
}

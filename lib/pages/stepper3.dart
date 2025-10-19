import 'package:day_15/pages/login_page.dart';
import 'package:day_15/pages/onboarding1.dart';
import 'package:day_15/pages/stepper4.dart';
import 'package:day_15/ui_helper/padding.dart';
import 'package:day_15/ui_helper/utile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui_helper/colors.dart';

class stepper3 extends StatelessWidget {
  const stepper3({super.key});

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



        title: Image.asset("assets/images/stepper3.png"),
        centerTitle: true,
        toolbarHeight: 100,
      ),


      body: Container(

        width: double.infinity,
        height: double.infinity,
        padding: body_padding().padding,


        child: Column(
mainAxisAlignment: MainAxisAlignment.start,

          children: [

            Text("Create Your Team",style: GoogleFonts.nunito(textStyle: custom_text(text_color: profile_text_color,text_size: 16,text_weight: FontWeight.w700)),),

            SizedBox(height: 16,),
            
            Container(

              alignment: Alignment.topLeft,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Create Your Own Team?",style: GoogleFonts.nunito(textStyle: custom_text(text_color: textfield_icon_color,text_size: 16,text_weight: FontWeight.w400)),),
                  SizedBox(height: 16,),

                  custom_textfield_widget(
                    keyboardType: TextInputType.text,
                    prefixIcon: Icons.person_outline,
                    hint_text: "e.g Parto Team",
                  ),

                  SizedBox(height: 20,),

                  custom_button_widget(

                    isOutline: false,
                    title: "Continue",
                    onpressed: (){

                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>stepper4()));

                    },


                  )



                ],
              ),
            )
            
            

          ],
        ),
      ),

    );

  }
}

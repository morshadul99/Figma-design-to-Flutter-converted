import 'package:day_15/pages/stepper5.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui_helper/colors.dart';
import '../ui_helper/padding.dart';
import '../ui_helper/utile.dart';
import 'login_page.dart';
import 'onboarding1.dart';

class stepper4 extends StatelessWidget {
  const stepper4({super.key});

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
        title: Image.asset("assets/images/stepper4.png"),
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

            Text("Enter Your Code Team",style: GoogleFonts.nunito(textStyle: custom_text(text_color: profile_text_color,text_size: 16,text_weight: FontWeight.w700)),),

            SizedBox(height: 16,),

            Container(

              alignment: Alignment.topLeft,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Code Team",style: GoogleFonts.nunito(textStyle: custom_text(text_color: textfield_icon_color,text_size: 16,text_weight: FontWeight.w400)),),
                  SizedBox(height: 16,),

                  custom_textfield_widget(
                    keyboardType: TextInputType.text,
                    prefixIcon: Icons.key,
                    hint_text: "e.g JXHJKH",
                  ),

                  SizedBox(height: 20,),

                  custom_button_widget(

                    isOutline: false,
                    title: "Continue",
                    onpressed: (){

                      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>stepper5()));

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

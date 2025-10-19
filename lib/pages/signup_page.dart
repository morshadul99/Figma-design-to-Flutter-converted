import 'package:day_15/pages/stepper1.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../ui_helper/colors.dart';
import '../ui_helper/padding.dart';
import '../ui_helper/utile.dart';
import 'login_page.dart';
import 'onboarding1.dart';

class signup extends StatelessWidget {
  const signup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: body_padding().padding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.close, color: white_color),
                Spacer(),
                Text(
                  "Sign Up",
                  style: GoogleFonts.nunito(
                    textStyle: custom_text(
                      text_size: 16,
                      text_weight: FontWeight.w700,
                      text_color: smallest_text_color,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 22),

            Text(
              "Your Email Address",
              style: GoogleFonts.nunito(
                textStyle: custom_text(
                  text_size: 16,
                  text_weight: FontWeight.w400,
                  text_color: dark_text_color,
                ),
              ),
            ),
            SizedBox(height: 12),

            custom_textfield_widget(
              hint_text: "enter your email address",
              prefixIcon: Icons.email_outlined,
            ),

            // SizedBox(height: 12,),

            SizedBox(height: 16,),

            custom_button_widget(title: "Continue",isOutline: false,

              onpressed: (){

              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>stepper1()));

              },

            ),


          ],
        ),
      ),

    );
  }
}

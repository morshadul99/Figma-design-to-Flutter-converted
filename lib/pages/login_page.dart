import 'package:day_15/pages/onboarding1.dart';
import 'package:day_15/pages/signup_page.dart';
import 'package:day_15/ui_helper/colors.dart';
import 'package:day_15/ui_helper/padding.dart';
import 'package:day_15/ui_helper/utile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class login_page extends StatelessWidget {
  const login_page({super.key});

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

            SizedBox(height: 12,),

            Text(
              "Your Password",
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

              hint_text: "Enter your password",
              prefixIcon: Icons.key,
              keyboardType: TextInputType.number,
            ),

            SizedBox(height: 20,),

            custom_button_widget(title: "Login",isOutline: false,

              onpressed: (){


              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>signup()));
              },

            ),

            SizedBox(height: 30,),


            Row(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                TextButton(onPressed: (){},
                    child:Text("Forgot Your Password?",textAlign: TextAlign.center,style: GoogleFonts.nunito(textStyle: custom_text(text_weight: FontWeight.w400,text_size: 16,text_color: Color(0xffF8F8F8))),) )

              ],
            )

          ],
        ),
      ),


    );
  }
}


// custom_button_widget start now

class custom_textfield_widget extends StatelessWidget {
  custom_textfield_widget
      ({
    super.key, this.hint_text,this.prefixIcon,this.keyboardType
  });

  String? hint_text;
  TextInputType? keyboardType;

  IconData? prefixIcon;



  @override
  Widget build(BuildContext context) {
    return

      TextField(

        keyboardType: keyboardType,

        style: custom_text(
          text_color: white_color,
          text_size: 16,
          text_weight: FontWeight.w500,
        ),

        decoration: InputDecoration(
          contentPadding: textfield_padding().padding,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
          ),

          filled: true,
          fillColor: primary_color,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: BorderSide(color: textField_text_color),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(40),
            borderSide: BorderSide(color: textField_text_color),
          ),

          hintText: "$hint_text",
          hintStyle: GoogleFonts.nunito(
            textStyle: custom_text(
              text_size: 16,
              text_weight: FontWeight.w400,
              text_color: hintext_color,
            ),
          ),

          prefixIcon: Padding(
            padding: button_padding().padding,
            child: prefixIcon==null?null: Icon(
              prefixIcon,color: textfield_icon_color,
            ),
          ),
        ),
      );


  }
}

import 'dart:typed_data';
import 'package:day_15/pages/stepper2.dart';
import 'package:day_15/ui_helper/colors.dart';
import 'package:day_15/ui_helper/padding.dart';
import 'package:day_15/ui_helper/utile.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'login_page.dart';
import 'onboarding1.dart';

class stepper1 extends StatefulWidget {
  const stepper1({super.key});

  @override
  State<stepper1> createState() => _stepper1State();
}

class _stepper1State extends State<stepper1> {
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


        title: Image.asset("assets/images/stepper1.png"),
        centerTitle: true,
        toolbarHeight: 100,
      ),

      body: Container(

        padding: body_padding().padding,
width: double.infinity,
        child: Column(
          children: [

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                Text("Complete Your Profiles",style: GoogleFonts.nunito(textStyle: custom_text(text_color: profile_text_color,text_size: 16,text_weight: FontWeight.w700)),),
                SizedBox(height: 8,),

                InkWell(

                  onTap: () {

                    pickImage();

                  },

                  
                  child: CircleAvatar(
                    radius:44,

                    backgroundColor: circle_avatar_color,

                    backgroundImage: _imageBytes != null? MemoryImage(_imageBytes!)
                    :null,

                    child: _imageBytes == null? Icon(Icons.camera_alt_outlined,color: Colors.white,):null,



                  ),
                )
              ],
            ),


            // continue sections start now

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 22),

                Text(
                  "Your Full Name",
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
                  hint_text: "Enter your full name",
                  prefixIcon: Icons.person_outline,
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

                custom_button_widget(title: "Continue",isOutline: false,

                  onpressed: (){


                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>stepper2()));
                  },

                ),


              ],
            )


          ],
        ),
      ),

    );
  }

  Uint8List? _imageBytes;

  Future<void> pickImage() async{

    final ImagePicker picker = ImagePicker();

    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);

    if(picked!= null){


      final bytes = await picked.readAsBytes();

      setState(() {

        _imageBytes = bytes;
      });

    }

  }

  // snackbar method start now
  MysnackBar(BuildContext context, message) {


    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message,style: TextStyle(color: text_color),)));


  }


}

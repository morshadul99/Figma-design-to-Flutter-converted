import 'package:day_15/pages/login_page.dart';
import 'package:day_15/pages/onboarding1.dart';
import 'package:day_15/pages/onboarding2.dart';
import 'package:day_15/pages/signup_page.dart';
import 'package:day_15/pages/splash_screen.dart';
import 'package:day_15/pages/stepper1.dart';
import 'package:day_15/pages/stepper2.dart';
import 'package:day_15/pages/stepper3.dart';
import 'package:day_15/pages/stepper4.dart';
import 'package:day_15/ui_helper/colors.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Figma to Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        scaffoldBackgroundColor: primary_color,

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const splash_screen(),
    );
  }
}


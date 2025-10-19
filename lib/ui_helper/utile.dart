import 'package:flutter/material.dart';

TextStyle custom_text({

  Color text_color = Colors.white,
  double text_size = 16,
  FontWeight text_weight = FontWeight.normal,

}){

  return TextStyle(

    color: text_color,
      fontSize: text_size,
      fontWeight: text_weight,
  );

}
import 'dart:ui';

import 'package:flutter/material.dart';

const KPrimarycolor = Color(0xff62FcD7);
const kBoxName='Box_Note';
 const List<Color> Kcolors = [
    Color(0xFF60AB9A),
    Color(0xFFDEDEE0),
    Color(0xFF0ACDFF),
    Color(0xFF3A3335),
    Color(0xFFD81E5B),
  ];
    void ShowSnackBar(BuildContext context,{required String userMessege}) {
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: Colors.black,
    
      content: Text(userMessege,style: TextStyle(color: KPrimarycolor,fontSize: 18),)));
  }

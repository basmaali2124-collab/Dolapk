import 'package:flutter/material.dart';

class ScreenDimensions {
  static late double screenWidth;
  static late double screenHeight;
  static void init(BuildContext context){
  screenHeight = MediaQuery.of(context).size.height;
  screenWidth = MediaQuery.of(context).size.width;
  }
}
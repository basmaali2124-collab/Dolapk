import 'package:flutter/material.dart';

ThemeData appTheme() {
  return ThemeData(
    
    scaffoldBackgroundColor: Color(0xFFFAF9F6),
    primaryColor: Color(0xFFB8860B),
    hintColor: Color(0xFF636363),
    focusColor: Color(0xFFBEBEBE),
    hoverColor:Colors.white, 

    iconTheme: IconThemeData(color: Color.fromRGBO(184, 134, 11, 1)),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
       fixedSize: Size(double.infinity, 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        backgroundColor: Color.fromRGBO(184, 134, 11, 1),
        foregroundColor: Colors.white,
        elevation: 0.0,
        shadowColor: Colors.transparent,
      ),
    ),

    textTheme: TextTheme(
      headlineMedium: TextStyle(
        color: Color.fromRGBO(184, 134, 11, 1),
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
       headlineSmall: TextStyle(
        color: Color.fromRGBO(184, 134, 11, 1),
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      titleLarge: TextStyle(
        color: Color(0xFF373737),
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ) ,
      titleMedium: TextStyle(
        color: Color(0xFF373737),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      titleSmall:  TextStyle(
        color: Color(0xFF636363),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      
      bodyMedium: TextStyle(
        color: Color(0xFF636363),
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
     
    ),
  );
}

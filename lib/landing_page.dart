import 'dart:async';

import 'package:dolapk/auth/auth_page.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  void initState() {
   
    Timer(Duration(milliseconds: 2000),(){NavigateTo(context, AuthPage());});
    super.initState();

    
  }
  @override
  Widget build(BuildContext context) {
     SystemChrome.setSystemUIOverlayStyle(
  SystemUiOverlayStyle(
    statusBarColor: Color((0xFFB8860B)),
    statusBarIconBrightness: Brightness.light,
  ),
);
    return Scaffold(
      body: 
      
      Stack(
  children: [
    Center(
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          return LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.transparent, // اليسار شفاف
              Colors.black,       // النص واضح
              Colors.transparent, // اليمين شفاف
            ],
            stops: [0.0, 0.2, 1.3],
          ).createShader(bounds);
        },
        blendMode: BlendMode.dstIn,
        child: Image.asset(
          'assets/1_landing.png',
          fit: BoxFit.cover,
        ),
      ),
    ),
    Container(
            height: ScreenDimensions.screenHeight,
            width: ScreenDimensions.screenWidth,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFFFD700).withValues(alpha: 0.5),
                  Color(0xFFB8860B),
                ],
              ),
            ),
          ), 
         Center(child: Image.asset('assets/logo.png',scale:ScreenDimensions.screenHeight*0.02,))
  ],
)
    );
  }
}

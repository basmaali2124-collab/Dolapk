
import 'package:dolapk/cart/cart_page.dart';
import 'package:dolapk/constants/app_theme.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/favourite/favourite_page.dart';
import 'package:dolapk/landing_page.dart';
import 'package:dolapk/main_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Color(0xFFFAF9F6), 
    statusBarIconBrightness: Brightness.light, 
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenDimensions.init(context);
   
    return MaterialApp(
      theme: appTheme(),
      debugShowCheckedModeBanner: false,
      home:CartPage(),
      //FavouritePage()
      //LandingPage(),
      //DetailsPage(),
      //
     // MainPage(),
      
    );
  }

}
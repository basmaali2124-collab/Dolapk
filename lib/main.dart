
import 'package:dolapk/auth/signUp/regester_success.dart';
import 'package:dolapk/constants/app_theme.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/empty.dart';
import 'package:dolapk/home/home_page.dart';
import 'package:dolapk/no_internet.dart';
import 'package:dolapk/profile/profile_page.dart';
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
      home:RegesterSuccess()
      //NoInternet()
      //Empty(),
      //ProfilePage(),
    // AuthPage(),
    );
  }

}
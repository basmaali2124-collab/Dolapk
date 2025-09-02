import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NoInternet extends StatelessWidget{
  const NoInternet({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: Column(
          
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/icons/no-wifi-svgrepo-com1.svg'),
           // Icon(Icons.wifi_off_rounded,size:ScreenDimensions.screenHeight * 0.5 ) ,
          
            Text("No internet connection",style:Theme.of(context).textTheme.headlineMedium ,)
          ],),
        ),
      ),
    );
  }
}
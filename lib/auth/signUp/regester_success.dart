import 'dart:async';

import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:dolapk/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RegesterSuccess extends StatefulWidget{
  const RegesterSuccess({super.key});

  @override
  State<RegesterSuccess> createState() => _RegesterSuccessState();


}

class _RegesterSuccessState extends State<RegesterSuccess> {

@override
  void initState(){
    super.initState();
    Timer(Duration(seconds: 2),(){NavigateTo(context, HomePage());} );
   

  }

@override
  Widget build(BuildContext context){
    return Scaffold(
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center,children: [
  SvgPicture.asset('assets/icons/task-complete-svgrepo-com1.svg'),
// Icon(Icons.assignment_turned_in_outlined,size:ScreenDimensions.screenHeight * 0.5),
        Text("Registration successfully",style:Theme.of(context).textTheme.headlineMedium ,textAlign: TextAlign.center,)
      ],),),
    );
  }
}
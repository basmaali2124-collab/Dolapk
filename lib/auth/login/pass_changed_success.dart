import 'dart:async';

import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:dolapk/home/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


class PassChangedSuccess extends StatefulWidget{
  const PassChangedSuccess({super.key});

  @override
  State<PassChangedSuccess> createState() => _PassChangedSuccessState();
}

class _PassChangedSuccessState extends State<PassChangedSuccess> {
@override
  void initState(){
    super.initState();
   Timer(Duration(seconds: 3),(){NavigateTo(context, HomePage());} );
   

  }
@override
  Widget build(BuildContext context){
    return Scaffold(
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center,children: [
       SvgPicture.asset('assets/icons/task-complete-svgrepo-com1.svg'),
        //Icon(Icons.assignment_turned_in_outlined,size:ScreenDimensions.screenHeight * 0.5),
        Text("password changed successfully",style:Theme.of(context).textTheme.headlineMedium ,textAlign: TextAlign.center,)
      ],),),
    );
  }
}
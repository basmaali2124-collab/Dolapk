import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Empty extends StatelessWidget{
  const Empty({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
          
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              SvgPicture.asset('assets/icons/empty.svg'),
              Padding(
                padding: const EdgeInsets.only(top: 30,bottom: 15),
                child: Text("Empty",style: Theme.of(context).textTheme.headlineMedium,),
              ),
            SizedBox(width: ScreenDimensions.screenWidth,child: ElevatedButton(onPressed: (){}, child: Text("Start Shopping")))
          ],),
        ),
      ),
    );
  }
}
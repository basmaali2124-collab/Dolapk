import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';

class MainCard extends StatefulWidget {
  const MainCard({
    super.key,
    required this.context,
    required this.isFavourite,
   
    required this.url
  });

  final BuildContext context;
  final String url;
 
  final bool isFavourite;

  @override
  State<MainCard> createState() => _MainCardState();
}

class _MainCardState extends State<MainCard> {
 late bool isFavourite;
 @override
  void initState() {
    super.initState();
    isFavourite = widget.isFavourite; 
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white,
         borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20)),
      ),
      height:ScreenDimensions.screenHeight*0.5 ,
      width: ScreenDimensions.screenWidth,
      child: Stack(
        children: [
          Positioned(
            left:10,
            top: 10,
            child: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back_rounded))),
        
          Positioned(
            right:10,
            top: 10,
            child:  IconButton(
                          onPressed: () {
            
                           setState(() {
                             isFavourite = !isFavourite;
                            });
                          },
                          icon: isFavourite
                              ? Icon(Icons.favorite)
                              : Icon(Icons.favorite_border),
                        ),),
        
         Positioned(
            right:50,
            top: 10,
            child: IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart_outlined))),
        
        Positioned(
            left:120,
            top: 50,
            child:Image.asset(widget.url,scale: 0.5,)),
        
        
        Positioned(
            right:20,
            top: 60,
             child:Container(
              width: 65,
              height:65 ,
              decoration: BoxDecoration(
               borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(8)),border:Border.all(color:  Theme.of(context).primaryColor)  ),
              
              child: Image.asset(widget.url,scale: 2,))),
        
        Positioned(
            right:20,
            top: 135,
             child:Container(
              width: 65,
              height:65 ,
              decoration: BoxDecoration(
               borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(8)),border:Border.all(color:  Theme.of(context).primaryColor)  ),
              
              child: Image.asset(widget.url,scale: 2,))),
        
         Positioned(
            right:20,
            top: 210,
             child:Container(
              width: 65,
              height:65 ,
              decoration: BoxDecoration(
               borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(8)),border:Border.all(color:  Theme.of(context).primaryColor)  ),
              
              child: Image.asset(widget.url,scale: 2,))),
        
        ],
      ),
    );
  }
}
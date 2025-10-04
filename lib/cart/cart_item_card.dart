import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ScreenDimensions.screenWidth,
      height: ScreenDimensions.screenHeight*0.2,
      decoration: BoxDecoration(
        
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(20),
        ),
        border: Border.all(color: Color(0xFFBEBEBE)),
        color: Colors.white,
      ),
      child: Stack(
        children: [
          Positioned(left: 0,bottom: 0,top: 0,
            child: Container(
              width:120 ,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                border: Border.all(color: Color(0xFFFAF9F6)),
                color: Color(0xFFFAF9F6),
              ),
              child: Image.asset('assets/skirt_2.png'),
            ),
          ),
         Positioned(top: 8,right: 8,
         child: Row(children: [IconButton(onPressed: (){}, icon:Icon(Icons.shopping_cart)),IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border_rounded))],)),
         Positioned(top: 40,left:140 ,
         child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text('Embroidered sleeve....',style: Theme.of(context).textTheme.titleMedium,),
         Text('Size M',style: Theme.of(context).textTheme.titleMedium,),
         Text('120\$',style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Theme.of(context).primaryColor),),
         ],)),

       Positioned(right: 8,bottom: 35,child: Container(width: 15,height:15  ,decoration: BoxDecoration(color: Colors.amber[100],borderRadius: BorderRadius.circular(60)),))
      // , Positioned(child: Row(children: [IconButton(onPressed: (){}, icon: Icon(Icons.minimize),),
         , Positioned(right: 8,bottom: 10,child: Text('- 1 +',style: Theme.of(context).textTheme.titleMedium,)),
      // IconButton(onPressed: (){}, icon: Icon(Icons.add),)],))
        ],
      ),
    );
  }
}

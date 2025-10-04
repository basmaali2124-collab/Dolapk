import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';

class FavouriteItem extends StatelessWidget {
  const FavouriteItem({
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
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                border: Border.all(color: Color(0xFFFAF9F6)),
                color: Color(0xFFFAF9F6),
              ),
              child: Image.asset('assets/Church_outfit_1.png'),
            ),
          ),
         Positioned(top: 8,right: 8,
         child: Row(children: [IconButton(onPressed: (){}, icon:Icon(Icons.shopping_cart_outlined)),IconButton(onPressed: (){}, icon: Icon(Icons.favorite))],)),
         Positioned(top: 40,left:140 ,
         child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text('Brown block heel salsa nhhk jhlol aa....',style: Theme.of(context).textTheme.titleMedium,),
         Text('Size 39',style: Theme.of(context).textTheme.titleMedium,),
         Text('90\$',style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Theme.of(context).primaryColor),),
         ],))
        ],
      ),
    );
  }
}

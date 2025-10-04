import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Color(0xFFBEBEBE)),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                SizedBox(width: 75,height: 75,child: ClipOval(child: Image.asset('assets/Mask_group.png',))),
                            
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hader',style: Theme.of(context).textTheme.titleMedium,),
                      SizedBox(height: 12,),
                      Text('22 January 2025',style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500),),]),
                ),
                   
              ],
            ),
          ),
           Padding(
             padding: const EdgeInsets.only(left: 95,bottom: 12),
             child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                  
              children: [
                    StarRating(
                      mainAxisAlignment: MainAxisAlignment.start,
                      rating: 5,
                      borderColor: Theme.of(context).primaryColor,
                            
                      color: Theme.of(context).primaryColor,
                    ),
                    SizedBox(height: 12,),
                    Text(
                      'The skirt is stylish, comfortable,\nand high-quality.\nPerfect for any occasion👗❤️',
                   style: Theme.of(context).textTheme.titleSmall ),
                  ],
                ),
           ),
        ],
      ),
    );
   
  }
}

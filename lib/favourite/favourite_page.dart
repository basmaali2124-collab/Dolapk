import 'package:dolapk/favourite/favourite_item_card.dart';
import 'package:flutter/material.dart';

class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
                children: [
                  Center(child: Text('Favurate Items',style: Theme.of(context).textTheme.titleLarge,)),
                  SizedBox(height: 15,),
                  FavouriteItem(),
                  SizedBox(height: 20,),
                  FavouriteItem(),
                  SizedBox(height: 20,),
                  FavouriteItem(),


                ],
              ),
      ),
          
        
      
    );
  }
}


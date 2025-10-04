/*import 'package:flutter/material.dart';

Container bottomNavBar(BuildContext context) {
  bool homePressed = true;
  bool favoritePressed = false;
  bool categoryPressed = false;
  bool profilePressed = false;
  return Container(
    height: 60,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(topRight: Radius.circular(8)),
      color: Theme.of(context).primaryColor,
    ),
    child: Row(
     // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10, top: 0),
          child: Container(
            decoration: BoxDecoration(
              color:homePressed? Theme.of(context).scaffoldBackgroundColor :Theme.of(context).primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: IconButton(
              onPressed: () {
                homePressed =true;
                favoritePressed=false;
                profilePressed=false;
                categoryPressed=false;
                
              },
              icon: Icon(Icons.home_filled),
              color:homePressed? Theme.of(context).primaryColor :Colors.white ,
              iconSize: 40,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10, top: 0),
          child: Container(
            decoration: BoxDecoration(
              color:categoryPressed? Theme.of(context).scaffoldBackgroundColor: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: IconButton(
              onPressed: () {
                homePressed =false;
                favoritePressed=false;
                profilePressed=false;
                categoryPressed=true;
              },
              icon: Icon(Icons.list),
              color:categoryPressed? Theme.of(context).primaryColor: Colors.white,
              iconSize: 40,
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 10, top: 0),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: IconButton(
              onPressed: () {
                homePressed =false;
                favoritePressed=true;
                profilePressed=false;
                categoryPressed=false;
              },
              icon: Icon(Icons.favorite_rounded),
              color: Theme.of(context).primaryColor,
              iconSize: 40,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10, top: 0),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
            child: IconButton(
              onPressed: () {
                homePressed =false;
                favoritePressed=false;
                profilePressed=true;
                categoryPressed=false;},
              icon: Icon(Icons.person),
              color: Theme.of(context).primaryColor,
              iconSize: 40,
            ),
          ),
        ),
      ],
    ),
  );
}
*/
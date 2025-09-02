import 'package:flutter/material.dart';

class CusomCtegoryView extends StatefulWidget {
  const CusomCtegoryView({super.key});

  @override
  State<CusomCtegoryView> createState() => _CusomCtegoryViewState();
}

class _CusomCtegoryViewState extends State<CusomCtegoryView> {
 bool  allPressed = true;
  bool dressPressed = false;
 bool   skirtPressed = false;
 bool   accesseroyPressed = false;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
       // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              backgroundColor: allPressed
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).scaffoldBackgroundColor,
              foregroundColor: allPressed
                  ? Theme.of(context).scaffoldBackgroundColor
                  : Theme.of(context).primaryColor,
              elevation: 0.0,
              shadowColor: Colors.transparent,
            ),
            onPressed: () {
              setState(() {
                 allPressed = true;
                 dressPressed = false;
                 skirtPressed = false;
                 accesseroyPressed = false;
              });
            },

            child: Text("All"),
          ),
          SizedBox(width: 20),
          ElevatedButton(  style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              backgroundColor: dressPressed
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).scaffoldBackgroundColor,
              foregroundColor: dressPressed
                  ? Theme.of(context).scaffoldBackgroundColor
                  : Theme.of(context).primaryColor,
              elevation: 0.0,
              shadowColor: Colors.transparent,
            ),
            onPressed: () {
              setState(() {
                 allPressed = false;
                 dressPressed = true;
                 skirtPressed = false;
                 accesseroyPressed = false;
              });
            }, child: Text("Dresses")),
          SizedBox(width: 20),
          ElevatedButton(  style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              backgroundColor: skirtPressed
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).scaffoldBackgroundColor,
              foregroundColor: skirtPressed
                  ? Theme.of(context).scaffoldBackgroundColor
                  : Theme.of(context).primaryColor,
              elevation: 0.0,
              shadowColor: Colors.transparent,
            ),
            onPressed: () {
              setState(() {
                 allPressed = false;
                 dressPressed = false;
                 skirtPressed = true;
                 accesseroyPressed = false;
              });
            }, child: Text("Skirts")),
          SizedBox(width: 20),
          ElevatedButton(  style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
              backgroundColor:  accesseroyPressed
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).scaffoldBackgroundColor,
              foregroundColor: accesseroyPressed
                  ? Theme.of(context).scaffoldBackgroundColor
                  : Theme.of(context).primaryColor,
              elevation: 0.0,
              shadowColor: Colors.transparent,
            ),
            onPressed: () {
              setState(() {
                 allPressed = false;
                 dressPressed = false;
                 skirtPressed = false;
                 accesseroyPressed = true;
              });
            }, child: Text("Accessories")),
        ],
      ),
    );
  }
}

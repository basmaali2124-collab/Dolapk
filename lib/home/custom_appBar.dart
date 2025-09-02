import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:shared_preferences/shared_preferences.dart';
class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({
    
    super.key,
  });
 Future getUserName()async{
 SharedPreferences preferences = await SharedPreferences.getInstance();
 String userName=  preferences.getString('user_name')?? "User";
 return userName;
 }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(18)),
      ),
    
      child: Column(
        children: [
          ListTile(
            title: Text(
              "Good morning!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xFFFAF9F6),
              ),
            ),
            subtitle:FutureBuilder(future: getUserName(), builder:(context, snapshot) {
             if (snapshot.hasData) {
               return Text(snapshot.data!,style: TextStyle( fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFFFAF9F6),),);
             } else {
               return Text("");
             }
              
            },),
            
      
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.shopping_cart, color: Color(0xFFFAF9F6)),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.settings, color: Color(0xFFFAF9F6)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 15,
              right: 23,
              top: 10,
              bottom: 15
            ),
            child: Row(
              children: [
                SizedBox(width: ScreenDimensions.screenWidth*0.6,
                  child: TextField(
                  
                    decoration: InputDecoration(
                      focusColor: Color(0xFFFAF9F6),
                      
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                        borderSide: BorderSide(
                          color: Colors.white
                        ),),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                        borderSide: BorderSide(
                          color: Colors.white
                        ),),
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.search,color: Color(0xFFBEBEBE),),
                       hint: Text("Search",style: TextStyle(color:  Color(0xFFBEBEBE)),),
                    
                     
                    ),
                  ),
                ),
                Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset('assets/icons/filter-svgrepo-com1.svg')
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

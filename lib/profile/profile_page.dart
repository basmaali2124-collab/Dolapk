import 'package:dolapk/profile/profile_row.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProflePageState();
}

class _ProflePageState extends State<ProfilePage> {
  bool isOn=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
           Text("Profile", style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 15,),
            
            Row(children: [
               SizedBox(width: 89,height: 89,child: ClipOval(child: Image.asset('assets/image3.png',))),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment:CrossAxisAlignment.start,children:[ Text('Farida Mohamed',style: Theme.of(context).textTheme.titleMedium),
                 SizedBox(height: 5,),
                 Text('Personal',style: Theme.of(context).textTheme.titleSmall) ,
                 Text('farida123@gmail.com',style: Theme.of(context).textTheme.titleSmall) ,
                       
                       
                       ],),
              ),],),
              SizedBox(height: 15,),
              Text("My Account", style: Theme.of(context).textTheme.titleLarge),
              
              Card(elevation: 0.0,
                shape:OutlineInputBorder(borderSide: BorderSide(color: Colors.white),borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),topRight: Radius.circular(20))),
                color: Colors.white,
               child: Padding(
                 padding: const EdgeInsets.all(10.0),
                 child: Column(children: [
                  ProfileRow(leadIcon: Icons.person_2,title: "Edit Profile",),
                   ProfileRow(leadIcon: Icons.location_on,title: "My Address",),
                    ProfileRow(leadIcon: Icons.shopping_cart,title: "My Orders",),
                     ProfileRow(leadIcon: Icons.groups_2_rounded,title: "Sellers",),
                      ProfileRow(leadIcon: Icons.favorite,title: "My Wishlist",),
                 
                 
                 
                 ],),
               ),
              ),

               SizedBox(height: 15,),
              Text("Settings", style: Theme.of(context).textTheme.titleLarge),
              
              Card(elevation: 0.0,
                shape:OutlineInputBorder(borderSide: BorderSide(color: Colors.white),borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),topRight: Radius.circular(20))),
                color: Colors.white,
               child: Padding(
                 padding: const EdgeInsets.all(10.0),
                 child: Column(children: [
                  ProfileRow(leadIcon: Icons.language,title: "Language",),
                  Row(children: [
       Icon(FontAwesomeIcons.moon,color: Color(0xFF636363),),
       Padding(
         padding: const EdgeInsets.only(left: 8),
         child: Text("Dark Mode",style: Theme.of(context).textTheme.titleSmall,),
       ),
       Spacer(),
      SwitchTheme(
  data: SwitchThemeData(
    thumbColor: WidgetStateProperty.all(Colors.white),
    trackColor: WidgetStateProperty.all(Color(0xFF636363)),
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // يقلل المساحة
    splashRadius: 10,
  ),
  child: Switch(
    value: isOn,
    onChanged: (value){setState(() {
      isOn=!isOn;
    });},
  ),
)

       ])
                 
                 ],),
               ),
              ),

              SizedBox(height: 15,),
              Text("Support", style: Theme.of(context).textTheme.titleLarge),
              
              Card(elevation: 0.0,
                shape:OutlineInputBorder(borderSide: BorderSide(color: Colors.white),borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),topRight: Radius.circular(20))),
                color: Colors.white,
               child: Padding(
                 padding: const EdgeInsets.all(10.0),
                 child: Column(children: [
                  ProfileRow(leadIcon: Icons.live_help_rounded,title: "FAQ",),
                   ProfileRow(leadIcon: Icons.help,title: "Help Center",),
  
                 
                 
                 
                 ],),
               ),
              ),
          
          ],
        ),
      ),
    );
  }
}


import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/shipping_address/custom_address_appBar.dart';
import 'package:dolapk/shipping_address/custom_address_info.dart';
import 'package:dolapk/shipping_address/custom_select_address.dart';
import 'package:dolapk/shipping_address/custom_user_info.dart';
import 'package:dolapk/shipping_address/location_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ShippingAddress extends StatefulWidget {
  const ShippingAddress({super.key});

  @override
  State<ShippingAddress> createState() => _ShippingAddressState();
}

class _ShippingAddressState extends State<ShippingAddress> {
  TextEditingController locationController = TextEditingController(
    text: 'Cairo',
  );
bool isOn=false;
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Color((0xFFB8860B)),
        statusBarIconBrightness: Brightness.light,
      ),
    );
    return Scaffold(
      body: ListView(
        children: [
          AddressAppBar(),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 15,
                  bottom: 8,
                ),

                child: SelectAddress(
                  addressController: locationController,
                  labelText: 'Location*',
                  addressList: locationList,
                ),
              ),

              SizedBox(height: 10, child: Container(color: Color(0xFFFAF9F6))),

              UserInfo(),
              SizedBox(height: 10, child: Container(color: Color(0xFFFAF9F6))),

              AddressInfo(),
              SizedBox(height: 10, child: Container(color: Color(0xFFFAF9F6))),
            
            Padding(
              padding:  const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 8,
                  bottom: 8,
                ), child: Row(children: [
                Text('Make Default',style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w500),),
                Spacer(),
                 SwitchTheme(
                data: SwitchThemeData(
                  thumbColor: WidgetStateProperty.all(Colors.white),
                  trackColor: WidgetStateProperty.all(Color(0xFF636363)),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, 
                
                  splashRadius: 10,
                ),
                child: Switch(
                  value: isOn,
                  onChanged: (value){setState(() {
                    isOn=!isOn;
                  });},
                ),
              )
              ]),
            ),
                          SizedBox(height: 10, child: Container(color: Color(0xFFFAF9F6))),
          Padding(padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 8,
                  bottom: 8,
                ),
                child: Column(crossAxisAlignment:CrossAxisAlignment.start,
                  children: [Row(
                    children: [
                      
                      Icon(Icons.lock,color: Color(0xFF81C784),),
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text('Security & Privacy',style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Color(0xFF81C784))),
                      )
                    
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text('We maintain industry-standard physical, technical\nand administrative measures to safeguard your\npersonal information.',style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Color(0xFFBEBEBE))),
                  )
                  ],
                ),),
                 SizedBox( child: Container(color: Color(0xFFFAF9F6),child:Padding(
               padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 8,
                  bottom: 8,
                ),
               child: Column(
                 children: [
                   SizedBox(height: 46,width: ScreenDimensions.screenWidth,child: ElevatedButton(onPressed: (){}, child: Text('Checkout',style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Color(0xFFFAF9F6))),)),
                   Padding(
                     padding: const EdgeInsets.only(top: 10,bottom: 50),
                     child: Text('Privacy & Cookie Policy',style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Color(0xFFBEBEBE))),
                   )
                 ],
               ),
             ) ,)),
             
            ],
          ),
        ],
      ),
      backgroundColor: Colors.white,
    );
  }
}

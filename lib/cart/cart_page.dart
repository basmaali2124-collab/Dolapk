import 'package:dolapk/cart/cart_item_card.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Text('Cart', style: Theme.of(context).textTheme.titleLarge),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              height: ScreenDimensions.screenHeight * 0.5,
              child: ListView(
                children: [
                  SizedBox(height: 15),
                  CartItem(),
                  SizedBox(height: 20),
                  CartItem(),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Container(
            width: ScreenDimensions.screenWidth,
            height: 10,
            color: Theme.of(context).scaffoldBackgroundColor,
          ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal:  12,vertical: 8),
          child: Column(children: [  Row(
              children: [
                SizedBox(width:ScreenDimensions.screenWidth*0.7 ,
                  child: CustomTextFormField(
                    labelText: 'Enter coupon code',
                    validator: (value) {},
                  ),
                ),Spacer(),
               ElevatedButton(onPressed: () {}, child: Text('Apply')),
              ],
            ),
            SizedBox(height: 8,),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
                border: Border.all(color: Color(0xFFBEBEBE)),
              ),
              child: Stack(
                children:[ ListTile(
                leading: SvgPicture.asset('assets/icons/coupon-svgrepo-com2.svg'),
                title: Text('Coupons & Bank Offers',style: Theme.of(context).textTheme.titleMedium,),
                subtitle: Text('1 Coupons',style: Theme.of(context).textTheme.titleSmall!.copyWith(fontSize: 16),),
                trailing: Icon(Icons.arrow_forward_ios),
                ),
                Positioned(top: 2,bottom: 2,right: 45,child:SvgPicture.asset(
 
  'assets/icons/coupon-svgrepo-com1.svg',), )
                ]
              ),
               
            ),],),
        ),
        Container(
            width: ScreenDimensions.screenWidth,
            height: 10,
            color: Theme.of(context).scaffoldBackgroundColor,
          ),
        ],
      ),

      backgroundColor: Colors.white,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton(onPressed: () {}, child: Text('Checkout')),
      ),
    );
  }
}

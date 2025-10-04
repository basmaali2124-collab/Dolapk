import 'package:dolapk/home/category.dart';
import 'package:dolapk/home/custom_appBar.dart';
import 'package:dolapk/home/custom_offer_card.dart';
import 'package:dolapk/widgets/product_card.dart';
import 'package:dolapk/home/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class HomePage extends StatefulWidget {
const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {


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
          CustomHomeAppBar(),
          CustomOfferCard(),
          Category(),
          GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
             // childAspectRatio: 0.7,
            ),
            itemCount: 5,
            itemBuilder: (context, i) {
              final product = ProductList[i];
              return ProductCard(
                isNew: product.isNew ?? false,
                url: product.url,
                title: product.title,
                supTitle: product.supTitle,
                price: product.price,
              );
            },
          ),
        ],
      ),
    );
  }
}


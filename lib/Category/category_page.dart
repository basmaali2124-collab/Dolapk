import 'package:dolapk/Category/custom_category_appbar.dart';
import 'package:dolapk/widgets/product_card.dart';
import 'package:dolapk/home/product_model.dart';
import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget{
  const CategoryPage({super.key});
  @override
  Widget build(BuildContext context){
    return Scaffold(

      body: ListView(
        children: [
          CustomCategoryAppBar(),

           GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemCount: ProductList.length,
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
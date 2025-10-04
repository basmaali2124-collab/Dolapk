
import 'package:dolapk/details/main_card.dart';
import 'package:dolapk/details/outfit_info.dart';
import 'package:dolapk/details/review_card.dart';
import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key,required this.isFavourite,required this.url,required this.title,required this.supTitle,required this.price});
  @override
  State<DetailsPage> createState() => _DetailsPageState();
  final String url;
  final String title;
  final String? supTitle;
  final String? price;
  final bool isFavourite;
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          MainCard(url: widget.url,isFavourite:widget.isFavourite ,context: context),
          Padding(padding: EdgeInsets.all(12), child: OutfitInfo(url: widget.url,price: widget.price,title: widget.title,supTitle: widget.supTitle,)),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Review", style: Theme.of(context).textTheme.titleLarge),
                Text(
                  "Client’s Reviews",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
     SizedBox(height: 20,),
                ReviewCard(),
                 SizedBox(height: 15,),
                ReviewCard(),
                 SizedBox(height: 15,),
                ReviewCard(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(onPressed: () {}, child: Text('Add to Cart')),
        ),
      ),
    );
  }
}


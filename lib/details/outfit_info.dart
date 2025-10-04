import 'package:dolapk/details/outfit_color.dart';
import 'package:dolapk/details/size_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';

class OutfitInfo extends StatefulWidget {
  const OutfitInfo({super.key,
   required this.price,
    required this.supTitle,
    required this.title,
    required this.url,
  });

  @override
  State<OutfitInfo> createState() => _OutfitInfoState();
 final String title;
 final String url;
  final String? supTitle;
  final String? price;
}

class _OutfitInfoState extends State<OutfitInfo> {
  double rating = 3;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Spacer(),
            StarRating(
              rating: rating,
              borderColor: Theme.of(context).primaryColor,

              color: Theme.of(context).primaryColor,
              allowHalfRating: false,
              onRatingChanged: (rating) => setState(() => this.rating = rating),
            ),
          ],
        ),
        SizedBox(height: 8),
        Text("${widget.price}\$", style: Theme.of(context).textTheme.headlineSmall),
        SizedBox(height: 8),
        Row(
          children: [
            OutfitColor(url: widget.url,fitColor: Colors.transparent),
            SizedBox(width: 4),
            OutfitColor(url: widget.url,fitColor: Colors.red.withAlpha(80)),
            SizedBox(width: 4),
            OutfitColor(url: widget.url,fitColor: Colors.amber.withAlpha(50)),

            Spacer(),

            CustomSizeView(),
          ],
        ),
        SizedBox(height: 18),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Fashion Store",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  "Official Store",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Theme.of(context).primaryColor,
                  ),
                ),
              ],
            ),

            Spacer(),
            SizedBox(
              width: 150,
              child: ElevatedButton(onPressed: () {}, child: Text('Follow')),
            ),
          ],
        ),
        SizedBox(height: 20),
        Text("Description", style: Theme.of(context).textTheme.titleLarge),
        Text(
         widget.supTitle!,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

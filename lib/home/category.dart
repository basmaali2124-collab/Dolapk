import 'package:dolapk/widgets/custom_category_view.dart';
import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  const Category({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Category",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Spacer(),
              Text(
                "View all",
                style: TextStyle(
                  color: Color(0xFF636363),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
         CustomCategoryView(pressedColor: Theme.of(context).primaryColor,unPressedColor: Theme.of(context).scaffoldBackgroundColor,),
          SizedBox(height: 12),
          Row(
            children: [
              Text(
                "Recommended for you",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Spacer(),
              Text(
                "View all",
                style: TextStyle(
                  color: Color(0xFF636363),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

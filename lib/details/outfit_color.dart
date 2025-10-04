import 'package:flutter/material.dart';

class OutfitColor extends StatelessWidget {
  const OutfitColor({
    super.key,
    required this.fitColor,
    required this.url
  });
final Color fitColor;
final String url;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(10),
        bottomLeft: Radius.circular(10),
      ),
      child: Image.asset(
       url,
        width: 35,
        height: 35,
        fit: BoxFit.cover,
        color: fitColor,
        colorBlendMode: BlendMode.srcATop, 
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomCategoryView extends StatefulWidget {
  const CustomCategoryView({
    super.key,
    required this.pressedColor,
    required this.unPressedColor,
  });

  final Color pressedColor;
  final Color unPressedColor;

  @override
  State<CustomCategoryView> createState() => _CustomCategoryViewState();
}

class _CustomCategoryViewState extends State<CustomCategoryView> {
  String selected = 'All'; // بدل 4 bools

  Widget _buildCategoryButton(String label) {
    final bool isPressed = selected == label;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
          side: BorderSide(), // هيتم تلوينه تحت
        ).copyWith(
          side: BorderSide(
            color: isPressed ? widget.unPressedColor : widget.pressedColor,
          ),
        ),
        backgroundColor:
            isPressed ? widget.pressedColor : widget.unPressedColor,
        foregroundColor:
            isPressed ? widget.unPressedColor : widget.pressedColor,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      onPressed: () {
        setState(() => selected = label);
      },
      child: Text(label),
    );
  }
 @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildCategoryButton('All'),
          const SizedBox(width: 20),
          _buildCategoryButton('Dresses'),
          const SizedBox(width: 20),
          _buildCategoryButton('Skirts'),
          const SizedBox(width: 20),
          _buildCategoryButton('Accessories'),
        ],
      ),
    );
  }
}

 
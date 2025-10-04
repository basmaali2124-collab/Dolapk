import 'package:flutter/material.dart';

class CustomSizeView extends StatefulWidget {
  const CustomSizeView({
    super.key,
    
  });

 

  @override
  State<CustomSizeView> createState() => _CustomSizeViewState();
}

class _CustomSizeViewState extends State<CustomSizeView> {
  String selected = 'S'; // بدل 4 bools

Widget _buildCategoryButton(String label) {
  final bool isPressed = selected == label;

  return SizedBox(width: 32,height: 32,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        alignment: Alignment.center,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ).copyWith(
          side: BorderSide(
            color: isPressed
                ? Theme.of(context).primaryColor        // لما يبقى متعلم
                :Colors.white         // لما يكون مش متعلم
          ),
        ),
        backgroundColor:
            Colors.white,
        foregroundColor:
            isPressed ?Theme.of(context).primaryColor  :Color(0xFF373737) ,
        textStyle: Theme.of(context).textTheme.headlineSmall!
            .copyWith(fontWeight: FontWeight.w600),
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      onPressed: () {
        setState(() => selected = label);
      },
      child: Text(label),
    ),
  );
}

@override
Widget build(BuildContext context) {
  return  Row(
      children: [
        _buildCategoryButton('S'),
        const SizedBox(width: 10),
        _buildCategoryButton('M'),
        const SizedBox(width:  10),
        _buildCategoryButton('L'),
        const SizedBox(width: 10),
        _buildCategoryButton('XL'),
      ],
    
  );
}
 }

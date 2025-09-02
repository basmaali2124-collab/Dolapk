import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
   CustomTextFormField({
    super.key,
    this.isSecure,
    required this.labelText,
    required this.controller,
    required this.validator,
  });
  bool? isSecure;
  final String labelText;
  final TextEditingController controller;
  final FormFieldValidator validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isSecure??false,
      decoration: InputDecoration(
        isDense: true,
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFBEBEBE)),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFBEBEBE)),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
        label: Text(labelText, style: TextStyle(color: Color(0xFFBEBEBE))),
      ),
    
      controller: controller,
      validator: validator,
    );
  }
}

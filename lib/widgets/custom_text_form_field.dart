import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
   CustomTextFormField({
    super.key,
    this.isSecure,
    this.controller,
    this.hintText,
    this.helperText,
    this.prefixText,
    required this.labelText,
    required this.validator,
    
  });
  bool? isSecure;

  TextEditingController? controller;
  String? prefixText;
  String? hintText;
  String? helperText;
  final String labelText;
  final FormFieldValidator validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isSecure??false,
      decoration: InputDecoration(
       enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFBEBEBE)),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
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
        prefix:prefixText!=null?Text(prefixText!, style: TextStyle(color: Color(0xFFBEBEBE))) : null,
        label: Text(labelText, style: TextStyle(color: Color(0xFFBEBEBE))),
        hint: Text(hintText??"", style: TextStyle(color: Color(0xFFBEBEBE))),
        helper:helperText != null 
    ? Text(helperText!, style: TextStyle(color: Color(0xFFBEBEBE))) 
    : null, ),
      
      controller: controller,
      validator: validator,
    );
  }
}

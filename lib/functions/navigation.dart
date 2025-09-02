
import 'package:flutter/material.dart';

void NavigateTo(BuildContext context, Widget screen){
    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>screen));
}
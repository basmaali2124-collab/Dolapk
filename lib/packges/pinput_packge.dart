import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class VerificationPackge extends StatelessWidget {
  const VerificationPackge({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Pinput(
      validator: (value) {
        if ( value ==null || value.isEmpty || int.tryParse(value) == null) {
          return "confirmation faild";
        }
          
          return null;
      },
      defaultPinTheme: PinTheme(
        height: 56,
        width: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
          border: Border.all(color: Theme.of(context).hintColor),
        ),
      ),
    );
  }
}

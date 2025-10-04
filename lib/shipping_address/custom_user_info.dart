import 'package:dolapk/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class UserInfo extends StatelessWidget {
  const UserInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 8,
        ),
        child: Column(
          children: [
            CustomTextFormField(
              labelText: 'First Name*',
              helperText:
                  'Please provide your real name for customs clearance.',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "fill the field";
                }
                return null;
              },
            ),
            SizedBox(height: 8),
    
            CustomTextFormField(
              labelText: 'Last Name*',
              helperText:
                  'Please provide your real name for customs clearance.',
    
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "fill the field";
                }
                return null;
              },
            ),
            SizedBox(height: 8),
    
            CustomTextFormField(
              labelText: 'Phone Number*',
              helperText:
                  'Please provide your real name for customs clearance.',
              prefixText: 'EG +20 | ',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "fill the field";
                }
                if (value.length < 10) {
                  return "enter valid number";
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}

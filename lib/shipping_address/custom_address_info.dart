import 'package:dolapk/shipping_address/city_model.dart';
import 'package:dolapk/shipping_address/custom_select_address.dart';
import 'package:dolapk/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class AddressInfo extends StatelessWidget {
  const AddressInfo({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController cityController = TextEditingController(text: 'El Zeitoun');

    return Container(
      color: Colors.white,

      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 8, bottom: 8),
        child: Column(
          children: [
            SelectAddress(
              addressController: cityController,
              labelText: 'City*',
              addressList: cityList,
            ),
            SizedBox(height: 10),

            CustomTextFormField(
              labelText: 'Post/Zip Code*',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "fill the field";
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            CustomTextFormField(
              labelText: 'Address Line 1*',
              hintText: 'Street, Address, House No., Company Name, C/O',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "fill the field";
                }
                return null;
              },
            ),
            SizedBox(height: 10),
            CustomTextFormField(
              labelText: 'Address Line 2',
                 validator: (value) {
                if (value == null || value.isEmpty) {
                  return "fill the field";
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

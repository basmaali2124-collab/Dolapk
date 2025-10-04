import 'package:dolapk/packges/dropdown_packgee.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';

class SelectAddress extends StatefulWidget {
  const SelectAddress({
    super.key,
    required this.addressController,
    required this.labelText,
    required this.addressList,
  });

  final TextEditingController addressController;
  final String labelText;
  final List<SelectedListItem<String>> addressList;

  @override
  State<SelectAddress> createState() => _SelectAddressState();
}

class _SelectAddressState extends State<SelectAddress> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()  {
        dropDownLocation(widget.addressController, widget.addressList,() => setState(() {}))
            .showModal(context);
      
      },
     
      child: InputDecorator(
        decoration: InputDecoration(
          border: OutlineInputBorder(
      borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(8)),
            borderSide: const BorderSide(color: Color(0xFFBEBEBE)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(8)),
            borderSide: const BorderSide(color: Color(0xFFBEBEBE)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius:  BorderRadius.only(topRight: Radius.circular(8),bottomLeft: Radius.circular(8)),
            borderSide: const BorderSide(color: Color(0xFFBEBEBE)),
          ),
          contentPadding: const EdgeInsets.all(12),
          suffixIcon: const Icon(
            Icons.keyboard_arrow_down_outlined,
            size: 28,
            color: Color(0xFFBEBEBE),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
         // mainAxisSize: MainAxisSize.min,
          children: [
           
            Text(
              widget.labelText,
              style: const TextStyle(
                color: Color(0xFFBEBEBE),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),

            Text(
             widget.addressController.text,
              style: TextStyle(
                color
                    : Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

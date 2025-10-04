import 'package:drop_down_list/drop_down_list.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';

DropDownState<String> dropDownLocation(
  TextEditingController myController,
  List<SelectedListItem<String>> myList,
   VoidCallback onChanged,
) {
  return DropDownState<String>(
    dropDown: DropDown<String>(
      
      searchWidget: TextFormField(
      
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          label:Text('Search',style: TextStyle(color: Color(0xFFBEBEBE))),
         prefixIcon: Icon(Icons.search,color: Color(0xFFBEBEBE)),
         suffixIcon:  Icon(Icons.close,color: Color(0xFFBEBEBE)),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
        ),
      ),
     initialChildSize: 0.9,
     dropDownBackgroundColor:Color(0xFFFAF9F6),
      listViewSeparatorWidget: SizedBox(height: 5,),
      listTileColor: Colors.white,
     
      data: myList,
      onSelected: (selectedItems) {
        List<String> list = [];
        for (var item in selectedItems) {
          list.add(item.data);
        }
        myController.text = list[0];
         onChanged(); 
      },
    ),
  );
}


import 'package:dolapk/widgets/custom_category_view.dart';
import 'package:flutter/material.dart';

class CustomCategoryAppBar extends StatelessWidget {
  const CustomCategoryAppBar({
    
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(18)),
      ),
    
      child: Column(
        children: [
          
          Padding(
            padding: const EdgeInsets.only(
              left: 15,
              right: 15,
              top: 10,
              bottom: 15
            ),
            child:  TextField(
                  
                    decoration: InputDecoration(
                      focusColor: Color(0xFFFAF9F6),
                      
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                        borderSide: BorderSide(
                          color: Colors.white
                        ),),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                        borderSide: BorderSide(
                          color: Colors.white
                        ),),
                      filled: true,
                      fillColor: Colors.white,
                      prefixIcon: Icon(Icons.search,color: Color(0xFFBEBEBE),),
                       hint: Text("Search",style: TextStyle(color:  Color(0xFFBEBEBE)),),
                    
                     
                    ),
                  ),

               
                ),
               
              CustomCategoryView(unPressedColor: Theme.of(context).primaryColor,pressedColor: Theme.of(context).scaffoldBackgroundColor,),
                            
               
               SizedBox(height: 15,)
        
        ],
      ),
    );
  }
}

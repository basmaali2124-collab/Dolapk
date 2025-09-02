import 'package:flutter/material.dart';

class CustomOfferCard extends StatelessWidget {
  const CustomOfferCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      child: Card(
        color: Colors.white,
        elevation: 0.0,
        shape: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 35,
                    vertical: 8,
                  ),
                    child: Text(
                      "Special Offers",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                
                 SizedBox(height: 20),
    
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 20,
                      left:  20,
                     
                    ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [ Text(
                    "Winter Collection",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium
                  ),
                   SizedBox(height: 8,),
                   Text(
                     "Discount 50% for \nthe first transaction",
                  
                     style: TextStyle(
                       fontSize: 12,
                       fontWeight: FontWeight.w500,
                       color: Color(0xFF636363),
                     ),
                   ),
     SizedBox(height: 15,),
     ElevatedButton(
      style:ElevatedButton.styleFrom(fixedSize: Size(140, 32)),
      onPressed: (){}, child: Padding(
       padding: const EdgeInsets.symmetric(horizontal: 15.0),
       child: Text("Buy now",style: TextStyle(
                       fontSize: 16,
                       fontWeight: FontWeight.w600,
                       color: Colors.white,
                     ),),
     ))
    
                  ],),
                )
              ],
            ),
    
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(
                right: 45,
                top: 10,
                bottom: 5,
              ),
              child: Image.asset('assets/out_fit_1.png'),
            ),
          ],
        ),
      ),
    );
  }
}

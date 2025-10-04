import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/details/deatails_page.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatefulWidget {
   const ProductCard({
    super.key,
    this.isNew = false,
   
    required this.url,
    required this.title,
     this.supTitle,
     this.price,
     
  });
  @override
  State<ProductCard> createState() => ProductCardState();
  final String url;
  final String title;
  final String? supTitle;
  final String? price;
  final bool isNew;

}

class ProductCardState extends State<ProductCard> {
  bool isFavourite = false;



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 13, right: 12, top: 5),
      child: InkWell(
        onTap: () {
           Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailsPage(
          url: widget.url,
          title:widget.title ,
          supTitle:widget.supTitle ,
         price:widget.price ,
         isFavourite: isFavourite,
        ),
      ),
    );
         // NavigateTo(context,DetailsPage());
        },
        focusColor: Theme.of(context).scaffoldBackgroundColor,
        hoverColor: Theme.of(context).scaffoldBackgroundColor,
        highlightColor:Theme.of(context).scaffoldBackgroundColor,
        child: Card(
          color: Colors.white,
          shape: OutlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).focusColor),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: ScreenDimensions.screenWidth * 0.43,
                  height: ScreenDimensions.screenHeight * 0.17,
                  decoration: BoxDecoration(color: Color(0xFFFAF9F6)),
                  child: Stack(
                    children: [
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset(widget.url),
                        ),
                      ),
            
                      Positioned(
                        top: 8,
                        right: 8,
                        child: IconButton(
                          onPressed: () {
            
                           setState(() {
                              isFavourite = !isFavourite;
                            });
                          },
                          icon: isFavourite
                              ? Icon(Icons.favorite)
                              : Icon(Icons.favorite_border),
                        ),
                      ),
                      if (widget.isNew)
                        Positioned(
                          left: 0.0,
                          top: 0.0,
                          child: Container(
                            height: 24,
                            width: 52,
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor,
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(8),
                              ),
                            ),
                            child: Text(
                              "New",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFFFAF9F6)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            
                  Padding(
                  padding: const EdgeInsets.only(top: 8,bottom: 8,left: 10,right: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF373737),
                        ),
                      ),
                    
                      Text(
                        widget.supTitle!,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF636363),
                        ),
                      ),
                      
                      Text(
                        ("${widget.price!} \$"),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF373737),
                        ),
                      ),
                  
                      Row(
                        children: [
                          Container(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  height: 12,
                                  width: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF636363),
                                  ),
                                ),
                                Container(
                                  height: 12,
                                  width: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFFB8860B),
                                  ),
                                ),
                                Container(
                                  height: 12,
                                  width: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFFE23434),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.shopping_cart_outlined),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

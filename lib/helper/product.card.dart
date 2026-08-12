import 'package:flutter/material.dart';
import 'package:helloflutter/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel productModel;
  final void Function()? onPressed;

  const ProductCard({
    super.key,
    required this.productModel,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Container(
        width: 180,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black12),
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.black12,
          //     blurRadius: 10,
          //     spreadRadius: 2,
          //     offset: Offset(0, 4),
          //   ),
          // ],
        ),
        padding: const EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Center(
                child: Image.asset(
                  productModel.image,
                  // 'assets/images/1.jpg',
                  width: 100,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              productModel.name,
              // 'Asus ROG',
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              productModel.description,
              // 'Rp. 1.000.000',
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
            ),
            SizedBox(height: 8),

            // button and price text
            Row(
              //make space between button and price
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  '\$' + productModel.price.toString(),
                  // '\$4.99',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                // Padding(
                // padding: const EdgeInsets.only(left: 50),
                // child:
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.add, color: Colors.white),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

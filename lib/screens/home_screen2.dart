import 'package:flutter/material.dart';
import 'package:helloflutter/helper/product.card.dart';
import 'package:helloflutter/models/product_model.dart';

class HomeScreen2 extends StatefulWidget {
  const HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreen2State();
}

class _HomeScreen2State extends State<HomeScreen2> {

  // list products 
  List<ProductModel> products = [
    ProductModel(
      id: 1,
      name: "Asus ROG",
      description: "Asus ROG is very good",
      price: 100,
      image: "assets/images/1.jpg",
    ),
    ProductModel(
      id: 2,
      name: "Asus G12",
      description: "Asus ROG is very good",
      price: 120,
      image: "assets/images/1.jpg",
    ),
  ];
  // end list products
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),
      body: Padding(
        padding: EdgeInsets.only(top: 20, left: 20, right: 20),
        // one column of product
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // one row of product
            Row(
              //spacing between each column
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: products
                  .map((pro) => Expanded(child: ProductCard(productModel: pro)))
                  .toList(),
              // children: [
              //   // one column of product in row
              //   Expanded(child: ProductCard()),
              //   // SizedBox(width: 10),
              //   // two column of product in row
              //   Expanded(child: ProductCard()),
              // ],
            ),
          ],
        ),
      ),
    );
  }
}

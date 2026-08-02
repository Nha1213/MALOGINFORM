import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:helloflutter/helper/product.card.dart';
import 'package:helloflutter/models/product_model.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen> {
  // list products
  List<ProductModel> products = [
    ProductModel(
      id: 1,
      name: "Asus ROG",
      description: "Asus ROG is very good",
      price: 3.99,
      image: "assets/images/1.jpg",
    ),
    ProductModel(
      id: 2,
      name: "Asus G12",
      description: "Asus ROG is very good",
      price: 4.99,
      image: "assets/images/1.jpg",
    ),
    ProductModel(
      id: 1,
      name: "Asus ROG",
      description: "Asus ROG is very good",
      price: 4.99,
      image: "assets/images/1.jpg",
    ),
    ProductModel(
      id: 2,
      name: "Asus G12",
      description: "Asus ROG is very good",
      price: 2.99,
      image: "assets/images/1.jpg",
    ),
  ];

  List<String> imagesSlider = ["assets/images/1.jpg", "assets/images/1.jpg"];

  bool isLarge = false;
  // end list products
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.amber),
      body: ListView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(10),
        children: [

          SizedBox(
            height:100,
          ),
          Center(
            child: AnimatedContainer(
              width: isLarge ? 200 : 100,
              height: isLarge ? 200 : 100,
              duration: Duration(milliseconds: 500),
              curve: Curves.linear,
              color: Colors.amber,
            )
          ),

          ElevatedButton(
            onPressed: () {
              setState(() {
                isLarge = !isLarge;
              });
            },
            child: Text("Click To Resize"),
          ),

          CupertinoSearchTextField(
            padding: EdgeInsets.all(16),
            // backgroundColor: Colors.white,
            style: TextStyle(
              fontFamily: "Poppins",
              fontWeight: FontWeight.bold,
            ),
            placeholder: "Search",
            prefixIcon: Icon(CupertinoIcons.search),
          ),

          SizedBox(
            height: 20,
          ),

          CarouselSlider(
            items: imagesSlider
                .map(
                  (slider) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 400,
                        color: Colors.amber,
                        child: Image.asset(slider),
                      ),
                    ),
                  ),
                )
                .toList(),
            options: CarouselOptions(
              height: 120,
              viewportFraction: 1,
              enlargeFactor: 0.1,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 5),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Exclusive Offer",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              // Spacer(),
              TextButton(
                onPressed: () {},
                child: Text(
                  "See All",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ],
          ),

          SizedBox(
            height: 280,
            // width: 120,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: products
                  .map(
                    (pro) => Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ProductCard(productModel: pro),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

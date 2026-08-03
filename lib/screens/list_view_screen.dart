import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:helloflutter/helper/product.card.dart';
import 'package:helloflutter/models/product_model.dart';
import 'package:helloflutter/models/menu_item.dart';
import 'package:flutter_svg/flutter_svg.dart';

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

  final List<MenuItem> menuItems = [
    MenuItem(label: "Shop", icon: "assets/icons/Shop.svg"),
    MenuItem(label: "Explore", icon: "assets/icons/Explore.svg"),
    MenuItem(label: "Cart", icon: "assets/icons/Cart.svg"),
    MenuItem(label: "Search", icon: "assets/icons/Search.svg"),
    MenuItem(label: "Profile", icon: "assets/icons/Account.svg"),
  ];

  bool isLarge = false;

  int currentIndex = 0;
  // end list products
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.amber),
      body: ListView(
        scrollDirection: Axis.vertical,
        padding: EdgeInsets.all(10),
        children: [
          // field input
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

          SizedBox(height: 20),

          // slider
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              CarouselSlider(
                items: imagesSlider
                    .map(
                      (slider) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0),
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
                  autoPlay: true,
                  autoPlayInterval: Duration(seconds: 3),
                  onPageChanged: (index, reason) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                ),
              ),

              // indicator
              buildIndicator(),
            ],
          ),

          SizedBox(height: 20),
          // text bar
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
          SizedBox(height: 20),

          // product card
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

          SizedBox(height: 20),
          // text bar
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
          SizedBox(height: 20),

          // product card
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
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        // showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: [
          for (var item in menuItems)
            BottomNavigationBarItem(
              icon: SvgPicture.asset(item.icon),
              label: item.label,
            ),
        ],
      ),
    );
  }

  Padding buildIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int index = 0; index < imagesSlider.length; index++)
            AnimatedContainer(
              duration: Duration(milliseconds: 300),
              width: currentIndex == index ? 16 : 8,
              height: 8,
              // margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
              margin: EdgeInsets.only(
                right: index == imagesSlider.length - 1 ? 0 : 5,
                bottom: 5,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: currentIndex == index
                    ? const Color.fromARGB(255, 7, 255, 119)
                    : Colors.grey,
              ),
            ),
        ],
      ),
    );
  }
}

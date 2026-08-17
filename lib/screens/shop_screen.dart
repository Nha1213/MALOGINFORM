import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:helloflutter/helper/product.card.dart';
import 'package:helloflutter/models/product_model.dart';
import 'package:helloflutter/models/menu_item_model.dart';
import 'package:helloflutter/models/groceries_model.dart';
import 'package:helloflutter/helper/grocery_card.dart';
import 'package:helloflutter/helper/product_detail.dart';
import 'package:lottie/lottie.dart';

class ShopScreen extends StatefulWidget{
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> with AutomaticKeepAliveClientMixin{
  // list products
  List<ProductModel> products = [
    ProductModel(
      id: 1,
      name: "Organic Bananas",
      description: "7pcs, Price",
      price: 3.99,
      image: "assets/images/Exclusive/one.png",
    ),
    ProductModel(
      id: 2,
      name: "Red Apple",
      description: "1kg, Price",
      price: 4.99,
      image: "assets/images/Exclusive/two.png",
    ),
    ProductModel(
      id: 1,
      name: "Organic Bananas",
      description: "7pcs, Price",
      price: 3.99,
      image: "assets/images/Exclusive/one.png",
    ),
    ProductModel(
      id: 2,
      name: "Red Apple",
      description: "1kg, Price",
      price: 4.99,
      image: "assets/images/Exclusive/two.png",
    ),
  ];

  List<ProductModel> bestSeller = [
    ProductModel(
      id: 1,
      name: "Red Pepper",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/best/one.png",
    ),
    ProductModel(
      id: 1,
      name: "Tomato",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/best/two.png",
    ),
    ProductModel(
      id: 1,
      name: "Red Pepper",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/best/one.png",
    ),
    ProductModel(
      id: 1,
      name: "Tomato",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/best/two.png",
    ),
  ];

  List<ProductModel> meat = [
    ProductModel(
      id: 1,
      name: "Beef",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/meat/one.png",
    ),
    ProductModel(
      id: 2,
      name: "Chicken",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/meat/two.png",
    ),
    ProductModel(
      id: 1,
      name: "Beef",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/meat/one.png",
    ),
    ProductModel(
      id: 2,
      name: "Chicken",
      description: "1kg, price",
      price: 2.99,
      image: "assets/images/meat/two.png",
    ),
  ];

  List<String> imagesSlider = ["assets/images/B1.png", "assets/images/B1.png"];

  List<Groceries> imageGroceries = [
    Groceries(
      id: 1,
      name: "Pulses",
      image: "assets/images/groceries/pulese.png",
    ),
    Groceries(id: 2, name: "Rices", image: "assets/images/groceries/rice.png"),
  ];

  final List<MenuItemModel> menuItems = [
    MenuItemModel(label: "Shop", icon: "assets/icons/Shop.svg"),
    MenuItemModel(label: "Explore", icon: "assets/icons/Favorite.svg"),
    MenuItemModel(label: "Cart", icon: "assets/icons/Cart.svg"),
    MenuItemModel(label: "Search", icon: "assets/icons/Search.svg"),
    MenuItemModel(label: "Profile", icon: "assets/icons/Account.svg"),
  ];

  bool isLarge = false;

  int currentIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    print("hello world");
    super.initState();
  }
  // end list products
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.amber),
      appBar: AppBar(),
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

          // product card1
          SizedBox(height: 20),
          productCardExclusive(),
          SizedBox(height: 20),

          // text bar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Best Selling",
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
          // product card2
          SizedBox(height: 20),
          productCardBast(),
          SizedBox(height: 20),

          // text groceries
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Groceries",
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
          // groceries card
          productCardGroceries(),

          // product card3
          SizedBox(height: 20),
          productCardMeat(),
          SizedBox(height: 20),
        ],
      ),

      // floatingActionButton
      // bottomNavigationBar: BottomNavigationBar(
      //   backgroundColor: Colors.white,
      //   selectedItemColor: Colors.green,
      //   unselectedItemColor: Colors.grey,
      //   showSelectedLabels: true,
      //   // showUnselectedLabels: true,
      //   type: BottomNavigationBarType.fixed,
      //   items: [
      //     for (var item in menuItems)
      //       BottomNavigationBarItem(
      //         // icon: Svg(item.icon),
      //         label: item.label,
      //         icon: SvgPicture.asset(item.icon),
      //       ),
      //   ],
      // ),
    );
  }

  SizedBox productCardExclusive() {
    return SizedBox(
      height: 220,
      // width: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: products
            .map(
              (pro) => Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ProductCard(
                  productModel: pro,
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetail(productDetailModel: pro),
                      ),
                    );
                    if (result != null) {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          child: Padding(
                            padding: const EdgeInsets.all(30),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("Success"),
                                Lottie.asset(
                                  "assets/lottie/success.json",
                                  height: 100,
                                  width: 100,
                                  // repeat: false,
                                ),
                                const SizedBox(height: 12),
                                Text(result),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  SizedBox productCardBast() {
    return SizedBox(
      height: 220,
      // width: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: bestSeller
            .map(
              (pro) => Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ProductCard(
                  productModel: pro,
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetail(productDetailModel: pro),
                      ),
                    );
                    if (result != null) {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          child: Padding(
                            padding: const EdgeInsets.all(30),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("Success"),
                                Lottie.asset(
                                  "assets/lottie/success.json",
                                  height: 100,
                                  width: 100,
                                  // repeat: false,
                                ),
                                const SizedBox(height: 12),
                                Text(result),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  SizedBox productCardGroceries() {
    return SizedBox(
      height: 120,
      width: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: imageGroceries
            .map(
              (grocer) => Padding(
                padding: const EdgeInsets.only(right: 10),
                child: GroceryCard(groceries: grocer),
              ),
            )
            .toList(),
      ),
    );
  }

  SizedBox productCardMeat() {
    return SizedBox(
      height: 220,
      // width: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: meat
            .map(
              (pro) => Padding(
                padding: const EdgeInsets.only(right: 10),
                child: ProductCard(
                  productModel: pro,
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetail(productDetailModel: pro),
                      ),
                    );
                    if (result != null) {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          child: Padding(
                            padding: const EdgeInsets.all(30),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("Success"),
                                Lottie.asset(
                                  "assets/lottie/success.json",
                                  height: 100,
                                  width: 100,
                                  // repeat: false,
                                ),
                                const SizedBox(height: 12),
                                Text(result),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            )
            .toList(),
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
              duration: Duration(milliseconds: 500),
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


  @override
  bool get wantKeepAlive => true;
}

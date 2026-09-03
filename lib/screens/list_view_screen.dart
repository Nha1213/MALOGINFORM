import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:helloflutter/models/menu_item_model.dart';
import 'package:helloflutter/provider/home_provider.dart';
import 'package:helloflutter/screens/account_screen.dart';
import 'package:helloflutter/screens/cart_screen.dart';
import 'package:helloflutter/screens/explore_screen.dart';
import 'package:helloflutter/screens/favorite_screen.dart';
import 'package:helloflutter/screens/shop_screen.dart';
import 'package:provider/provider.dart';

class ListViewScreen extends StatefulWidget {
  const ListViewScreen({super.key});

  @override
  State<ListViewScreen> createState() => _ListViewScreenState();
}

class _ListViewScreenState extends State<ListViewScreen>
    with SingleTickerProviderStateMixin {
  final List<MenuItemModel> menuItems = [
    MenuItemModel(label: "Shop", icon: "assets/icons/Shop.svg"),
    MenuItemModel(label: "Explore", icon: "assets/icons/Favorite.svg"),
    MenuItemModel(label: "Cart", icon: "assets/icons/Cart.svg"),
    MenuItemModel(label: "Search", icon: "assets/icons/Search.svg"),
    MenuItemModel(label: "Profile", icon: "assets/icons/Account.svg"),
  ];

  final List<Widget> _pages = [
    ShopScreen(),
    FavoriteScreen(),
    CartScreen(),
    ExploreScreen(),
    AccountScreen(),
  ];

  final PageController _pageController = PageController();

  double positionX = 0;
  double size = 100;

  late final Animation<double> _animation;
  late final AnimationController _animationController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward(); //Play
    // _animationController.reset();// Reset to default
    // _animationController.repeat();// Repeat
    // _animationController.reverse();// Reverse
  }

  // end list products
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<HomeProvider>(
        // builder:(_, value, _) => _pages.elementAt(value.currentIndex),
        // builder: (_, value, _) => PageView(
        //   controller: _pageController,
        //   children: [
        //     ..._pages
        //   ],
        // )
        builder: (context, value, child) =>
            IndexedStack(index: value.currentIndex, children: [..._pages]),
      ),
      // body: SafeArea(
      //   child: Stack(
      //     children: [
      //       Center(
      //         child: AnimatedBuilder(
      //           animation: _animation,
      //           builder: (context, child) =>
      //               Transform.scale(scale: _animation.value, child: child!),
      //           child: Container(width: 100, height: 100, color: Colors.pink),
      //         ),
      //       ),
      //       AnimatedPositioned(
      //         duration: Duration(milliseconds: 500),
      //         left: positionX,
      //         child: Container(
      //           width: size,
      //           height: size,
      //           decoration: BoxDecoration(
      //             color: Colors.green,
      //             shape: BoxShape.circle,
      //           ),
      //         ),
      //       ),
      //       Center(
      //         child: ElevatedButton(
      //           child: Text("Add New"),
      //           onPressed: () {
      //             positionX += 20;
      //             size += 10;
      //             setState(() {});
      //           },
      //         ),
      //       )
      //     ],
      //   ),
      // ),

      // floatingActionButton
      bottomNavigationBar: Consumer<HomeProvider>(
        builder: (_, value, _) => BottomNavigationBar(
          currentIndex: value.currentIndex,
          // onTap: value.onTap,
          onTap: (index) => {
            value.onTap(index),
            _pageController.animateToPage(
              index,
              duration: Duration(milliseconds: 500),
              curve: Curves.easeInOut,
            ),
          },
          backgroundColor: Colors.white,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: true,
          // showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: [
            for (MenuItemModel item in menuItems)
              BottomNavigationBarItem(
                // icon: Svg(item.icon),
                label: item.label,
                icon: SvgPicture.asset(item.icon),
                // icon: ImageIcon(Svg(item.icon)),
              ),
          ],
        ),
      ),
    );
  }
}

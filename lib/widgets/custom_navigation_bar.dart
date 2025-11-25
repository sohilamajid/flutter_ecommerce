import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iti/const.dart';
import 'package:flutter_iti/ecommerce/features/cart/presentation/view/cart_screen.dart';
import 'package:flutter_iti/ecommerce/features/fav/presentation/view/favourite_screen.dart';
import 'package:flutter_iti/ecommerce/features/home/presenation/view/product_screen_wrapper.dart';
import 'package:flutter_iti/widgets/custom_app_bar.dart';

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({super.key});

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  int currentIndex = 0;

  late final List<Widget> screens = [
    const ProductScreenWrapper(),
    CartScreen(),
    FavouriteScreen(),
  ];

  // final List<PreferredSizeWidget> appBars = [
  //   // CustomAppBar(title: 'Products', isCenter: true),
  //   // CustomAppBar(title: 'Cart', isCenter: true),
  //   CustomAppBar(title: 'Favourite', isCenter: true),
  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: currentIndex == 0 ? null : appBars[currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: AppColors.pinkColor,
        // backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        color: Theme.of(context).colorScheme.surface,
        // buttonBackgroundColor: Theme.of(context).colorScheme.primary,
        items: [
          CurvedNavigationBarItem(
            child: Icon(Icons.home_outlined),
            label: tr('products'),
              labelStyle: TextStyle(
                color: Theme.of(context).colorScheme.primary,
              ),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.shopping_cart),
            label: tr('cart'),
              labelStyle: TextStyle(
                color: Theme.of(context).colorScheme.primary,
              ),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.favorite_border),
            label: tr('favorites'),
              labelStyle: TextStyle(
                color: Theme.of(context).colorScheme.primary,
              ),
          ),
        ],
        onTap: (index) {
          // Handle button tap
          setState(() {
            currentIndex = index;
          });
        },
      ),
      body: screens[currentIndex],
    );
  }
}

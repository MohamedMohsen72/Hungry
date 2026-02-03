import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/features/cart/views/cart_view.dart';
import 'package:hungry/features/checkout/views/checkout_view.dart';
import 'package:hungry/features/home/views/home_view.dart';
import 'package:hungry/features/product/views/product_view.dart';

import 'features/auth/profile_view.dart';
import 'features/orderHistory/views/order_history_view.dart';

class RootView extends StatefulWidget {
  RootView({super.key});

  @override
  State<RootView> createState() => _RootViewState();
}

class _RootViewState extends State<RootView> {
  int currentscreens = 0;
  late PageController control;

  late List<Widget> screens;
  @override
  void initState() {
    screens = [HomeView(), CartView(),  OrderHistoryView(),ProfileView(),];
    control = PageController(initialPage: currentscreens);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: NeverScrollableScrollPhysics(),
          controller: control, children: screens),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
          child: BottomNavigationBar(
            items: [
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Icon(CupertinoIcons.home),
                ),

                label: 'Home',
              ),

              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Icon(CupertinoIcons.cart),
                ),
                label: 'Cart',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Icon(Icons.restaurant_menu_rounded),
                ),
                label: 'OrderHistory',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Icon(CupertinoIcons.profile_circled),
                ),
                label: 'Profile',
              ),
            ],

            backgroundColor: AppColors.primarcolor,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.grey.shade700,
            currentIndex: currentscreens,
            onTap: (index) {
              setState(() {
                currentscreens = index;
              });
              control.jumpToPage(index);
            },
          ),
        ),
      ),
    );
  }
}

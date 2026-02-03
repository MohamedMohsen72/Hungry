import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/features/home/model/catigory_model.dart';
import 'package:hungry/features/home/widget/food_catigory.dart';
import 'package:hungry/features/home/widget/header.dart';
import 'package:hungry/features/home/widget/item_card.dart';
import 'package:hungry/features/home/widget/text_field_home.dart';
import 'package:hungry/features/product/views/product_view.dart';

class HomeView extends StatefulWidget {
   HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              ///header
              Gap(70),
              Header(),

              ///search
              Gap(25),
              Material(
                elevation: 3,
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                child: TextFieldHome(),
              ),
              Gap(25),

              /// list view
              FoodCategory(),
              Gap(25),

              ///cart
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.all(0),
                  physics: ScrollPhysics(),
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProductView()),
                      );
                    },
                    child: ItemCart(
                      image: 'assets/image/home/image 6.png',
                      name: 'Cheeseburger',
                      des: 'Wendy s Burger',
                      rat: '4.8',
                    ),
                  ),
                  itemCount: 6,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 5,
                    childAspectRatio: 0.71,
                    mainAxisSpacing: 8,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

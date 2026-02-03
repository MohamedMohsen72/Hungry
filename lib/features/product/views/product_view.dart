import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/features/product/model/sideoptions_model.dart';
import 'package:hungry/features/product/model/topping_model.dart';
import 'package:hungry/features/product/widget/custom_cardprodact.dart';
import 'package:hungry/features/product/widget/spicy_slider.dart';
import 'package:hungry/shared/Custom_total_price.dart';
import 'package:hungry/shared/custom_botton.dart';
import 'package:hungry/shared/custom_text.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  double value = 0.5;
  List<ToppingModel> topping = [
    ToppingModel(
      name: 'Tomato',
      image: 'assets/image/product/topping/pngwing 15.png',
    ),
    ToppingModel(
      name: 'Onions',
      image: 'assets/image/product/topping/Group 31 (2).png',
    ),
    ToppingModel(
      name: 'Pickles',
      image: 'assets/image/product/topping/Group 31 (3).png',
    ),
    ToppingModel(
      name: 'Bacons',
      image: 'assets/image/product/topping/Group 31 (1).png',
    ),
  ];
  List<SideoptionsModel> sideoptions = [
    SideoptionsModel(
      name: 'Fries',
      image: 'assets/image/product/sideoptions/image 14.png',
    ),
    SideoptionsModel(
      name: 'Coleslaw',
      image: 'assets/image/product/sideoptions/image 15.png',
    ),
    SideoptionsModel(
      name: 'Salad',
      image: 'assets/image/product/sideoptions/pngwing 12 (1).png',
    ),
    SideoptionsModel(
      name: 'Onion',
      image: 'assets/image/product/sideoptions/pngwing 14 (1).png',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white, surfaceTintColor: Colors.white,),

      body: SingleChildScrollView(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(10),
            spicySlider(
              value: value,
              onChanged: (v) {
                setState(() {
                  value = v;
                });
              },
            ),
            Gap(15),
            Padding(
              padding: const EdgeInsets.only(left: 13,right: 0,top: 13,bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: 'Toppings',
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See all',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    ],
                  ),
                  Gap(10),
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: topping.length,
                      separatorBuilder: (context, index) => Gap(12),
                      itemBuilder: (context, index) {
                        return CustomCardprodact(
                          image: topping[index].image,
                          name: topping[index].name,
                        );
                      },
                    ),
                  ),
                  Gap(20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: 'Side options',
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'See all',
                          style: TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    ],
                  ),
                  Gap(10),
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: sideoptions.length,
                      separatorBuilder: (context, index) => Gap(12),
                      itemBuilder: (context, index) {
                        return CustomCardprodact(
                          image: sideoptions[index].image,
                          name: sideoptions[index].name,
                        );
                      },
                    ),
                  ),
                  Gap(25),
             Padding(
               padding:  EdgeInsets.only(right: 8.0),
               child: CustomTotalPrice(text: 'Add To Cart'),
             )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

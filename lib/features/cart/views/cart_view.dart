import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/features/cart/widget/custom_bottom_icon.dart';
import 'package:hungry/features/checkout/views/checkout_view.dart';
import 'package:hungry/shared/Custom_total_price.dart';
import 'package:hungry/shared/custom_botton.dart';
import 'package:hungry/shared/custom_text.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(CupertinoIcons.back),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 2,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) => Card(
                  elevation: 4,
                  shadowColor: Colors.grey.withOpacity(0.4),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/image/home/image 6.png',
                              height: 111,
                            ),
                            const Gap(6),
                            const CustomText(
                              text: 'Hamburger ',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            const CustomText(
                              text: 'Veggie Burger',
                              fontSize: 16,
                            ),
                          ],
                        ),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: const [
                                  CustomBottomIcon(icon: CupertinoIcons.minus),
                                  Gap(33),
                                  CustomText(
                                    text: '2',
                                    fontWeight: FontWeight.w500,
                                  ),
                                  Gap(33),
                                  CustomBottomIcon(icon: CupertinoIcons.add),
                                ],
                              ),
                              const Gap(37),
                              SizedBox(
                                width: 155,
                                child: CustomBotton(
                                  text: 'Remove',
                                  color: AppColors.primarcolor,
                                  textcolor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            Gap(10),

            CustomTotalPrice(
              text: 'Checkout',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CheckoutView()),
                );
              },
            ),
            Gap(10),
          ],
        ),
      ),
    );
  }
}

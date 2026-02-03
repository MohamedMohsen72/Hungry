import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/features/checkout/views/checkout_view.dart';
import 'package:hungry/features/checkout/views/success_dialog.dart';
import 'package:hungry/features/checkout/wiget/custom_payment.dart';
import 'package:hungry/shared/Custom_total_price.dart';
import 'package:hungry/shared/custom_text.dart';

class CheckoutView extends StatefulWidget {
  CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
  @override
  int selectedIndex = -1;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(CupertinoIcons.back),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///Order summary
            CustomText(
              text: 'Order summary',
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
            Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: 'Order', color: Colors.grey),
                CustomText(text: '\$16.48', color: Colors.grey),
              ],
            ),
            Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: 'Taxes', color: Colors.grey),
                CustomText(text: '\$0.3', color: Colors.grey),
              ],
            ),
            Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: 'Delivery fees', color: Colors.grey),
                CustomText(text: '\$1.5', color: Colors.grey),
              ],
            ),
            Gap(10),
            Divider(),
            Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: 'Total:', fontWeight: FontWeight.bold),
                CustomText(text: '\$18.19', fontWeight: FontWeight.bold),
              ],
            ),
            Gap(10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: 'Estimated delivery time:', fontSize: 14),
                CustomText(text: '15 - 30 mins', fontSize: 14),
              ],
            ),
            Gap(50),

            ///Payment methods
            CustomText(
              text: 'Payment methods',
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
            Gap(20),
            CustomPaymentMethods(
              isSelected: selectedIndex == 0,
              color: const Color(0xff3C2F2F),
              icon: const Icon(Icons.check_circle_outline_outlined),
              image: 'assets/image/dollar Background Removed 1.png',
              text: 'Cash on Delivery',
              iconcolor: Colors.white,
              textcolor: Colors.white,
              onTap: () {
                setState(() {
                  selectedIndex = 0;
                });
              },
            ),
            const Gap(10),
            CustomPaymentMethods(
              isSelected: selectedIndex == 1,
              color: const Color(0xffF3F4F6),
              icon: const Icon(Icons.check_circle_outline_outlined),
              image: 'assets/image/image 13.png',
              text: 'Debit card',
              paymenttext: '3566 **** **** 0505',
              onTap: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
            ),

            Gap(12),
            Row(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  child: Icon(
                    CupertinoIcons.check_mark,
                    color: Colors.white,
                    size: 13,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: Colors.red,
                  ),
                ),
                Gap(7),
                CustomText(
                  text: 'Save card details for future payments',
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ],
            ),
            Spacer(),
            CustomTotalPrice(
              text: 'Pay Now',
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return SuccessDialog();
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hungry/core/constants/App_Color.dart' show AppColors;
import 'package:hungry/shared/custom_botton.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomTotalPrice extends StatelessWidget {
  const CustomTotalPrice({
    super.key, required this.text, this.onTap,
  });
 final void Function()? onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: 'Total', ),
            CustomText(
              text: '\$18.19',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
        SizedBox(
          width: 130,
          child: GestureDetector(
            onTap:onTap,
            child: CustomBotton(
              text: text,
              color: AppColors.primarcolor,
              textcolor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/shared/custom_text.dart';

class Header extends StatelessWidget {
  const Header({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              'assets/image/logo/Hungry.png',
              width: 180,
              color: AppColors.primarcolor,
            ),
            Gap(5),
            CustomText(
              text: 'Hello, Mohamed Eldeeb',
              fontSize: 13,
              color: Colors.black38,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
        Icon(Icons.person, size: 60, color: AppColors.primarcolor),
      ],
    );
  }
}
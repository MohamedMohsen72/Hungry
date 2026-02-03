
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_text.dart';

class ItemCart extends StatelessWidget {
  const ItemCart({super.key, required this.image, required this.name, required this.des, required this.rat});
final String image;
final String name;
final String des;
final String rat;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0, bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Image.asset(image, width: 150),
            CustomText(text: name),
            CustomText(
              text: des,
              fontSize: 12,
              color: Colors.grey,
            ),
            Row(
              children: [
                Icon(CupertinoIcons.star_fill, color: Colors.orange, size: 15),
                Gap(5),
                Text(rat),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
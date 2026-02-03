import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/shared/custom_text.dart';

class spicySlider extends StatefulWidget {
  const spicySlider({
    super.key, required this.value, this.onChanged,
  });
  final double value;
 final void Function(double)? onChanged;

  @override
  State<spicySlider> createState() => _spicySliderState();
}

class _spicySliderState extends State<spicySlider> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(
              'assets/image/product/pngwing 12.png',
              width: 150,
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text:
                  'Customize Your Burger \n to Your Tastes. \n Ultimate Experience',
                ),
                Gap(20),
                CustomText(text: 'Spicy', fontSize: 14),
                SizedBox(
                  width: 200,
                  child: Slider(
                    padding: EdgeInsets.only(top: 0, left: 0, right: 25),
                    min: 0,
                    max: 1,
                    value: widget.value,
                    onChanged: widget.onChanged,
                    inactiveColor: Colors.grey,
                    activeColor: AppColors.primarcolor,
                  ),
                ),
                Row(children: [Text('❄'), Gap(135), Text('🌶')]),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
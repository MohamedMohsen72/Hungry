import 'package:flutter/material.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomBotton extends StatelessWidget {
  CustomBotton({super.key, required this.text, this.color, this.textcolor, this.onTap});
  final String text;
  final Color? color;
  final Color? textcolor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:onTap,
      child: Container(
        width: double.infinity,
        height: 55,
        child: Center(
          child: Text(text, style: TextStyle(color: textcolor, fontSize: 15)),
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }
}

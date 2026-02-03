import 'package:flutter/material.dart';
import 'package:hungry/core/constants/App_Color.dart';

class CustomBottomIcon extends StatelessWidget {
  const CustomBottomIcon({super.key, required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primarcolor,
        borderRadius: BorderRadius.circular(10),
      ),
      height: 44,
      width: 40,
      child: Icon(icon, color: Colors.white),
    );
  }
}
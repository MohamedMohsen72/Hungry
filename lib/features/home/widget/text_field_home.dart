import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hungry/core/constants/App_Color.dart';

class TextFieldHome extends StatelessWidget {
  const TextFieldHome({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.white),
        ),
        prefixIcon: Icon(CupertinoIcons.search),
        hintText: 'Search',
      ),
      cursorColor: AppColors.primarcolor,
    );
  }
}
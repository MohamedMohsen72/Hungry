import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart' ;
import 'package:hungry/shared/custom_text.dart';

class CustomCardprodact extends StatelessWidget {
  const CustomCardprodact({
    super.key, required this.name, required this.image,
  });
  final String name;
  final String image;


  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 180,
      decoration: BoxDecoration(
        color: Color(0xff3C2F2F),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(blurStyle: BlurStyle.inner,
            color: Colors.grey.withOpacity(0.5), // لون الظل
            spreadRadius: 1, // مدى انتشار الظل
            blurRadius: 5, // درجة التمويه
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 140,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              image: DecorationImage(
                image: AssetImage(
                  image,
                ),
              ),
            ),
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                CustomText(
                  text: name,
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                CircleAvatar(
                  minRadius: 12,
                  backgroundColor: Colors.red,
                  child: Icon(
                    CupertinoIcons.add,
                    color: Colors.white,
                    size: 15,
                  ),
                ),
              ],
            ),

          ),

        ],
      ),
    );
  }
}
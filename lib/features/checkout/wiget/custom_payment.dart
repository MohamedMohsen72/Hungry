import 'package:flutter/material.dart';
import 'package:hungry/shared/custom_text.dart';

class CustomPaymentMethods extends StatelessWidget {
  final Color color;
  final Icon icon;
  final String image;
  final String text;
  final Color? iconcolor;
  final Color? textcolor;
  final String? paymenttext;
  final double? fontsize;
  final bool isSelected;
  final VoidCallback? onTap;

  const CustomPaymentMethods({
    super.key,
    required this.color,
    required this.icon,
    required this.image,
    required this.text,
    this.iconcolor,
    this.textcolor,
    this.paymenttext,
    this.fontsize,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // لما نضغط تتنفذ
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),

        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Image.asset(image, width: 50),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: text,
                      color: textcolor ?? Colors.black,
                      fontSize: fontsize ?? 14,
                      fontWeight: FontWeight.bold,
                    ),
                    if (paymenttext != null)
                      CustomText(
                        text: paymenttext!,
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                  ],
                ),
              ],
            ),
            Icon(
              isSelected
                  ? Icons.check_circle
                  : Icons.circle_outlined,
              color: isSelected ? Colors.blue : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}

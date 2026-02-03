import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/shared/custom_botton.dart';
import 'package:hungry/shared/custom_text.dart';

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 190,
      ),
      child: Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(15),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColors.primarcolor,
                ),
                child: Icon(
                  CupertinoIcons.check_mark,
                  color: Colors.white,
                  size: 50,
                ),
                height: 90,
                width: 90,
              ),
              Gap(20),
              CustomText(
                text: 'Success !',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primarcolor,
              ),
              Gap(10),
              CustomText(
                text:
                'Your payment was successful. \nA receipt for this purchase has \n       been sent to your email.',
                color: Colors.grey,fontSize: 13,
              ),
              Gap(35),
              SizedBox(
                  width: 200,
                  child: CustomBotton(text: 'Close',color: AppColors.primarcolor,textcolor: Colors.white,onTap: () {
                    Navigator.pop(context);
                  },))
            ],
          ),
        ),
      ),
    );
  }
}
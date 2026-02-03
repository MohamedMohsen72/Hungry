import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/shared/custom_botton.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_textfield.dart';

class RegisterView extends StatelessWidget {
  RegisterView({super.key});
  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController confirmpasswordcontroller = TextEditingController();
  GlobalKey<FormState> formkay = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primarcolor,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 120),
            child: Form(
              key: formkay,
              child: Column(
                children: [
                  Image.asset('assets/image/splash/Hungry.png', width: 180),
                  Gap(10),
                  CustomText(text: 'Welcome ', color: Colors.white),
                  Gap(30),
                  CustomTextFormField(
                    hintText: 'name',
                    controller: namecontroller,
                  ),
                  Gap(25),

                  CustomTextFormField(
                    hintText: 'Email',
                    controller: emailcontroller,
                  ),
                  Gap(25),
                  CustomTextFormField(
                    hintText: 'Password',
                    controller: passwordcontroller,
                    obscureText: true,
                  ),
                  Gap(25),
                  CustomTextFormField(
                    hintText: 'ConfirmPassword',
                    controller: confirmpasswordcontroller,
                    obscureText: true,
                  ),
                  Gap(30),
                  GestureDetector(
                    onTap: () {
                      if (formkay.currentState!.validate()) {
                        print('signUP');
                      }
                    },
                    child: CustomBotton(text: 'Sign UP'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/App_Color.dart';
import 'package:hungry/shared/custom_botton.dart';
import 'package:hungry/shared/custom_text.dart';
import 'package:hungry/shared/custom_textfield.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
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
                  CustomText(text: 'Welcome Back', color: Colors.white),
                  Gap(30),
              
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
                  Gap(30),
                  GestureDetector(
                    onTap: () {
                      if (formkay.currentState!.validate()) {
                        print('success login');
                      }
                    },
                    child: CustomBotton(text:'Login',),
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

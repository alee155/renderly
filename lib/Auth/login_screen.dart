import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:renderly/Controllers/password_icon_controller.dart';
import 'package:renderly/Widgets/custom_button.dart';
import 'package:renderly/Widgets/gradient_text_field.dart';
import 'package:renderly/Widgets/social_button.dart';
import 'package:renderly/screens/bottom_nav_screen.dart';

class LoginScreen extends StatelessWidget {
  final PasswordController _passwordController = Get.put(PasswordController());

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020912),
      appBar: AppBar(
        backgroundColor: const Color(0xFF020912),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 50.h),
            Text(
              'Renderly',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: "Poppins",
                fontSize: 24.sp,
              ),
            ),
            SizedBox(height: 50.h),
            const GradientTextField(hintText: "Email"),
            SizedBox(height: 10.h),
            const GradientTextField(hintText: "Name"),
            SizedBox(height: 10.h),
            Obx(() => GradientTextField(
                  hintText: "Password",
                  obscureText: _passwordController.isPasswordObscured.value,
                  isPassword: true,
                  togglePassword: _passwordController.togglePasswordVisibility,
                )),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.only(right: 30.w),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Forget Your Password?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white,
                    fontFamily: "Poppins",
                    decorationThickness: 1.5,
                  ),
                ),
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w),
              child: Column(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: CustomButton(
                      text: "Continue",
                      buttonColor: Colors.white,
                      textColor: Colors.black,
                      fontSize: 14.sp,
                      borderRadius: 10.r,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const BottomNavBar()),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 50.h),
                  SocialButton(
                    imagePath: 'assets/images/google.png',
                    buttonText: "Continue with Google",
                    onTap: () {},
                  ),
                  SizedBox(height: 20.h),
                  SocialButton(
                    imagePath: 'assets/images/apple.png',
                    buttonText: "Continue with Apple",
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

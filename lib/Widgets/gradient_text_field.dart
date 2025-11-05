// gradient_text_field.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GradientTextField extends StatelessWidget {
  final String hintText;
  final bool obscureText;
  final bool isPassword;
  final VoidCallback? togglePassword;

  const GradientTextField({
    super.key,
    required this.hintText,
    this.obscureText = false,
    this.isPassword = false,
    this.togglePassword,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Container(
        height: 50.h,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF7199EF),
              Color(0xFF40BFFF),
              Color(0xFF438CFF),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                obscureText: obscureText,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 15.w),
                  hintText: hintText,
                  hintStyle: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Poppins",
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
            if (isPassword)
              IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                  color: Colors.white,
                ),
                onPressed: togglePassword,
              ),
          ],
        ),
      ),
    );
  }
}

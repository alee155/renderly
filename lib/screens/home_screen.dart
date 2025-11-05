import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:renderly/Widgets/custom_button.dart';
import 'package:renderly/screens/camera_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020912),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF020912),
        elevation: 0,
        title: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildText(
                      'Hi, Muhammad Ali', 14.sp, Colors.white, FontWeight.bold),
                  _buildText(
                      'Today is a good day for coding!', 12.sp, Colors.grey),
                ],
              ),
            ),
            CircleAvatar(radius: 25.r, backgroundColor: Colors.blue),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              SizedBox(height: 30.h),
              _buildMainCard(context),
              SizedBox(height: 50.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildFeatureCard(
                    title: "Get Title and Description >",
                    image: 'assets/images/message.png',
                    description:
                        "Generate catchy titles and SEO-friendly descriptions for your product with AI.",
                  ),
                  _buildFeatureCard(
                    title: "Remove Background >",
                    image: 'assets/images/eidit.png',
                    description:
                        "Easily remove image backgrounds in seconds with AI. Perfect for clean product photos.",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildText(String text, double size, Color color,
      [FontWeight? weight]) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontFamily: "Poppins",
        fontWeight: weight,
      ),
    );
  }

  Widget _buildMainCard(BuildContext context) {
    return Container(
      height: 220.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30.r),
              child:
                  Image.asset('assets/images/capturebg.png', fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 30.h,
            left: 30.w,
            right: 30.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 25.r,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.camera_alt, color: Colors.black, size: 30),
                ),
                SizedBox(height: 10.h),
                _buildText("Create immersive 3D renders with your images",
                    17.sp, Colors.white),
                SizedBox(height: 10.h),
                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: CustomButton(
                    text: "Start Capturing",
                    buttonColor: Colors.white,
                    textColor: Colors.black,
                    fontSize: 14.sp,
                    borderRadius: 10.r,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CameraScreen()),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String image,
    required String description,
  }) {
    return Container(
      height: 250.h,
      width: 170.w,
      decoration: BoxDecoration(
        color: const Color(0xFF161B22),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildText(title, 14.sp, Colors.white, FontWeight.bold),
            SizedBox(height: 20.h),
            CircleAvatar(radius: 20.r, backgroundImage: AssetImage(image)),
            SizedBox(height: 20.h),
            _buildText(description, 12.sp, Colors.white),
          ],
        ),
      ),
    );
  }
}

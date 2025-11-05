import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:renderly/Controllers/magic_screen_controller.dart';
import 'package:renderly/widgets/magic_widgets.dart'; // Import the new file

class MagicScreen extends StatelessWidget {
  MagicScreen({super.key});

  final MagicScreenController controller = Get.put(MagicScreenController());

  final List<String> categoryOptions = [
    'Luxury',
    'Adventure',
    'Mystery',
    'Romance',
    'Sci-Fi',
    'Horror',
    'Comedy',
    'Action'
  ];

  final List<String> surfaceOptions = [
    'Wood',
    'Metal',
    'Glass',
    'Fabric',
    'Plastic',
    'Marble',
    'Stone',
    'Grass'
  ];

  final List<String> backgroundOptions = [
    'Beach',
    'Forest',
    'City',
    'Space',
    'Desert',
    'Mountain',
    'Underwater',
    'Abstract'
  ];

  final List<String> lightingOptions = [
    'Natural',
    'Studio',
    'Candle',
    'Neon',
    'Spotlight',
    'Low Light',
    'Backlit',
    'Soft'
  ];
  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: Color(0xFF020912),
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r)),
          ),
          height: 600.h,
          width: MediaQuery.of(context).size.width,
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 100.w),
                    child: Container(
                      width: 350.w,
                      height: 5.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: Colors.white, width: 3.w),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    "Select Your Magic",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  buildSection(
                    "Category",
                    categoryOptions,
                    controller.isCategoryExpanded,
                    controller.toggleCategoryExpansion,
                    controller.selectedCategory,
                    controller,
                  ),
                  buildSection(
                    "Surface",
                    surfaceOptions,
                    controller.isSurfaceExpanded,
                    controller.toggleSurfaceExpansion,
                    controller.selectedSurface,
                    controller,
                  ),
                  buildSection(
                    "Background",
                    backgroundOptions,
                    controller.isBackgroundExpanded,
                    controller.toggleBackgroundExpansion,
                    controller.selectedBackground,
                    controller,
                  ),
                  buildSection(
                    "Lighting",
                    lightingOptions,
                    controller.isLightingExpanded,
                    controller.toggleLightingExpansion,
                    controller.selectedLighting,
                    controller,
                  ),
                  Text(
                    "Angle",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Obx(
                    () => Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      width: MediaQuery.of(context).size.width,
                      height: 35.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: Colors.blue, width: 2.w),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: controller.selectedAngle.value,
                          icon: const Icon(Icons.arrow_drop_down,
                              color: Colors.black),
                          items: controller.angleOptions.map((String angle) {
                            return DropdownMenuItem<String>(
                              value: angle,
                              child: Text(angle,
                                  style: TextStyle(fontSize: 14.sp)),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            controller.selectedAngle.value = newValue!;
                          },
                        ),
                      ),
                    ),
                  ),
                  Obx(
                    () => Row(
                      children: [
                        Checkbox(
                          value: controller.isBrandNameChecked.value,
                          onChanged: (value) {
                            controller.isBrandNameChecked.value = value!;
                          },
                          activeColor: Colors.blue,
                          checkColor: Colors.white,
                          side: const BorderSide(color: Colors.white),
                        ),
                        Text(
                          "Add brand or product name",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 350.w,
                    height: 50.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(color: Colors.blue, width: 3.w),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                      "assets/images/generate.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(
                    height: 30.h,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020912),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF020912),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton(
                onPressed: () => _showBottomSheet(context),
                child: Text('Show Bottom Sheet'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

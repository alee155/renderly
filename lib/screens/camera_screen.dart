import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:renderly/Controllers/camera_controller.dart';
import 'package:renderly/screens/magic_bottom_sheet.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  Future<void> pickImageFromGallery(CameraControllerX controller) async {
    if (controller.capturedImages.length >= 3) {
      Get.snackbar("Limit Reached", "You can only add up to 3 images.",
          backgroundColor: Get.theme.primaryColor,
          colorText: Get.theme.colorScheme.onPrimary);
      return;
    }

    final ImagePicker picker = ImagePicker();
    try {
      final XFile? pickedFile =
          await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        controller.capturedImages.add(pickedFile);
        controller.isBottomNavVisible.value = true;
      }
    } catch (e) {
      print('Error picking image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final CameraControllerX controller = Get.put(CameraControllerX());

    return Scaffold(
      backgroundColor: const Color(0xFF020912),
      appBar: AppBar(
        backgroundColor: const Color(0xFF020912),
        title: Center(
          child: Text(
            "Renderly",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.sp,
              fontFamily: "Poppins",
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Obx(() {
            return IconButton(
              icon: Icon(
                controller.isFlashOn.value ? Icons.flash_on : Icons.flash_off,
                color: Colors.white,
              ),
              onPressed: controller.isCameraInitialized.value
                  ? controller.toggleFlash
                  : null,
            );
          }),
          SizedBox(width: 8.w),
        ],
      ),
      body: _buildCameraBody(controller),
      bottomNavigationBar: Obx(() {
        return controller.isBottomNavVisible.value
            ? _buildBottomNavBar(controller, context) 
            : SizedBox.shrink();
      }),
    );
  }

  Widget _buildCameraBody(CameraControllerX controller) {
    return Obx(() {
      if (controller.errorMessage.isNotEmpty) {
        return Center(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Text(
              controller.errorMessage.value,
              style: TextStyle(color: Colors.white, fontSize: 16.sp),
              textAlign: TextAlign.center,
            ),
          ),
        );
      }

      if (!controller.isCameraInitialized.value) {
        return const Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        );
      }

      return Stack(
        children: [
          SizedBox(
            width: double.infinity,
            child: CameraPreview(controller.controller!),
          ),
          Positioned(
            bottom: 10.h,
            left: 20.w,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => pickImageFromGallery(controller),
                  child: CircleAvatar(
                    radius: 25.r,
                    backgroundImage: AssetImage('assets/images/gallery.png'),
                  ),
                ),
                SizedBox(width: 70.w),
                GestureDetector(
                  onTap: controller.captureImage,
                  child: CircleAvatar(
                    radius: 45.r,
                    backgroundImage: AssetImage('assets/images/camera.png'),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildBottomNavBar(
      CameraControllerX controller, BuildContext context) {
    return Container(
      height: 150.h,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: const Color(0xFF020912),
        border: const Border(
          top: BorderSide(color: Colors.white24, width: 1),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: 240.h,
                height: 100,
                child: Obx(() {
                  return ListView.builder(
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.capturedImages.length,
                    itemBuilder: (context, index) {
                      final imageFile =
                          File(controller.capturedImages[index].path);

                      return Row(
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 70.w,
                                height: 90.h,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: FileImage(imageFile),
                                    fit: BoxFit.cover,
                                  ),
                                  borderRadius: BorderRadius.circular(10.r),
                                  border: Border.all(
                                      color: Colors.white, width: 2.w),
                                ),
                              ),
                              Positioned(
                                top: 5.h,
                                right: 5.w,
                                child: GestureDetector(
                                  onTap: () {
                                    controller.removeImage(index);
                                  },
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 20.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(width: 10.w),
                        ],
                      );
                    },
                  );
                }),
              ),
              GestureDetector(
                onTap: () {
                  showMagicBottomSheet(context);
                },
                child: Container(
                  width: 90.w,
                  height: 30.h,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(5.r),
                    border: Border.all(color: Colors.grey, width: 2.w),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Generate",
                          style: TextStyle(color: Colors.white)),
                      SizedBox(width: 5.w),
                      Icon(Icons.send, color: Colors.white, size: 16.sp),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

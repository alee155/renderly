// import 'package:dotted_border/dotted_border.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:renderly/Constant/colors.dart';
// import 'package:renderly/Controllers/image_picker_controller.dart';
// import 'package:renderly/Widgets/custom_background_box.dart';
// import 'package:renderly/Widgets/custom_button.dart';
// import 'package:renderly/Widgets/custom_category_box.dart';
// import 'package:renderly/Widgets/custom_shape_box.dart';
// import 'package:renderly/Widgets/custom_text_input.dart';
// import 'package:renderly/Widgets/image_picker_bottom_sheet.dart';

// class RenderlyHome extends StatefulWidget {
//   const RenderlyHome({super.key});

//   @override
//   State<RenderlyHome> createState() => _RenderlyHomeState();
// }

// class _RenderlyHomeState extends State<RenderlyHome> {
//   final TextEditingController _textController = TextEditingController();
//   final ImagePickerController imageController =
//       Get.put(ImagePickerController());

//   void showImageSourceBottomSheet() {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext context) {
//         return ImagePickerBottomSheet();
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.scaffoldBackground,
//       appBar: AppBar(
//         backgroundColor: AppColors.appBarColor,
//         title: Text(
//           "Renderly",
//           style: TextStyle(color: AppColors.primaryText),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 10.w),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Obx(() {
//                 return TweenAnimationBuilder<double>(
//                   tween: Tween(
//                       begin: -1.0, end: 0.0), // Starts off-screen to the left
//                   duration: Duration(milliseconds: 600),
//                   builder: (context, value, child) {
//                     return Transform.translate(
//                       offset: Offset(value * MediaQuery.of(context).size.width,
//                           0), // Horizontal movement
//                       child: child,
//                     );
//                   },
//                   child: DottedBorder(
//                     color: AppColors.primaryText,
//                     strokeWidth: 2,
//                     dashPattern: [6, 3],
//                     borderType: BorderType.RRect,
//                     radius: Radius.circular(12.r),
//                     child: Padding(
//                       padding: const EdgeInsets.all(5),
//                       child: Container(
//                         height: 300.h,
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           // color: Colors.white,
//                           borderRadius: BorderRadius.all(Radius.circular(10.r)),
//                         ),
//                         child: imageController.selectedImage.value == null
//                             ? Column(
//                                 children: [
//                                   SizedBox(height: 100.h),
//                                   Padding(
//                                     padding:
//                                         EdgeInsets.symmetric(horizontal: 50.w),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.center,
//                                       children: [
//                                         Icon(
//                                           Icons.upload_file,
//                                           size: 34.sp,
//                                           color: AppColors.primaryText,
//                                         ),
//                                         SizedBox(width: 8.w),
//                                         Text(
//                                           "Upload the image here",
//                                           style: TextStyle(
//                                             color: AppColors.primaryText,
//                                             fontSize: 16.sp,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(height: 20.h),
//                                   CustomButton(
//                                     text: "Upload",
//                                     buttonColor: const Color(0xFF4F46E5),
//                                     textColor: Colors.white,
//                                     borderRadius: 10.r,
//                                     onPressed: showImageSourceBottomSheet,
//                                   ),
//                                 ],
//                               )
//                             : Stack(
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(10.r),
//                                     child: Image.file(
//                                       imageController.selectedImage.value!,
//                                       height: 300.h,
//                                       width: double.infinity,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   Positioned(
//                                     top: 10,
//                                     right: 10,
//                                     child: GestureDetector(
//                                       onTap: () =>
//                                           imageController.removeImage(),
//                                       child: Icon(
//                                         Icons.cancel,
//                                         size: 24.sp,
//                                         color: Colors.red,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                       ),
//                     ),
//                   ),
//                 );
//               }),
//               SizedBox(height: 20.h),
//               TweenAnimationBuilder<double>(
//                 tween: Tween(begin: 0.0, end: 1.0),
//                 duration: Duration(milliseconds: 600),
//                 builder: (context, value, child) {
//                   return Transform.translate(
//                     offset:
//                         Offset(0, (1 - value) * 50), // This makes it slide up
//                     child: child,
//                   );
//                 },
//                 child: CustomTextInput(
//                   controller: _textController,
//                   onSubmit: () {
//                     debugPrint("User typed: ${_textController.text}");
//                   },
//                 ),
//               ),
//               SizedBox(height: 10.h),
//               Obx(() {
//                 if (imageController.selectedImage.value == null) {
//                   return SizedBox(); // Don't show anything if image isn't selected
//                 }

//                 return Align(
//                   alignment: Alignment.centerRight,
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       SvgPicture.asset(
//                         'assets/icons/download_icon.svg',
//                         height: 24.h,
//                         width: 24.w,
//                         color: Colors.black,
//                       ),
//                       SizedBox(width: 10.w),
//                       SvgPicture.asset(
//                         'assets/icons/share_icon.svg',
//                         height: 24.h,
//                         width: 24.w,
//                         color: Colors.black,
//                       ),
//                       SizedBox(width: 10.w),
//                       SvgPicture.asset(
//                         'assets/icons/regenerate_icon.svg',
//                         height: 24.h,
//                         width: 24.w,
//                         color: Colors.black,
//                       ),
//                     ],
//                   ),
//                 );
//               }),
//               Obx(() {
//                 if (imageController.selectedImage.value == null) {
//                   return const SizedBox();
//                 }

//                 return TweenAnimationBuilder<double>(
//                   tween: Tween<double>(begin: 0.0, end: 1.0),
//                   duration: const Duration(milliseconds: 800),
//                   builder: (context, value, child) {
//                     return Opacity(
//                       opacity: value.clamp(0.0, 1.0),
//                       child: Transform.translate(
//                         offset: Offset(0, (1 - value) * 20),
//                         child: child,
//                       ),
//                     );
//                   },
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(height: 20.h),
//                       Text(
//                         "Customize Scene:",
//                         style: TextStyle(
//                           color: AppColors.primaryText,
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 10.h),
//                       Text(
//                         "Categories:",
//                         style: TextStyle(
//                           color: AppColors.primaryText,
//                           fontSize: 14.sp,
//                         ),
//                       ),
//                       SizedBox(height: 5.h),
//                       Row(
//                         children: [
//                           CustomCategoryBox(
//                               title: "Mhialst", color: Color(0xFF3B82F6)),
//                           SizedBox(width: 10.w),
//                           CustomCategoryBox(
//                               title: "Luxury", color: Color(0xFF8B5CF6)),
//                           SizedBox(width: 10.w),
//                           CustomCategoryBox(
//                               title: "Wooden", color: Color(0xFF92400E)),
//                         ],
//                       ),
//                       SizedBox(height: 10.h),
//                       Text(
//                         "Surface:",
//                         style: TextStyle(
//                           color: AppColors.primaryText,
//                           fontSize: 14.sp,
//                         ),
//                       ),
//                       SizedBox(height: 5.h),
//                       SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: [
//                             CustomShapeBox(iconData: Icons.crop_3_2),
//                             SizedBox(width: 10.w),
//                             CustomShapeBox(iconData: Icons.circle),
//                             SizedBox(width: 10.w),
//                             CustomShapeBox(iconData: Icons.change_history),
//                             SizedBox(width: 10.w),
//                             CustomShapeBox(iconData: Icons.hexagon),
//                           ],
//                         ),
//                       ),
//                       SizedBox(height: 10.h),
//                       Text(
//                         "Background:",
//                         style: TextStyle(
//                           color: AppColors.primaryText,
//                           fontSize: 14.sp,
//                         ),
//                       ),
//                       SizedBox(height: 5.h),
//                       SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: Row(
//                           children: [
//                             CustomBackgroundBox(
//                                 title: "Studio", color: Colors.white),
//                             SizedBox(width: 10.w),
//                             CustomBackgroundBox(
//                                 title: "Solid Color", color: Colors.white),
//                             SizedBox(width: 10.w),
//                             CustomBackgroundBox(
//                                 title: "Nature", color: Colors.white),
//                             SizedBox(width: 10.w),
//                             CustomBackgroundBox(
//                                 title: "Room", color: Colors.white),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               }),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

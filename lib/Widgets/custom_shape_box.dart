// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:renderly/Constant/colors.dart';

// class CustomShapeBox extends StatelessWidget {
//   final IconData iconData;

//   const CustomShapeBox({super.key, required this.iconData});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 50.h,
//       width: 100,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       child: Icon(
//         iconData,
//         size: 28.sp,
//         color: AppColors.primaryText,
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomCategoryBox extends StatelessWidget {
//   final String title;
//   final Color color;

//   const CustomCategoryBox(
//       {super.key, required this.title, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 50.h,
//       width: 100,
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.all(Radius.circular(10.r)),
//       ),
//       child: Center(
//         child: Text(
//           title,
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 14.sp,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }
// // lib/Widgets/custom_text_input.dart

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:renderly/Constant/colors.dart';

// class CustomTextInput extends StatelessWidget {
//   final TextEditingController controller;
//   final VoidCallback onSubmit;

//   const CustomTextInput({
//     super.key,
//     required this.controller,
//     required this.onSubmit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: controller,
//       style: TextStyle(
//         color: AppColors.primaryText,
//         fontSize: 14.sp,
//       ),
//       decoration: InputDecoration(
//         hintText: "Tell us what u want....",
//         hintStyle: TextStyle(
//           color: Colors.grey[600],
//           fontSize: 14.sp,
//         ),
//         filled: true,
//         fillColor: Colors.grey[200],
//         contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//         suffixIcon: IconButton(
//           icon: Icon(Icons.send, color: const Color(0xFF4F46E5)),
//           onPressed: onSubmit,
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12.r),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:renderly/Constant/colors.dart';

// class CustomBackgroundBox extends StatelessWidget {
//   final String title;
//   final Color color;

//   const CustomBackgroundBox(
//       {super.key, required this.title, required this.color});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 50.h,
//       width: 100,
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.all(Radius.circular(10.r)),
//       ),
//       child: Center(
//         child: Text(
//           title,
//           style: TextStyle(
//             color: AppColors.primaryText,
//             fontSize: 14.sp,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }
// // image_picker_bottom_sheet.dart

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:renderly/Constant/colors.dart';
// import 'package:renderly/Controllers/image_picker_controller.dart';

// class ImagePickerBottomSheet extends StatelessWidget {
//   final ImagePickerController imageController = Get.find();

//   ImagePickerBottomSheet({super.key});

//   void _pickImage(BuildContext context, ImageSource source) {
//     imageController.pickImage(source);
//     Navigator.pop(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16.0),
//       height: 180.0,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             "Pick an image",
//             style: TextStyle(
//               fontSize: 18.0,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           SizedBox(height: 20.0),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               // Camera Option
//               GestureDetector(
//                 onTap: () => _pickImage(context, ImageSource.camera),
//                 child: Column(
//                   children: [
//                     Icon(
//                       Icons.camera_alt,
//                       size: 40.0,
//                       color: AppColors.primaryText,
//                     ),
//                     SizedBox(height: 8.0),
//                     Text(
//                       "Camera",
//                       style: TextStyle(
//                         fontSize: 14.0,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               // Gallery Option
//               GestureDetector(
//                 onTap: () => _pickImage(context, ImageSource.gallery),
//                 child: Column(
//                   children: [
//                     Icon(
//                       Icons.image,
//                       size: 40.0,
//                       color: AppColors.primaryText,
//                     ),
//                     SizedBox(height: 8.0),
//                     Text(
//                       "Gallery",
//                       style: TextStyle(
//                         fontSize: 14.0,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomButton extends StatelessWidget {
//   final String text;
//   final VoidCallback onPressed;
//   final Color buttonColor;
//   final Color textColor;
//   final double borderRadius;

//   const CustomButton({
//     super.key,
//     required this.text,
//     required this.onPressed,
//     this.buttonColor = const Color(0xFF4F46E5),
//     this.textColor = Colors.white,
//     this.borderRadius = 12.0,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 48.h,
//       width: 180.w,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: buttonColor,
//           foregroundColor: textColor,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(borderRadius.r),
//           ),
//         ),
//         onPressed: onPressed,
//         child: Text(
//           text,
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.bold,
//             color: textColor,
//           ),
//         ),
//       ),
//     );
//   }
// }

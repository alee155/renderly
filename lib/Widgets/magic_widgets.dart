// magic_widgets.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:renderly/Controllers/magic_screen_controller.dart';

Widget categoryChip(String label, String section, RxString selectedValue,
    MagicScreenController controller) {
  return Obx(() {
    bool isSelected = selectedValue.value == label;
    return GestureDetector(
      onTap: () {
        print("Tapped on: $label");
        controller.selectItem(section, label);
      },
      child: Container(
        width: 100.w,
        height: 40.h,
        margin: EdgeInsets.only(right: 10.w),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  colors: [
                    Color(0xFF7199EF),
                    Color(0xFF40BFFF),
                    Color(0xFF438CFF),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                )
              : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(5.r),
          border: Border.all(color: Colors.blue, width: 2.w),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  });
}

Widget horizontalChips(List<String> labels, String section, RxString selected,
    MagicScreenController controller) {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    child: Row(
      children: labels
          .map((label) => categoryChip(label, section, selected, controller))
          .toList(),
    ),
  );
}

Widget buildSection(
    String title,
    List<String> options,
    RxBool isExpanded,
    Function toggleExpand,
    RxString selectedValue,
    MagicScreenController controller) {
  int mid = (options.length / 2).ceil();
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            icon: Obx(() => Icon(
                  isExpanded.value ? Icons.expand_less : Icons.expand_more,
                  color: isExpanded.value ? Colors.blue : Colors.white,
                )),
            onPressed: () {
              toggleExpand();
            },
          ),
        ],
      ),
      SizedBox(height: 5.h),
      horizontalChips(
          options.sublist(0, mid), title, selectedValue, controller),
      Obx(() => AnimatedOpacity(
            opacity: isExpanded.value ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: isExpanded.value
                ? Column(
                    children: [
                      SizedBox(height: 10.h),
                      horizontalChips(options.sublist(mid), title,
                          selectedValue, controller),
                    ],
                  )
                : const SizedBox(),
          )),
      SizedBox(height: 20.h),
    ],
  );
}

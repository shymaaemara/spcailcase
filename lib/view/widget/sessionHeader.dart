import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/color.dart';
import '../../controller/privateSessionController.dart';

class SessionHeader extends StatelessWidget {
  const SessionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PrivateSessionController>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "جلسة خاصة",
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Appcolor.red,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Obx(
                () => TextFormField(
              initialValue: controller.hijriDate.value,
              onChanged: (v) => controller.hijriDate.value = v,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: "التاريخ الهجري", // 🔹 نص إرشادي بدل الـ label
                hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey),
                prefixIcon: const Icon(Icons.date_range, color: Colors.grey),
                isDense: true,
                border: InputBorder.none,           // 🚀 إخفاء أي بوردر
                enabledBorder: InputBorder.none,    // 🚀 إخفاء البوردر العادي
                focusedBorder: InputBorder.none,    // 🚀 إخفاء البوردر عند التركيز
                contentPadding:
                const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

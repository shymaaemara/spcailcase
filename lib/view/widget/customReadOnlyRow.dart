import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../core/color.dart';

class CustomReadOnlyRow extends StatelessWidget {
  final String label;      // عنوان الحقل (مثل "الوقت /")
  final RxString value;    // القيمة المراد عرضها

  const CustomReadOnlyRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Appcolor.red,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Obx(
                  () => Text(
                value.value,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Appcolor.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

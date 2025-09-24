import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/color.dart';

class SessionField extends StatelessWidget {
  final String label;
  final RxString value;
  final bool readOnly;

  const SessionField({
    super.key,
    required this.label,
    required this.value,
    this.readOnly = false,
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
              "$label /",
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w800,
                color: Appcolor.red,
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Obx(
                  () => TextFormField(
                readOnly: readOnly,
                initialValue: value.value.isEmpty ? null : value.value,
                onChanged: (v) => value.value = v,
                decoration: const InputDecoration(
                  hintText: ".............................................", // 🔹 النقاط كنص إرشادي
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  border: InputBorder.none,          // 🚀 إخفاء أي بوردر
                  enabledBorder: InputBorder.none,   // 🚀 إخفاء البوردر في الحالة العادية
                  focusedBorder: InputBorder.none,   // 🚀 إخفاء البوردر عند الكتابة
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}

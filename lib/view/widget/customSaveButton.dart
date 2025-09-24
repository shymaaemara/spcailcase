import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/color.dart';

class CustomSaveButton extends StatelessWidget {
  final VoidCallback onPressed; // الإجراء عند الضغط على الزر
  final String text;            // نص الزر
  final IconData icon;          // الأيقونة

  const CustomSaveButton({
    super.key,
    required this.onPressed,
    this.text = "حفظ البيانات",
    this.icon = Icons.save,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Appcolor.red,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 3,
        ),
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.white),
        label: Text(
          text,
          style: TextStyle(
            fontSize: 18.sp,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

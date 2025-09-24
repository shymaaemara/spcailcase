import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../controller/privateSessionController.dart';
import '../../core/color.dart';
import '../widget/customReadOnlyRow.dart';
import '../widget/customSaveButton.dart';
import '../widget/sessionField.dart';

class PrivateSessionPage extends StatelessWidget {
  const PrivateSessionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PrivateSessionController>();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: DottedBorder(
            color: Appcolor.red,
            strokeWidth: 2,
            dashPattern: const [6, 4],
            borderType: BorderType.RRect,
            radius: const Radius.circular(12),
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔴 العنوان الرئيسي في الوسط
                  Center(
                    child: Text(
                      "جلسة خاصة",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: Appcolor.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 15.h),

                  /// 🧑‍⚕️ اسم المريض
                  TextFormField(
                    initialValue: controller.patientName.value,
                    onChanged: (v) => controller.patientName.value = v,
                    decoration: InputDecoration(
                      labelText: "اسم المريض",
                      hintText: "أدخل اسم المريض",
                      hintStyle: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: Appcolor.grey,
                      ),
                      labelStyle: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Appcolor.red,
                      ),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 10, horizontal: 10),
                      enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey,width: .5)),
                      focusedBorder: UnderlineInputBorder(
                          borderSide:
                          BorderSide(color: Appcolor.red, width: .5)),
                    ),
                  ),
                  SizedBox(height: 12.h),

                  /// 🗓️ التاريخ الهجري
                  Obx(
                        () => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextFormField(
                          initialValue: controller.hijriDate.value,
                          onChanged: (v) => controller.hijriDate.value = v,
                          decoration: InputDecoration(
                            labelText: "التاريخ الهجري",
                            hintText: "........",
                            hintStyle: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                              color: Appcolor.grey,
                            ),
                            labelStyle: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Appcolor.red,),
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            enabledBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey)),
                            focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                    color: Appcolor.red, width: .5)),
                          ),
                          textAlign: TextAlign.start,
                        ),
                        if (controller.lastHijriDate.value.isNotEmpty)
                          Padding(
                            padding: EdgeInsets.only(top: 5.h),
                            child: Text(
                              "آخر تاريخ تم إدخاله: ${controller.lastHijriDate.value}",
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 14),
                            ),
                          ),
                      ],
                    ),
                  ),

                 // const Divider(thickness: 1),
                  SizedBox(height: 12.h),

                  /// ✅ باقي الحقول
                  SessionField(
                      label: "اسم المرافق", value: controller.companionName),
                  SessionField(label: "صلة القرابة", value: controller.relation),
                  SessionField(label: "العدد", value: controller.count),
                  SessionField(label: "رقم الغرفة", value: controller.roomNumber),
                  SessionField(label: "القارئ", value: controller.reader),
                  SessionField(label: "اليوم", value: controller.day),
                  Obx(() => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            "الوقت /",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Appcolor.red,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: DropdownButtonFormField<String>(
                            style: TextStyle(fontSize: 15.sp,color: Appcolor.black,fontWeight: FontWeight.bold),
                            value: controller.time.value,
                            onChanged: (value) {
                              if (value != null) controller.time.value = value;
                            },
                            items: controller.availableTimes
                                .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                                .toList(),
                            decoration: const InputDecoration(
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),

                  SessionField(label: "المشرف", value: controller.supervisor),

                  SizedBox(height: 24.h),

                  /// ✅ زر الحفظ
                  CustomSaveButton(
                    onPressed: controller.saveData,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

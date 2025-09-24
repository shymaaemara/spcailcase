import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:specailcase/core/Approutes.dart'; // ✅ مكتبة الهجري

class PrivateSessionController extends GetxController {
  /// 🧑‍⚕️ بيانات الجلسة
  var patientName = ''.obs;
  var hijriDate = ''.obs;
  var lastHijriDate = ''.obs;

  var companionName = ''.obs;
  var relation = ''.obs;
  var count = ''.obs;
  var roomNumber = ''.obs;
  var reader = ''.obs;
  var day = ''.obs;

  /// ⏰ الوقت الافتراضي

  var supervisor = ''.obs;
  var availableTimes = [
    'بعد صلاه الظهر',
    'بعد صلاه المغرب مباشره',
    'بعد صلاه العشاء',
  ].obs;

  var time = 'بعد صلاه المغرب مباشره'.obs; // القيمة الافتراضية

  @override
  void onInit() {
    super.onInit();
    _setDefaultHijriDate();

  }

  /// ✅ تعيين التاريخ الهجري الافتراضي لليوم
  void _setDefaultHijriDate() {
    final today = HijriCalendar.now();
    hijriDate.value = "${today.hDay} / ${today.hMonth} / ${today.hYear} هـ";
  }

  /// 🗓️ اختيار التاريخ الهجري
  Future<void> pickHijriDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      final hijri = HijriCalendar.fromDate(picked);
      hijriDate.value = "${hijri.hDay} / ${hijri.hMonth} / ${hijri.hYear} هـ";
    }
  }

  /// ⏰ اختيار الوقت مع النص الافتراضي
  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      time.value =
      "${picked.format(context)} بعد صلاة الظهر"; // ✅ إضافة النص مباشرة
    }
  }

  /// 💾 حفظ البيانات محليًا باسم المريض
  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();

    if (patientName.value.isEmpty) {
      Get.snackbar("تنبيه", "الرجاء إدخال اسم المريض أولاً ❗",
          snackPosition: SnackPosition.BOTTOM);
      return;
    }

    String keyPrefix = "patient_${patientName.value}";

    await prefs.setString("${keyPrefix}_hijriDate", hijriDate.value);
    await prefs.setString("${keyPrefix}_lastHijriDate", hijriDate.value);
    await prefs.setString("${keyPrefix}_companionName", companionName.value);
    await prefs.setString("${keyPrefix}_relation", relation.value);
    await prefs.setString("${keyPrefix}_count", count.value);
    await prefs.setString("${keyPrefix}_roomNumber", roomNumber.value);
    await prefs.setString("${keyPrefix}_reader", reader.value);
    await prefs.setString("${keyPrefix}_day", day.value);
    await prefs.setString("${keyPrefix}_time", time.value);
    await prefs.setString("${keyPrefix}_supervisor", supervisor.value);

    lastHijriDate.value = hijriDate.value;

    Get.snackbar("تم الحفظ", "تم حفظ بيانات الجلسة بنجاح ✅",
        snackPosition: SnackPosition.BOTTOM);

    /// الانتقال لصفحة التفاصيل بعد الحفظ
    Future.delayed(const Duration(milliseconds: 500), () {
      Get.toNamed(
        Approutes.privateSessionDetailsPage,
        arguments: {"patientName": patientName.value},
      );
    });

  }



  /// 🔄 تحميل بيانات مريض عند إدخال اسمه
  Future<void> loadPatientData(String name) async {
    final prefs = await SharedPreferences.getInstance();

    String keyPrefix = "patient_$name";

    hijriDate.value = prefs.getString("${keyPrefix}_hijriDate") ?? hijriDate.value;
    lastHijriDate.value = prefs.getString("${keyPrefix}_lastHijriDate") ?? '';
    companionName.value = prefs.getString("${keyPrefix}_companionName") ?? '';
    relation.value = prefs.getString("${keyPrefix}_relation") ?? '';
    count.value = prefs.getString("${keyPrefix}_count") ?? '';
    roomNumber.value = prefs.getString("${keyPrefix}_roomNumber") ?? '';
    reader.value = prefs.getString("${keyPrefix}_reader") ?? '';
    day.value = prefs.getString("${keyPrefix}_day") ?? '';
    time.value = prefs.getString("${keyPrefix}_time") ?? 'بعد صلاه المغرب مباشره';
    supervisor.value = prefs.getString("${keyPrefix}_supervisor") ?? '';
  }

}

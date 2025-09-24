import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/privateSessionDetailsController.dart';
import '../../core/color.dart';

class PrivateSessionDetailsPage extends StatelessWidget {
  const PrivateSessionDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    /// ✅ استقبال البيانات القادمة من الصفحة السابقة
    final args = Get.arguments as Map<String, dynamic>?;
    final patientNameArg = args?['patientName'] ?? '';

    final controller = Get.put(PrivateSessionDetailsController());
    if (patientNameArg.isNotEmpty) {
      controller.loadData(patientNameArg); // ✅ تحميل البيانات من SharedPreferences
    }

    return Scaffold(
      backgroundColor: const Color(0xfff8f9fa),
      appBar: AppBar(
        title: const Text(
          "تفاصيل الجلسة الخاصة",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Appcolor.red,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(
              () => Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            shadowColor: Colors.black26,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(controller.patientName.value),
                  const SizedBox(height: 10),
                  const Divider(thickness: 1, color: Colors.grey),
                  const SizedBox(height: 10),
                  _buildDetailItem(Icons.date_range, "التاريخ الهجري", controller.hijriDate.value),
                  _buildDetailItem(Icons.person, "اسم المرافق", controller.companionName.value),
                  _buildDetailItem(Icons.family_restroom, "صلة القرابة", controller.relation.value),
                  _buildDetailItem(Icons.people, "عدد الأشخاص", controller.count.value),
                  _buildDetailItem(Icons.meeting_room, "رقم الغرفة", controller.roomNumber.value),
                  _buildDetailItem(Icons.menu_book, "القارئ", controller.reader.value),
                  _buildDetailItem(Icons.calendar_today, "اليوم", controller.day.value),
                  _buildDetailItem(Icons.access_time, "الوقت", controller.time.value),
                  _buildDetailItem(Icons.supervised_user_circle, "المشرف", controller.supervisor.value),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 🟥 تصميم رأس الكارت (اسم المريض)
  Widget _buildHeader(String name) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Appcolor.red.withOpacity(0.2),
          radius: 28,
          child: Icon(Icons.person, color: Appcolor.red, size: 30),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            name.isEmpty ? "اسم المريض غير متوفر" : name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  /// 🟥 عنصر تفاصيل مع أيقونة وعنوان وقيمة
  Widget _buildDetailItem(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Appcolor.red, size: 22),
          const SizedBox(width: 10),
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              value.isEmpty ? "-" : value,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

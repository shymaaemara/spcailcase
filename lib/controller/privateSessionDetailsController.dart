import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrivateSessionDetailsController extends GetxController {
  var patientName = ''.obs;
  var hijriDate = ''.obs;
  var companionName = ''.obs;
  var relation = ''.obs;
  var count = ''.obs;
  var roomNumber = ''.obs;
  var reader = ''.obs;
  var day = ''.obs;
  var time = ''.obs;
  var supervisor = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments["patientName"] != null) {
      patientName.value = Get.arguments["patientName"];
      loadData(patientName.value);
    }
  }

  /// ✅ تحميل البيانات المحفوظة لهذا المريض
  Future<void> loadData(String name) async {
    final prefs = await SharedPreferences.getInstance();
    String keyPrefix = "patient_$name";

    patientName.value = name;
    hijriDate.value = prefs.getString("${keyPrefix}_hijriDate") ?? '';
    companionName.value = prefs.getString("${keyPrefix}_companionName") ?? '';
    relation.value = prefs.getString("${keyPrefix}_relation") ?? '';
    count.value = prefs.getString("${keyPrefix}_count") ?? '';
    roomNumber.value = prefs.getString("${keyPrefix}_roomNumber") ?? '';
    reader.value = prefs.getString("${keyPrefix}_reader") ?? '';
    day.value = prefs.getString("${keyPrefix}_day") ?? '';
    time.value = prefs.getString("${keyPrefix}_time") ?? '';
    supervisor.value = prefs.getString("${keyPrefix}_supervisor") ?? '';
  }

}

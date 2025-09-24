

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../controller/privateSessionController.dart';



class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PrivateSessionController());
  }
}

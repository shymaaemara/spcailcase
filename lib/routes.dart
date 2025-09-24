
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:specailcase/view/screen/privateSessionDetailsPage.dart';
import 'package:specailcase/view/screen/privateSessionPage.dart';

import 'core/Approutes.dart';




List<GetPage>  routes = [
  ////////////users
  //GetPage(name: Approutes.Testview, page: () => Testvi()),
  GetPage(name: "/", page: () =>PrivateSessionPage()),
  GetPage(name: Approutes.privateSessionPage, page: () => PrivateSessionPage()),
  GetPage(name: Approutes.privateSessionDetailsPage, page: () => PrivateSessionDetailsPage()),
  ////////////////auth

];

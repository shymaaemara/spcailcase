import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:specailcase/routes.dart';
import 'package:specailcase/services/servieses.dart';
import 'package:specailcase/view/screen/privateSessionPage.dart';

import 'binding/Biniding.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await initailservieses();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        // designSize: const Size(375, 812), // Design size in Figma or Sketch (Width x Height)
        designSize: MediaQuery.of(context).size.width > 600
        ? const Size(834, 1194) // Adjust for tablets
        : const Size(393, 859), // Phone dimensions
    minTextAdapt: true,
    splitScreenMode: true,
    enableScaleWH: () => true,
    enableScaleText: () => true,

    // Use builder only if you need to use library outside ScreenUtilInit context
    builder: (context, child) {
    ScreenUtil.init(context);
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      home: const PrivateSessionPage(),
      locale: const Locale('ar'),
      getPages: routes,
    );
  });
}}

import 'package:final_project/routes/routes.dart' show AppRoutes, Routes;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show ScreenUtilInit;
import 'package:get/get_navigation/src/root/get_material_app.dart' show GetMaterialApp;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812), // TODO 360,690
        minTextAdapt: true,
        splitScreenMode: true,
        ensureScreenSize: true,
        useInheritedMediaQuery: true,
        builder: (_, w) => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale('en'),
          getPages: AppRoutes.routesPages,
          initialRoute: Routes.categories,
        ));
  }
}

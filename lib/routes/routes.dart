import 'package:final_project/ui/auth/login_screen.dart';
import 'package:final_project/ui/auth/register_screen.dart';
import 'package:final_project/ui/auth/splach_screen.dart';
import 'package:final_project/ui/auth/borading_screen.dart';
import 'package:final_project/ui/home/categories_screen.dart' show CategoriesScreen;
import 'package:final_project/ui/home/screen3.dart';
import 'package:get/get_navigation/src/routes/get_route.dart' show GetPage;

class AppRoutes {
  static final routesPages = [

    // TODO STARTED APP
    GetPage(
      name: Routes.splash,
      page: () => const SplashScreen(),
    ),


    GetPage(
      name: Routes.borading,
      page: () =>  BoradingScreen(),
    ),


    GetPage(
      name: Routes.login,
      page: () =>  LoginScreen(),
    ),


    GetPage(
      name: Routes.register,
      page: () =>  RegisterScreen(),
    ),



    GetPage(
      name: Routes.register,
      page: () =>  RegisterScreen(),
    ),

    GetPage(name: Routes.categories, page: () => CategoriesScreen()),
  ];
}

class Routes {
  // TODO STARTED APP
  static const splash = '/splash';
  static const borading = '/borading';
  static const login = '/login';
  static const register = '/register';
  static const homescreen = '/homescreen';
  static const categories = '/categories';


}
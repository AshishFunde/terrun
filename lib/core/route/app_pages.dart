import 'package:get/get.dart';
import 'package:terrun/core/route/approutes.dart';
// import 'package:terrun/core/routes/app_routes.dart';
import 'package:terrun/featured/login/login_screen.dart';
import 'package:terrun/featured/signup/signup_screen.dart';
import 'package:terrun/featured/home/home_screen.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.signup, page: () => const SignupScreen()),
    GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
    GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
  ];
}

import 'package:get/get.dart';
import 'package:latihan_api/bindings/login_binding.dart';
import 'package:latihan_api/bindings/premiere_table_binding.dart';
import 'package:latihan_api/pages/bottomnav.dart';
import 'package:latihan_api/pages/food_page.dart';
import 'package:latihan_api/pages/home_page.dart';
import 'package:latihan_api/pages/login_page.dart';
import 'package:latihan_api/pages/premiere_table_page.dart';
import 'package:latihan_api/pages/profile_page.dart';
import 'package:latihan_api/pages/register_page.dart';
import 'package:latihan_api/routes/routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.main, page: () => BottomNavExample()),
    GetPage(name: AppRoutes.home, page: () => HomePage()),
    GetPage(
      name: AppRoutes.premiereTable,
      page: () => PremiereTablePage(),
      binding: PremiereBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(name: AppRoutes.register, page: () => RegisterPage()),
    GetPage(name: AppRoutes.profile, page: () => ProfilePage()),
    GetPage(name: AppRoutes.food, page: () => FoodPage()),
    GetPage(name: AppRoutes.foodDetail, page: () => FoodPage()),
    GetPage(name: AppRoutes.foodEdit, page: () => FoodPage()),
  ];
}

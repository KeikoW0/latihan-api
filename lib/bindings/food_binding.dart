import 'package:get/get.dart';
import 'package:latihan_api/controllers/food_controller.dart';

class PremiereBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(FoodController());
  }
}

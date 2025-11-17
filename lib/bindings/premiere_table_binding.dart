import 'package:get/get.dart';
import 'package:latihan_api/controllers/premiere_table_controller.dart';

class PremiereBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PremiereTableController());
  }
}

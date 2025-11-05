import 'package:app_kesehatan/app/modules/dashboard/dashboard_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    // Inisialisasi DashboardController
    // 'lazy' berarti controller baru dibuat saat dibutuhkan
    Get.lazyPut<DashboardController>(
      () => DashboardController(),
    );
  }
}
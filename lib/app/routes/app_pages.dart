import 'package:app_kesehatan/app/modules/dashboard/dashboard_binding.dart';
import 'package:app_kesehatan/app/modules/dashboard/dashboard_view.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

part 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.DASHBOARD;

  static final routes = [
    GetPage(
      name: _paths.DASHBOARD,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
  ];
}
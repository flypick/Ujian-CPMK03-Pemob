import 'package:app_kesehatan/app/modules/dashboard/dashboard_controller.dart';
import 'package:app_kesehatan/app/modules/home/home_view.dart';
import 'package:app_kesehatan/app/modules/makanan/makanan_view.dart';
import 'package:app_kesehatan/app/modules/meditasi/meditasi_view.dart';
import 'package:app_kesehatan/app/modules/olahraga/olahraga_view.dart';
import 'package:app_kesehatan/app/modules/tentang/tentang_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class DashboardView extends GetView<DashboardController> {
  // Daftar halaman yang akan ditampilkan
  final List<Widget> pages = [
    HomeView(),
    MakananView(),
    OlahragaView(),
    MeditasiView(),
    TentangView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gunakan GetBuilder agar AppBar title bisa update
      appBar: AppBar(
        title: GetBuilder<DashboardController>(
          builder: (controller) {
            // Ambil judul dari controller
            return Text(controller.currentAppBarTitle);
          },
        ),
        centerTitle: true,
      ),

      // Gunakan Obx untuk body agar bisa reaktif
      body: Obx(
        () => IndexedStack(
          index: controller.tabIndex.value, // Indeks halaman sesuai tabIndex
          children: pages,
        ),
      ),

      // Gunakan Obx lagi untuk BottomNavigationBar
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.tabIndex.value,
          onTap: controller.changeTabIndex, // Panggil fungsi saat tab diklik
          type: BottomNavigationBarType.fixed, // Agar 5 item muat
          selectedItemColor: Colors.green.shade800,
          unselectedItemColor: Colors.grey.shade600,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.restaurant_menu),
              label: 'Makanan',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.fitness_center),
              label: 'Olahraga',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.self_improvement),
              label: 'Meditasi',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.info_outline),
              label: 'Tentang',
            ),
          ],
        ),
      ),
    );
  }
}
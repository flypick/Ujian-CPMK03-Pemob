import 'package:get/get.dart';

class DashboardController extends GetxController {
  // Variabel untuk menyimpan indeks tab yang sedang aktif
  var tabIndex = 0.obs;

  // Daftar judul AppBar sesuai dengan tab
  final List<String> aooBarTitles = [
    'Home - Motivasi',
    'Makanan Sehat',
    'Jadwal Olahraga',
    'Tips Meditasi',
    'Tentang Aplikasi',
  ];

  // Getter untuk mendapatkan judul AppBar saat ini
  String get currentAppBarTitle => aooBarTitles[tabIndex.value];

  // Fungsi untuk mengubah tab
  void changeTabIndex(int index) {
    tabIndex.value = index;
    update(); // Memberi tahu UI (AppBar title) untuk update
  }
}
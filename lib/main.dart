import 'package:app_kesehatan/app/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  // Sekarang kita menjalankan widget MyApp
  runApp(const MyApp());
}

// Ini adalah widget utama aplikasi Anda
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Pindahkan GetMaterialApp ke dalam build method ini
    return GetMaterialApp(
      title: "Aplikasi Kesehatan",
      debugShowCheckedModeBanner: false,
      initialRoute: AppPages.INITIAL, // Rute awal
      getPages: AppPages.routes, // Daftar semua halaman
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
    );
  }
}
import 'package:app_kesehatan/app/widgets/info_card.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: InfoCard(
          icon: Icons.lightbulb_outline,
          title: 'Motivasi Hidup Sehat',
          description:
              'Memulai adalah langkah tersulit, tetapi juga yang paling penting. Tubuh Anda adalah rumah Anda satu-satunya. Rawatlah dengan baik setiap hari!',
        ),
      ),
    );
  }
}
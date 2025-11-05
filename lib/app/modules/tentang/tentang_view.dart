import 'package:app_kesehatan/app/widgets/info_card.dart';
import 'package:flutter/material.dart';

class TentangView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: InfoCard(
          icon: Icons.phone_android,
          title: 'Tentang Aplikasi',
          description:
              'Aplikasi ini dibuat untuk membantu Anda melacak dan membangun kebiasaan hidup sehat setiap hari. Dibuat dengan Flutter dan GetX.',
        ),
      ),
    );
  }
}
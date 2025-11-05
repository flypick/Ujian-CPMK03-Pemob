import 'package:app_kesehatan/app/widgets/info_card.dart';
import 'package:flutter/material.dart';

class MakananView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: InfoCard(
          icon: Icons.local_dining,
          title: 'Menu Makanan Sehat',
          description:
              'Fokus pada makanan utuh: sayuran, buah-buahan, protein tanpa lemak, dan biji-bijian. Hindari makanan olahan dan gula berlebih untuk energi yang stabil.',
        ),
      ),
    );
  }
}
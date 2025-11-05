import 'package:app_kesehatan/app/widgets/info_card.dart';
import 'package:flutter/material.dart';

class OlahragaView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: InfoCard(
          icon: Icons.directions_run,
          title: 'Jadwal Olahraga',
          description:
              'Konsistensi adalah kunci. Coba alokasikan 30 menit setiap hari untuk aktivitas fisik, seperti berjalan cepat, bersepeda, atau yoga di rumah.',
        ),
      ),
    );
  }
}
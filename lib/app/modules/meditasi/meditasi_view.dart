import 'package:app_kesehatan/app/widgets/info_card.dart';
import 'package:flutter/material.dart';

class MeditasiView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: InfoCard(
          icon: Icons.spa,
          title: 'Tips Meditasi',
          description:
              'Temukan tempat tenang, duduk dengan nyaman, dan fokus pada napas Anda. Cukup 5-10 menit setiap pagi dapat mengurangi stres dan meningkatkan fokus.',
        ),
      ),
    );
  }
}
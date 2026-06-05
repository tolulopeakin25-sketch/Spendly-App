import 'package:flutter/material.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';

class PreferencesScreen extends StatelessWidget {
  const PreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PreferencesScreen'),
        backgroundColor: AppColors.background,
      ),
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'PreferencesScreen',
          style: AppTypography.h2,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';

class LinkedBanksScreen extends StatelessWidget {
  const LinkedBanksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LinkedBanksScreen'),
        backgroundColor: AppColors.background,
      ),
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'LinkedBanksScreen',
          style: AppTypography.h2,
        ),
      ),
    );
  }
}

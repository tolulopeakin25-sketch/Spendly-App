import 'package:flutter/material.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BudgetScreen'),
        backgroundColor: AppColors.background,
      ),
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'BudgetScreen',
          style: AppTypography.h2,
        ),
      ),
    );
  }
}

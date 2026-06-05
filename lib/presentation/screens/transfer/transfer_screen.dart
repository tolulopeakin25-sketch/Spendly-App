import 'package:flutter/material.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';

class TransferScreen extends StatelessWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TransferScreen'),
        backgroundColor: AppColors.background,
      ),
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'TransferScreen',
          style: AppTypography.h2,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ProfileScreen'),
        backgroundColor: AppColors.background,
      ),
      backgroundColor: AppColors.background,
      body: const Center(
        child: Text(
          'ProfileScreen',
          style: AppTypography.h2,
        ),
      ),
    );
  }
}

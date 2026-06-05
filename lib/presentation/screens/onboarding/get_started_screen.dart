import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/colors.dart';
import '../../../config/constants.dart';
import '../../../config/typography.dart';

/// GetStartedScreen - Landing screen after onboarding.
/// Shows branding and a single CTA to begin authentication.
class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Decorative background elements
            _buildDecorativeShapes(),

            // Main content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const Spacer(),

                  // Logo
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: AppColors.primary,
                    child: const Icon(
                      Icons.account_balance_wallet,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // App name
                  Text(
                    AppConstants.appName,
                    style: AppTypography.displayMedium.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Tagline
                  Text(
                    AppConstants.tagline,
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const Spacer(),

                  // Get Started button
                  ElevatedButton(
                    onPressed: () {
                      context.go(AppConstants.loginRoute);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                      elevation: 0,
                    ),
                    child: const Text('Get Started'),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds decorative positioned shapes in the background
  Widget _buildDecorativeShapes() {
    return Stack(
      children: [
        // Top-left decorative circle
        Positioned(
          top: -40,
          left: -40,
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.06),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // Top-right decorative circle
        Positioned(
          top: 60,
          right: -50,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // Money bill icon decoration (bottom-left)
        Positioned(
          bottom: 180,
          left: 20,
          child: Opacity(
            opacity: 0.08,
            child: Icon(
              Icons.attach_money,
              size: 60,
              color: AppColors.primaryDark,
            ),
          ),
        ),

        // Key icon decoration (bottom-right)
        Positioned(
          bottom: 200,
          right: 30,
          child: Opacity(
            opacity: 0.06,
            child: Icon(
              Icons.vpn_key,
              size: 50,
              color: AppColors.primaryDark,
            ),
          ),
        ),

        // Chart line shape (top-center)
        Positioned(
          top: 100,
          left: 0,
          right: 0,
          child: Center(
            child: Opacity(
              opacity: 0.05,
              child: CustomPaint(
                size: const Size(200, 60),
                painter: _ChartLinePainter(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Custom painter for a chart line decorative shape
class _ChartLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(0, size.height * 0.8)
      ..lineTo(size.width * 0.2, size.height * 0.6)
      ..lineTo(size.width * 0.4, size.height * 0.7)
      ..lineTo(size.width * 0.6, size.height * 0.3)
      ..lineTo(size.width * 0.8, size.height * 0.5)
      ..lineTo(size.width, size.height * 0.1);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

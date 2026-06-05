import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/colors.dart';
import '../../../config/constants.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      _ActionItem(
        icon: Icons.add_rounded,
        label: 'ADD\nEXPENSE',
        route: AppConstants.addExpenseRoute,
      ),
      _ActionItem(
        icon: Icons.send_rounded,
        label: 'TRANSFER',
        route: AppConstants.transferRoute,
      ),
      _ActionItem(
        icon: Icons.bar_chart_rounded,
        label: 'INSIGHTS',
        route: AppConstants.aiInsightsRoute,
      ),
      _ActionItem(
        icon: Icons.grid_view_rounded,
        label: 'MORE',
        route: AppConstants.moreOptionsRoute,
      ),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: actions
          .map(
            (action) => _ActionButton(
              icon: action.icon,
              label: action.label,
              onTap: () => context.go(action.route),
            ),
          )
          .toList(),
    );
  }
}

class _ActionItem {
  final IconData icon;
  final String label;
  final String route;

  _ActionItem({
    required this.icon,
    required this.label,
    required this.route,
  });
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              fontFamily: 'Inter',
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

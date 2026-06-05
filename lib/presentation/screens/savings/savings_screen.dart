import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';
import '../../../core/utils/mock_data.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/savings_goal_model.dart';

class SavingsScreen extends StatefulWidget {
  const SavingsScreen({super.key});

  @override
  State<SavingsScreen> createState() => _SavingsScreenState();
}

class _SavingsScreenState extends State<SavingsScreen> {
  late List<SavingsGoalModel> _goals;

  @override
  void initState() {
    super.initState();
    _goals = MockData.savingsGoals;
  }

  double get _totalSaved => _goals.fold(0, (sum, g) => sum + g.currentAmount);
  double get _totalTarget => _goals.fold(0, (sum, g) => sum + g.targetAmount);
  double get _overallProgress => _totalTarget > 0 ? (_totalSaved / _totalTarget * 100).clamp(0, 100) : 0;

  IconData _getGoalIcon(String? iconName) {
    switch (iconName) {
      case 'laptop':
        return LucideIcons.laptop;
      case 'plane':
        return LucideIcons.plane;
      case 'shield':
        return LucideIcons.shield;
      case 'gamepad_2':
        return LucideIcons.gamepad2;
      default:
        return LucideIcons.target;
    }
  }

  Color _getGoalIconColor(String? iconName) {
    switch (iconName) {
      case 'laptop':
        return AppColors.info;
      case 'plane':
        return AppColors.primary;
      case 'shield':
        return AppColors.success;
      case 'gamepad_2':
        return AppColors.entertainment;
      default:
        return AppColors.primary;
    }
  }

  String _getStatusText(double percentage) {
    if (percentage >= 100) return 'GOAL REACHED!';
    if (percentage >= 80) return 'ALMOST THERE!';
    if (percentage >= 50) return '${percentage.toInt()}% COMPLETE';
    return '${percentage.toInt()}% COMPLETE';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Savings Goals',
                              style: AppTypography.h2,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "You're doing great, Alex! 🚀",
                              style: AppTypography.body.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(LucideIcons.slidersHorizontal),
                          color: AppColors.textPrimary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Total Saved Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceDark,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TOTAL SAVED',
                            style: AppTypography.caption.copyWith(
                              color: AppColors.textSecondary,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            CurrencyFormatter.format(_totalSaved),
                            style: AppTypography.balance.copyWith(fontSize: 40),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceDarkLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${_overallProgress.toInt()}% OF MONTHLY GOAL REACHED',
                                  style: AppTypography.caption.copyWith(
                                    color: AppColors.textOnDark,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Active Goals Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Active Goals',
                          style: AppTypography.h3,
                        ),
                        Text(
                          '${_goals.length} TOTAL',
                          style: AppTypography.caption.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            // Goals List
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final goal = _goals[index];
                  final percentage = goal.percentage;
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadow,
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: _getGoalIconColor(goal.iconName)
                                      .withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  _getGoalIcon(goal.iconName),
                                  color: _getGoalIconColor(goal.iconName),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      goal.name,
                                      style: AppTypography.bodyLarge.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.background,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        goal.category.toUpperCase(),
                                        style: AppTypography.caption.copyWith(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    CurrencyFormatter.format(goal.currentAmount),
                                    style: AppTypography.bodyLarge.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    'of ${CurrencyFormatter.format(goal.targetAmount)}',
                                    style: AppTypography.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: percentage / 100,
                              backgroundColor: AppColors.divider,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.primary,
                              ),
                              minHeight: 6,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              _getStatusText(percentage),
                              style: AppTypography.caption.copyWith(
                                color: percentage >= 80
                                    ? AppColors.success
                                    : AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: _goals.length,
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 80)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

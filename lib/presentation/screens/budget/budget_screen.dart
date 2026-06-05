import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';
import '../../../config/constants.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/mock_data.dart';
import '../../../data/models/budget_model.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<BudgetModel> _filteredBudgets = [];

  @override
  void initState() {
    super.initState();
    _filteredBudgets = MockData.budgets;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredBudgets = MockData.budgets.where((b) {
        return b.category.toLowerCase().contains(query);
      }).toList();
    });
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'food & drinks':
      case 'food':
        return AppColors.food;
      case 'transport':
        return AppColors.transport;
      case 'shopping':
        return AppColors.shopping;
      case 'bills':
        return AppColors.bills;
      case 'entertainment':
        return AppColors.entertainment;
      case 'leisure':
        return AppColors.leisure;
      case 'books':
        return AppColors.books;
      default:
        return AppColors.primary;
    }
  }

  IconData _getCategoryIcon(String iconName) {
    switch (iconName) {
      case 'utensils':
        return LucideIcons.utensils;
      case 'gamepad_2':
        return LucideIcons.gamepad2;
      case 'bus':
        return LucideIcons.bus;
      case 'book_open':
        return LucideIcons.bookOpen;
      case 'receipt':
        return LucideIcons.receipt;
      case 'coffee':
        return LucideIcons.coffee;
      case 'shopping_bag':
        return LucideIcons.shoppingBag;
      case 'film':
        return LucideIcons.film;
      case 'music':
        return LucideIcons.music;
      case 'zap':
        return LucideIcons.zap;
      default:
        return LucideIcons.circle;
    }
  }

  double get _totalBudget => MockData.budgets.fold(0, (sum, b) => sum + b.limit);
  double get _totalSpent => MockData.budgets.fold(0, (sum, b) => sum + b.spent);
  double get _budgetPercentage => _totalBudget > 0 ? _totalSpent / _totalBudget : 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Budget Tracker',
          style: AppTypography.h3,
        ),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.slidersHorizontal),
            onPressed: () {
              // TODO: Show filter bottom sheet
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Monthly Budget Card
              _buildMonthlyBudgetCard(),
              const SizedBox(height: 24),
              // Search bar
              _buildSearchBar(),
              const SizedBox(height: 24),
              // Category Spending Header
              _buildSectionHeader(),
              const SizedBox(height: 16),
              // Budget Categories List
              _buildBudgetList(),
              const SizedBox(height: 80), // Space for FAB
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppConstants.addBudgetRoute),
        backgroundColor: AppColors.primary,
        shape: const CircleBorder(),
        child: const Icon(LucideIcons.plus, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildMonthlyBudgetCard() {
    final percentage = _budgetPercentage.clamp(0.0, 1.0);

    return Container(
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
            'MONTHLY BUDGET LIMIT',
            style: AppTypography.caption.copyWith(
              color: AppColors.textSecondary,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${CurrencyFormatter.format(_totalSpent)} / ${CurrencyFormatter.format(_totalBudget)}',
            style: AppTypography.balance.copyWith(fontSize: 28),
          ),
          const SizedBox(height: 16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: const Color(0xFF333344),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${(percentage * 100).toInt()}% of budget used',
            style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 20),
          // Edit Budget Button
          OutlinedButton(
            onPressed: () => context.push(AppConstants.addBudgetRoute),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white),
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              textStyle: AppTypography.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            child: const Text('Edit Budget'),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search budget categories...',
          hintStyle: AppTypography.body.copyWith(color: AppColors.textMuted),
          prefixIcon: const Icon(LucideIcons.search, color: AppColors.textSecondary),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildSectionHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Category Spending',
          style: AppTypography.h4,
        ),
        Text(
          'THIS MONTH',
          style: AppTypography.caption.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildBudgetList() {
    if (_filteredBudgets.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            'No budget categories found',
            style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _filteredBudgets.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final budget = _filteredBudgets[index];
        return _buildBudgetItem(budget);
      },
    );
  }

  Widget _buildBudgetItem(BudgetModel budget) {
    final categoryColor = _getCategoryColor(budget.category);
    final iconData = _getCategoryIcon(budget.iconName ?? 'circle');
    final percentage = budget.percentage.clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Category icon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: categoryColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  iconData,
                  color: categoryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              // Category name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      budget.category,
                      style: AppTypography.bodyLarge.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${CurrencyFormatter.format(budget.spent)} / ${CurrencyFormatter.format(budget.limit)}',
                      style: AppTypography.bodySmall,
                    ),
                  ],
                ),
              ),
              // Percentage
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: percentage >= 0.8
                      ? AppColors.error.withOpacity(0.1)
                      : categoryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${(percentage * 100).toInt()}%',
                  style: AppTypography.bodySmall.copyWith(
                    color: percentage >= 0.8 ? AppColors.error : categoryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Mini progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              backgroundColor: AppColors.divider,
              valueColor: AlwaysStoppedAnimation<Color>(
                percentage >= 1.0 ? AppColors.error : categoryColor,
              ),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}

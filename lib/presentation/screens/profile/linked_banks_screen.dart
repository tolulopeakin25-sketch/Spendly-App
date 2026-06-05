import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../config/colors.dart';
import '../../../config/typography.dart';
import '../../../core/utils/mock_data.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/bank_account_model.dart';

class LinkedBanksScreen extends StatefulWidget {
  const LinkedBanksScreen({super.key});

  @override
  State<LinkedBanksScreen> createState() => _LinkedBanksScreenState();
}

class _LinkedBanksScreenState extends State<LinkedBanksScreen> {
  late List<BankAccountModel> _banks;

  @override
  void initState() {
    super.initState();
    _banks = MockData.linkedBanks;
  }

  Color _getBankDotColor(String bankName) {
    switch (bankName.toLowerCase()) {
      case 'chase bank':
        return const Color(0xFF117ACA);
      case 'wells fargo':
        return const Color(0xFFD71E28);
      default:
        return AppColors.primary;
    }
  }

  IconData _getBankIcon(String bankName) {
    switch (bankName.toLowerCase()) {
      case 'chase bank':
        return LucideIcons.building2;
      case 'wells fargo':
        return LucideIcons.landmark;
      default:
        return LucideIcons.building;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(LucideIcons.chevronLeft),
          color: AppColors.textPrimary,
        ),
        title: Text(
          'Linked Banks',
          style: AppTypography.h3,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Card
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
                        '${_banks.length} Connected Accounts',
                        style: AppTypography.h4.copyWith(
                          color: AppColors.textOnDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Managing your data sources',
                        style: AppTypography.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                // Connected Accounts Section
                Text(
                  'CONNECTED ACCOUNTS',
                  style: AppTypography.caption.copyWith(
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 12),
                // Bank Account Cards
                ..._banks.map((bank) => _buildBankCard(bank)),
                const SizedBox(height: 24),
                // Add New Bank Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      LucideIcons.plus,
                      color: AppColors.primary,
                    ),
                    label: Text(
                      'ADD NEW BANK',
                      style: AppTypography.button.copyWith(
                        color: AppColors.primary,
                        fontSize: 14,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBankCard(BankAccountModel bank) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: _getBankDotColor(bank.bankName).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getBankIcon(bank.bankName),
                  color: _getBankDotColor(bank.bankName),
                  size: 24,
                ),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: _getBankDotColor(bank.bankName),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.surface,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      bank.bankName,
                      style: AppTypography.bodyLarge.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (bank.isPrimary) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          'PRIMARY',
                          style: AppTypography.caption.copyWith(
                            color: AppColors.primary,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${bank.accountType} \u2022\u2022\u2022\u2022 ${bank.accountNumber}',
                  style: AppTypography.bodySmall,
                ),
              ],
            ),
          ),
          Icon(
            LucideIcons.chevronRight,
            color: AppColors.textMuted,
            size: 20,
          ),
        ],
      ),
    );
  }
}

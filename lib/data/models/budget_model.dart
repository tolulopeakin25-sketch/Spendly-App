enum BudgetPeriod { monthly, weekly, yearly }

class BudgetModel {
  final String id;
  final String userId;
  final String category;
  final double limit;
  final double spent;
  final BudgetPeriod period;
  final bool alertEnabled;
  final double alertThreshold;
  final String? note;
  final String? iconName;

  BudgetModel({
    required this.id,
    required this.userId,
    required this.category,
    required this.limit,
    this.spent = 0,
    this.period = BudgetPeriod.monthly,
    this.alertEnabled = true,
    this.alertThreshold = 0.8,
    this.note,
    this.iconName,
  });

  double get percentage => limit > 0 ? spent / limit : 0;
  double get remaining => limit - spent;
  bool get isOverBudget => spent > limit;
  bool get isNearLimit => percentage >= alertThreshold;

  factory BudgetModel.fromJson(Map<String, dynamic> json) {
    return BudgetModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      category: json['category'] as String,
      limit: (json['limit'] as num).toDouble(),
      spent: (json['spent'] as num).toDouble(),
      period: BudgetPeriod.values.firstWhere(
        (e) => e.name == json['period'],
        orElse: () => BudgetPeriod.monthly,
      ),
      alertEnabled: json['alertEnabled'] as bool? ?? true,
      alertThreshold: (json['alertThreshold'] as num?)?.toDouble() ?? 0.8,
      note: json['note'] as String?,
      iconName: json['iconName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'category': category,
      'limit': limit,
      'spent': spent,
      'period': period.name,
      'alertEnabled': alertEnabled,
      'alertThreshold': alertThreshold,
      'note': note,
      'iconName': iconName,
    };
  }

  BudgetModel copyWith({
    String? id,
    String? userId,
    String? category,
    double? limit,
    double? spent,
    BudgetPeriod? period,
    bool? alertEnabled,
    double? alertThreshold,
    String? note,
    String? iconName,
  }) {
    return BudgetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      category: category ?? this.category,
      limit: limit ?? this.limit,
      spent: spent ?? this.spent,
      period: period ?? this.period,
      alertEnabled: alertEnabled ?? this.alertEnabled,
      alertThreshold: alertThreshold ?? this.alertThreshold,
      note: note ?? this.note,
      iconName: iconName ?? this.iconName,
    );
  }
}

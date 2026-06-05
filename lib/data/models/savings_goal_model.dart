class SavingsGoalModel {
  final String id;
  final String userId;
  final String name;
  final String category;
  final double targetAmount;
  final double currentAmount;
  final DateTime? deadline;
  final String? iconName;

  SavingsGoalModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.category,
    required this.targetAmount,
    this.currentAmount = 0,
    this.deadline,
    this.iconName,
  });

  double get progress => targetAmount > 0 ? currentAmount / targetAmount : 0;
  double get remaining => targetAmount - currentAmount;
  double get percentage => (progress * 100).clamp(0, 100);
  bool get isComplete => currentAmount >= targetAmount;

  factory SavingsGoalModel.fromJson(Map<String, dynamic> json) {
    return SavingsGoalModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      targetAmount: (json['targetAmount'] as num).toDouble(),
      currentAmount: (json['currentAmount'] as num?)?.toDouble() ?? 0,
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'] as String)
          : null,
      iconName: json['iconName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'category': category,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      'deadline': deadline?.toIso8601String(),
      'iconName': iconName,
    };
  }

  SavingsGoalModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? category,
    double? targetAmount,
    double? currentAmount,
    DateTime? deadline,
    String? iconName,
  }) {
    return SavingsGoalModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      category: category ?? this.category,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      deadline: deadline ?? this.deadline,
      iconName: iconName ?? this.iconName,
    );
  }
}

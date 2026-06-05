import 'package:flutter/material.dart';

enum TransactionType { expense, income, transfer }

class TransactionModel {
  final String id;
  final String userId;
  final String title;
  final String? description;
  final double amount;
  final TransactionType type;
  final String category;
  final DateTime date;
  final String? iconName;
  final Color? iconColor;

  TransactionModel({
    required this.id,
    required this.userId,
    required this.title,
    this.description,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.iconName,
    this.iconColor,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      amount: (json['amount'] as num).toDouble(),
      type: TransactionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => TransactionType.expense,
      ),
      category: json['category'] as String,
      date: DateTime.parse(json['date'] as String),
      iconName: json['iconName'] as String?,
      iconColor: json['iconColor'] != null
          ? Color(json['iconColor'] as int)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'description': description,
      'amount': amount,
      'type': type.name,
      'category': category,
      'date': date.toIso8601String(),
      'iconName': iconName,
      'iconColor': iconColor?.value,
    };
  }

  TransactionModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    double? amount,
    TransactionType? type,
    String? category,
    DateTime? date,
    String? iconName,
    Color? iconColor,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      category: category ?? this.category,
      date: date ?? this.date,
      iconName: iconName ?? this.iconName,
      iconColor: iconColor ?? this.iconColor,
    );
  }
}

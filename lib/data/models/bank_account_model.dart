class BankAccountModel {
  final String id;
  final String userId;
  final String bankName;
  final String accountType;
  final String accountNumber;
  final bool isPrimary;
  final double balance;
  final String? logoUrl;

  BankAccountModel({
    required this.id,
    required this.userId,
    required this.bankName,
    required this.accountType,
    required this.accountNumber,
    this.isPrimary = false,
    this.balance = 0,
    this.logoUrl,
  });

  String get maskedNumber => '**** ${accountNumber.substring(accountNumber.length - 4)}';

  factory BankAccountModel.fromJson(Map<String, dynamic> json) {
    return BankAccountModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      bankName: json['bankName'] as String,
      accountType: json['accountType'] as String,
      accountNumber: json['accountNumber'] as String,
      isPrimary: json['isPrimary'] as bool? ?? false,
      balance: (json['balance'] as num?)?.toDouble() ?? 0,
      logoUrl: json['logoUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'bankName': bankName,
      'accountType': accountType,
      'accountNumber': accountNumber,
      'isPrimary': isPrimary,
      'balance': balance,
      'logoUrl': logoUrl,
    };
  }
}

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String? photoUrl;
  final String? university;
  final DateTime? dateOfBirth;
  final String? phoneNumber;
  final String memberSince;
  final String? membershipTier;
  final double totalBalance;
  final double monthlySpent;
  final double monthlyBudget;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    this.photoUrl,
    this.university,
    this.dateOfBirth,
    this.phoneNumber,
    this.memberSince = '',
    this.membershipTier = 'Standard',
    this.totalBalance = 0,
    this.monthlySpent = 0,
    this.monthlyBudget = 2000,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      photoUrl: json['photoUrl'] as String?,
      university: json['university'] as String?,
      dateOfBirth: json['dateOfBirth'] != null
          ? DateTime.parse(json['dateOfBirth'] as String)
          : null,
      phoneNumber: json['phoneNumber'] as String?,
      memberSince: json['memberSince'] as String? ?? '',
      membershipTier: json['membershipTier'] as String? ?? 'Standard',
      totalBalance: (json['totalBalance'] as num?)?.toDouble() ?? 0,
      monthlySpent: (json['monthlySpent'] as num?)?.toDouble() ?? 0,
      monthlyBudget: (json['monthlyBudget'] as num?)?.toDouble() ?? 2000,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'university': university,
      'dateOfBirth': dateOfBirth?.toIso8601String(),
      'phoneNumber': phoneNumber,
      'memberSince': memberSince,
      'membershipTier': membershipTier,
      'totalBalance': totalBalance,
      'monthlySpent': monthlySpent,
      'monthlyBudget': monthlyBudget,
    };
  }

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? photoUrl,
    String? university,
    DateTime? dateOfBirth,
    String? phoneNumber,
    String? memberSince,
    String? membershipTier,
    double? totalBalance,
    double? monthlySpent,
    double? monthlyBudget,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      university: university ?? this.university,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      memberSince: memberSince ?? this.memberSince,
      membershipTier: membershipTier ?? this.membershipTier,
      totalBalance: totalBalance ?? this.totalBalance,
      monthlySpent: monthlySpent ?? this.monthlySpent,
      monthlyBudget: monthlyBudget ?? this.monthlyBudget,
    );
  }
}

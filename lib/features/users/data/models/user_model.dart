import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.role,
    required super.createdAt,
    required super.balance,
  });

  // Convert from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Safe parse balance (int -> double, null -> 0.0)
    final rawBalance = json['balance'];
    final double balanceValue = (rawBalance is int)
        ? rawBalance.toDouble()
        : (rawBalance is double ? rawBalance : 0.0);

    // Safe parse createdAt (nếu API trả string không chuẩn ISO)
    final createdAtJson = json['created_at'];
    final String created =
        createdAtJson is String ? DateTime.parse(createdAtJson).toString() : "";

    return UserModel(
      id: json['user_id'] ?? 0,
      name: json['full_name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      createdAt: created,
      balance: balanceValue,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'user_id': id,
      'full_name': name,
      'email': email,
      'role': role,
      'created_at': createdAt,
      'balance': balance,
    };
  }

  @override
  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    String? createdAt,
    double? balance,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      balance: balance ?? this.balance,
    );
  }
}

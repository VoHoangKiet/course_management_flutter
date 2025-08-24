class User {
  final int id;
  final String name;
  final String email;
  final String role;
  final String createdAt;
  final double balance;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.createdAt,
    required this.balance,
  });

  // Convert from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    // Safe parse balance (int -> double, null -> 0.0)
    final rawBalance = json['balance'];
    final double balanceValue = (rawBalance is int)
        ? rawBalance.toDouble()
        : (rawBalance is double ? rawBalance : 0.0);

    // Safe parse createdAt (nếu API trả string không chuẩn ISO)
    final createdAtJson = json['created_at'];
    final String created =
        createdAtJson is String ? DateTime.parse(createdAtJson).toString() : "";

    return User(
      id: json['user_id'] ?? 0,
      name: json['full_name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      createdAt: created,
      balance: balanceValue,
    );
  }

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

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    String? createdAt,
    double? balance,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      balance: balance ?? this.balance,
    );
  }

  @override
  String toString() {
    return 'User{id: $id, name: $name, email: $email, role: $role, balance: $balance, createdAt: $createdAt}';
  }
}

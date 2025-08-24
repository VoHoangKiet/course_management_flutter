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

  @override
  String toString() {
    return 'User{id: $id, name: $name, email: $email, role: $role, balance: $balance, createdAt: $createdAt}';
  }
}

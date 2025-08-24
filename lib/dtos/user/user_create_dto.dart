class UserCreateDto {
  final String name;
  final String email;
  final String role;
  final String password;

  UserCreateDto({
    required this.name,
    required this.email,
    required this.role,
    required this.password,
  });

  factory UserCreateDto.fromJson(Map<String, dynamic> json) {
    return UserCreateDto(
        name: json['fullName'],
        email: json['email'],
        role: json['role'],
        password: json['password']);
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'role': role,
        'password': password,
      };
}

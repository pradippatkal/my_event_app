class UserModel {
  final String id;
   String name;
  final String email;
  final String role;
  final String password;

  UserModel({
    required this.id,
     required this.name,
    required this.email,
    required this.role,
    required this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      password: json['password'] ?? '',
    );
  }
}

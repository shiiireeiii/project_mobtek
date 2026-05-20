class UserModel {
  final int id;
  final String name;
  final String email;
  final String role;
  final String? nis;

  UserModel(
      {required this.id,
      required this.name,
      required this.email,
      required this.role,
      this.nis});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      nis: json['nis'],
    );
  }
}

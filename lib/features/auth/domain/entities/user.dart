class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String token;
  final String? avatar;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
    this.avatar,
  });
}
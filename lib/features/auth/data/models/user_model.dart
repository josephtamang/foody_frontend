import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required String id,
    required String name,
    required String email,
    required String role,
    required String token,
    String? avatar,
  }) : super(
          id: id,
          name: name,
          email: email,
          role: role,
          token: token,
          avatar: avatar,
        );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // The backend returns { success, token, user: { _id, name, email, role, avatar } }
    final userData = json['user'];
    if (userData == null) {
      throw 'User data missing in response';
    }
    return UserModel(
      id: userData['_id'] ?? userData['id'] ?? '',
      name: userData['name'] ?? '',
      email: userData['email'] ?? '',
      role: userData['role'] ?? 'customer',
      token: json['token'] ?? '',
      avatar: userData['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        'avatar': avatar,
      },
    };
  }
}
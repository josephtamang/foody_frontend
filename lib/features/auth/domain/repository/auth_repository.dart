import 'dart:typed_data';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password);
  Future<User> signup(String name, String email, String password);
  Future<User> updateProfile(String name, String email);
  Future<void> updatePassword(String currentPassword, String newPassword);
  Future<User> updateAvatar(String imagePath, Uint8List fileBytes, String fileName);
  Future<User> getCurrentUser();
}

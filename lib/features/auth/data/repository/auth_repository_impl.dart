import 'dart:typed_data';
import '../../domain/entities/user.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<User> login(String email, String password) {
    return remoteDataSource.login(email, password);
  }

  @override
  Future<User> signup(String name, String email, String password) {
    return remoteDataSource.signup(name, email, password);
  }

  @override
  Future<User> updateProfile(String name, String email) {
    return remoteDataSource.updateProfile(name, email);
  }

  @override
  Future<void> updatePassword(String currentPassword, String newPassword) {
    return remoteDataSource.updatePassword(currentPassword, newPassword);
  }

  @override
  Future<User> updateAvatar(String imagePath, Uint8List fileBytes, String fileName) {
    return remoteDataSource.updateAvatar(imagePath, fileBytes, fileName);
  }

  @override
  Future<User> getCurrentUser() {
    return remoteDataSource.getCurrentUser();
  }
}

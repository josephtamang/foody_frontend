import 'dart:typed_data';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSource({required this.apiClient});

  Future<UserModel> login(String email, String password) async {
    final response = await apiClient.post(
      "/auth/login",
      {
        "email": email,
        "password": password,
      },
    );

    return UserModel.fromJson(response);
  }

  Future<UserModel> signup(
      String name, String email, String password) async {
    final response = await apiClient.post(
      "/auth/register",
      {
        "name": name,
        "email": email,
        "password": password,
      },
    );

    return UserModel.fromJson(response);
  }

  Future<UserModel> updateProfile(String name, String email) async {
    final response = await apiClient.put(
      "/auth/me",
      {
        "name": name,
        "email": email,
      },
      includeAuth: true,
    );

    return UserModel.fromJson(response);
  }

  Future<void> updatePassword(String currentPassword, String newPassword) async {
    await apiClient.put(
      "/auth/update-password",
      {
        "currentPassword": currentPassword,
        "newPassword": newPassword,
      },
      includeAuth: true,
    );
  }

  Future<UserModel> updateAvatar(String imagePath, Uint8List fileBytes, String fileName) async {
    final response = await apiClient.uploadFile(
      "/auth/me/avatar",
      imagePath,
      fieldName: 'avatar',
      fileBytes: fileBytes,
      fileName: fileName,
      includeAuth: true,
    );

    return UserModel.fromJson(response);
  }

  Future<UserModel> getCurrentUser() async {
    final response = await apiClient.get(
      "/auth/me",
      includeAuth: true,
    );

    return UserModel.fromJson(response);
  }
}

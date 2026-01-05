import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/usecases/login.dart';
import '../../domain/usecases/signup.dart';
import '../../domain/usecases/update_profile.dart';
import '../../domain/usecases/update_password.dart';
import '../../domain/usecases/update_avatar.dart';
import '../../domain/entities/user.dart';

class AuthProvider extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final UpdatePasswordUseCase updatePasswordUseCase;
  final UpdateAvatarUseCase updateAvatarUseCase;

  bool _isBusy = false;
  bool get isBusy => _isBusy;

  User? _user;
  User? get user => _user;

  AuthProvider({
    required this.loginUseCase,
    required this.signupUseCase,
    required this.updateProfileUseCase,
    required this.updatePasswordUseCase,
    required this.updateAvatarUseCase,
  });

  Future<void> login({
    required String email,
    required String password,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isBusy = true;
      notifyListeners();

      final result = await loginUseCase(email, password);

      _user = result;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", result.token);

      onSuccess();
    } catch (e) {
      onError(e.toString());
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isBusy = true;
      notifyListeners();

      final result = await signupUseCase(name, email, password);

      _user = result;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", result.token);

      onSuccess();
    } catch (e) {
      onError(e.toString());
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isBusy = true;
      notifyListeners();

      final result = await updateProfileUseCase(name, email);

      _user = result;

      onSuccess();
    } catch (e) {
      onError(e.toString());
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> updatePassword({
    required String currentPassword,
    required String newPassword,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isBusy = true;
      notifyListeners();

      await updatePasswordUseCase(currentPassword, newPassword);

      onSuccess();
    } catch (e) {
      onError(e.toString());
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }

  Future<void> updateAvatar({
    required String imagePath,
    required Uint8List fileBytes,
    required String fileName,
    required Function onSuccess,
    required Function(String) onError,
  }) async {
    try {
      _isBusy = true;
      notifyListeners();

      final result = await updateAvatarUseCase(imagePath, fileBytes, fileName);

      _user = result;

      onSuccess();
    } catch (e) {
      onError(e.toString());
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }
}

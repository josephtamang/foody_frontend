import 'dart:typed_data';
import '../repository/auth_repository.dart';
import '../entities/user.dart';

class UpdateAvatarUseCase {
  final AuthRepository repository;

  UpdateAvatarUseCase(this.repository);

  Future<User> call(String imagePath, Uint8List fileBytes, String fileName) {
    return repository.updateAvatar(imagePath, fileBytes, fileName);
  }
}

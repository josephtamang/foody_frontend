import '../repository/auth_repository.dart';

class UpdatePasswordUseCase {
  final AuthRepository repository;

  UpdatePasswordUseCase(this.repository);

  Future<void> call(String currentPassword, String newPassword) {
    return repository.updatePassword(currentPassword, newPassword);
  }
}

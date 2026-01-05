import '../repository/auth_repository.dart';
import '../entities/user.dart';

class UpdateProfileUseCase {
  final AuthRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<User> call(String name, String email) {
    return repository.updateProfile(name, email);
  }
}

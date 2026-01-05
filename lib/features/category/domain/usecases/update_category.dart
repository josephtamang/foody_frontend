import 'dart:typed_data';
import '../entities/category.dart';
import '../repository/category_repository.dart';

class UpdateCategoryUseCase {
  final CategoryRepository repository;

  UpdateCategoryUseCase(this.repository);

  Future<Category> call({required String id, String? name, Uint8List? imageBytes, String? fileName, bool? isActive}) async {
    return await repository.updateCategory(id: id, name: name, imageBytes: imageBytes, fileName: fileName, isActive: isActive);
  }
}

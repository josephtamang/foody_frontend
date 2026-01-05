import 'dart:typed_data';
import '../entities/category.dart';
import '../repository/category_repository.dart';

class CreateCategoryUseCase {
  final CategoryRepository repository;

  CreateCategoryUseCase(this.repository);

  Future<Category> call({required String name, Uint8List? imageBytes, String? fileName}) async {
    return await repository.createCategory(name: name, imageBytes: imageBytes, fileName: fileName);
  }
}

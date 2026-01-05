import 'dart:typed_data';
import '../entities/category.dart';

abstract class CategoryRepository {
  Future<List<Category>> getAllCategories();
  Future<Category> createCategory({required String name, Uint8List? imageBytes, String? fileName});
  Future<Category> updateCategory({required String id, String? name, Uint8List? imageBytes, String? fileName, bool? isActive});
  Future<void> deleteCategory(String id);
}

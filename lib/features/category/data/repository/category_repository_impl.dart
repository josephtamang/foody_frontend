import 'dart:typed_data';
import '../../domain/entities/category.dart';
import '../../domain/repository/category_repository.dart';
import '../datasource/category_remote_data_source.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource remoteDataSource;

  CategoryRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Category>> getAllCategories() async {
    return await remoteDataSource.getAllCategories();
  }

  @override
  Future<Category> createCategory({required String name, Uint8List? imageBytes, String? fileName}) async {
    return await remoteDataSource.createCategory(name: name, imageBytes: imageBytes, fileName: fileName);
  }

  @override
  Future<Category> updateCategory({required String id, String? name, Uint8List? imageBytes, String? fileName, bool? isActive}) async {
    return await remoteDataSource.updateCategory(id: id, name: name, imageBytes: imageBytes, fileName: fileName, isActive: isActive);
  }

  @override
  Future<void> deleteCategory(String id) async {
    return await remoteDataSource.deleteCategory(id);
  }
}

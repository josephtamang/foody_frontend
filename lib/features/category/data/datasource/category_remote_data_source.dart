import 'dart:typed_data';
import '../../../../core/network/api_client.dart';
import '../models/category_model.dart';

class CategoryRemoteDataSource {
  final ApiClient apiClient;

  CategoryRemoteDataSource(this.apiClient);

  Future<List<CategoryModel>> getAllCategories() async {
    final response = await apiClient.get('/categories');
    return (response['categories'] as List)
        .map((category) => CategoryModel.fromJson(category))
        .toList();
  }

  Future<CategoryModel> createCategory({
    required String name,
    Uint8List? imageBytes,
    String? fileName,
  }) async {
    if (imageBytes != null && fileName != null) {
      final response = await apiClient.uploadFileWithFields(
        '/categories',
        fieldName: 'image',
        fileBytes: imageBytes,
        fileName: fileName,
        fields: {'name': name},
        includeAuth: true,
      );
      return CategoryModel.fromJson(response['category']);
    } else {
      final response = await apiClient.post(
        '/categories',
        {'name': name},
        includeAuth: true,
      );
      return CategoryModel.fromJson(response['category']);
    }
  }

  Future<CategoryModel> updateCategory({
    required String id,
    String? name,
    Uint8List? imageBytes,
    String? fileName,
    bool? isActive,
  }) async {
    if (imageBytes != null && fileName != null) {
      final fields = <String, String>{};
      if (name != null) fields['name'] = name;
      if (isActive != null) fields['isActive'] = isActive.toString();

      final response = await apiClient.uploadFileWithFieldsPut(
        '/categories/$id',
        fieldName: 'image',
        fileBytes: imageBytes,
        fileName: fileName,
        fields: fields,
        includeAuth: true,
      );
      return CategoryModel.fromJson(response['category']);
    } else {
      final body = <String, dynamic>{};
      if (name != null) body['name'] = name;
      if (isActive != null) body['isActive'] = isActive;

      final response = await apiClient.put(
        '/categories/$id',
        body,
        includeAuth: true,
      );
      return CategoryModel.fromJson(response['category']);
    }
  }

  Future<void> deleteCategory(String id) async {
    await apiClient.delete('/categories/$id', includeAuth: true);
  }
}

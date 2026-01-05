import 'package:flutter/foundation.dart';
import '../../domain/entities/category.dart' as cat;
import '../../domain/usecases/get_all_categories.dart';
import '../../domain/usecases/create_category.dart';
import '../../domain/usecases/update_category.dart';
import '../../domain/usecases/delete_category.dart';

class CategoryProvider extends ChangeNotifier {
  final GetAllCategoriesUseCase getAllCategoriesUseCase;
  final CreateCategoryUseCase createCategoryUseCase;
  final UpdateCategoryUseCase updateCategoryUseCase;
  final DeleteCategoryUseCase deleteCategoryUseCase;

  CategoryProvider({
    required this.getAllCategoriesUseCase,
    required this.createCategoryUseCase,
    required this.updateCategoryUseCase,
    required this.deleteCategoryUseCase,
  });

  List<cat.Category> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<cat.Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCategories() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _categories = await getAllCategoriesUseCase();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createCategory({required String name, Uint8List? imageBytes, String? fileName}) async {
    try {
      _isLoading = true;
      notifyListeners();

      final category = await createCategoryUseCase(name: name, imageBytes: imageBytes, fileName: fileName);
      _categories.insert(0, category);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateCategory({required String id, String? name, Uint8List? imageBytes, String? fileName, bool? isActive}) async {
    try {
      _isLoading = true;
      notifyListeners();

      final updatedCategory = await updateCategoryUseCase(id: id, name: name, imageBytes: imageBytes, fileName: fileName, isActive: isActive);
      
      final index = _categories.indexWhere((cat.Category c) => c.id == id);
      if (index != -1) {
        _categories[index] = updatedCategory;
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteCategory(String id) async {
    try {
      _isLoading = true;
      notifyListeners();

      await deleteCategoryUseCase(id);
      _categories.removeWhere((cat.Category c) => c.id == id);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

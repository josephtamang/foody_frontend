import 'package:flutter/foundation.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_all_products.dart';
import '../../domain/usecases/create_product.dart';
import '../../domain/usecases/update_product.dart';
import '../../domain/usecases/delete_product.dart';

class ProductProvider extends ChangeNotifier {
  final GetAllProductsUseCase getAllProductsUseCase;
  final CreateProductUseCase createProductUseCase;
  final UpdateProductUseCase updateProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;

  ProductProvider({
    required this.getAllProductsUseCase,
    required this.createProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  });

  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProducts() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _products = await getAllProductsUseCase();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createProduct({
    required String name,
    required String description,
    required double price,
    required String categoryId,
    required bool isVeg,
    bool? isFeatured,
    bool? isHotDeal,
    bool? isDailySpecial,
    bool? isChefSpecial,
    String? discountType,
    double? discountValue,
    String? offerLabel,
    DateTime? offerValidUntil,
    Uint8List? imageBytes,
    String? fileName,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final product = await createProductUseCase(
        name: name,
        description: description,
        price: price,
        categoryId: categoryId,
        isVeg: isVeg,
        isFeatured: isFeatured,
        isHotDeal: isHotDeal,
        isDailySpecial: isDailySpecial,
        isChefSpecial: isChefSpecial,
        discountType: discountType,
        discountValue: discountValue,
        offerLabel: offerLabel,
        offerValidUntil: offerValidUntil,
        imageBytes: imageBytes,
        fileName: fileName,
      );
      _products.insert(0, product);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateProduct({
    required String id,
    String? name,
    String? description,
    double? price,
    String? categoryId,
    bool? isVeg,
    bool? isAvailable,
    bool? isFeatured,
    bool? isHotDeal,
    bool? isDailySpecial,
    bool? isChefSpecial,
    String? discountType,
    double? discountValue,
    String? offerLabel,
    DateTime? offerValidUntil,
    Uint8List? imageBytes,
    String? fileName,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final updatedProduct = await updateProductUseCase(
        id: id,
        name: name,
        description: description,
        price: price,
        categoryId: categoryId,
        isVeg: isVeg,
        isAvailable: isAvailable,
        isFeatured: isFeatured,
        isHotDeal: isHotDeal,
        isDailySpecial: isDailySpecial,
        isChefSpecial: isChefSpecial,
        discountType: discountType,
        discountValue: discountValue,
        offerLabel: offerLabel,
        offerValidUntil: offerValidUntil,
        imageBytes: imageBytes,
        fileName: fileName,
      );
      
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = updatedProduct;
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

  Future<void> deleteProduct(String id) async {
    try {
      _isLoading = true;
      notifyListeners();

      await deleteProductUseCase(id);
      _products.removeWhere((p) => p.id == id);
      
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

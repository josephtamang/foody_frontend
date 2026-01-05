import 'dart:typed_data';
import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getAllProducts();
  Future<Product> createProduct({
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
  });
  Future<Product> updateProduct({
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
  });
  Future<void> deleteProduct(String id);
}

import 'dart:typed_data';
import '../entities/product.dart';
import '../repository/product_repository.dart';

class UpdateProductUseCase {
  final ProductRepository repository;

  UpdateProductUseCase(this.repository);

  Future<Product> call({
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
    return await repository.updateProduct(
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
  }
}

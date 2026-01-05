import 'dart:typed_data';
import '../entities/product.dart';
import '../repository/product_repository.dart';

class CreateProductUseCase {
  final ProductRepository repository;

  CreateProductUseCase(this.repository);

  Future<Product> call({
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
    return await repository.createProduct(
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
  }
}

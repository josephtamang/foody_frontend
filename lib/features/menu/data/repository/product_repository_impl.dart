import 'dart:typed_data';
import '../../domain/entities/product.dart';
import '../../domain/repository/product_repository.dart';
import '../datasource/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getAllProducts() async {
    return await remoteDataSource.getAllProducts();
  }

  @override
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
  }) async {
    return await remoteDataSource.createProduct(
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

  @override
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
  }) async {
    return await remoteDataSource.updateProduct(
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

  @override
  Future<void> deleteProduct(String id) async {
    return await remoteDataSource.deleteProduct(id);
  }
}

import 'dart:typed_data';
import '../../../../core/network/api_client.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final ApiClient apiClient;

  ProductRemoteDataSource(this.apiClient);

  Future<List<ProductModel>> getAllProducts() async {
    final response = await apiClient.get('/products');
    return (response['products'] as List)
        .map((product) => ProductModel.fromJson(product))
        .toList();
  }

  Future<ProductModel> createProduct({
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
    final fields = {
      'name': name,
      'description': description,
      'price': price.toString(),
      'category': categoryId,
      'isVeg': isVeg.toString(),
      if (isFeatured != null) 'isFeatured': isFeatured.toString(),
      if (isHotDeal != null) 'isHotDeal': isHotDeal.toString(),
      if (isDailySpecial != null) 'isDailySpecial': isDailySpecial.toString(),
      if (isChefSpecial != null) 'isChefSpecial': isChefSpecial.toString(),
      if (discountType != null) 'discountType': discountType,
      if (discountValue != null) 'discountValue': discountValue.toString(),
      if (offerLabel != null) 'offerLabel': offerLabel,
      if (offerValidUntil != null) 'offerValidUntil': offerValidUntil.toIso8601String(),
    };

    if (imageBytes != null && fileName != null) {
      final response = await apiClient.uploadFileWithFields(
        '/products',
        fieldName: 'image',
        fileBytes: imageBytes,
        fileName: fileName,
        fields: fields,
        includeAuth: true,
      );
      return ProductModel.fromJson(response['product']);
    } else {
      final body = {
        'name': name,
        'description': description,
        'price': price,
        'category': categoryId,
        'isVeg': isVeg,
        if (isFeatured != null) 'isFeatured': isFeatured,
        if (isHotDeal != null) 'isHotDeal': isHotDeal,
        if (isDailySpecial != null) 'isDailySpecial': isDailySpecial,
        if (isChefSpecial != null) 'isChefSpecial': isChefSpecial,
        if (discountType != null) 'discountType': discountType,
        if (discountValue != null) 'discountValue': discountValue,
        if (offerLabel != null) 'offerLabel': offerLabel,
        if (offerValidUntil != null) 'offerValidUntil': offerValidUntil.toIso8601String(),
      };
      final response = await apiClient.post(
        '/products',
        body,
        includeAuth: true,
      );
      return ProductModel.fromJson(response['product']);
    }
  }

  Future<ProductModel> updateProduct({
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
    if (imageBytes != null && fileName != null) {
      final fields = <String, String>{};
      if (name != null) fields['name'] = name;
      if (description != null) fields['description'] = description;
      if (price != null) fields['price'] = price.toString();
      if (categoryId != null) fields['category'] = categoryId;
      if (isVeg != null) fields['isVeg'] = isVeg.toString();
      if (isAvailable != null) fields['isAvailable'] = isAvailable.toString();
      if (isFeatured != null) fields['isFeatured'] = isFeatured.toString();
      if (isHotDeal != null) fields['isHotDeal'] = isHotDeal.toString();
      if (isDailySpecial != null) fields['isDailySpecial'] = isDailySpecial.toString();
      if (isChefSpecial != null) fields['isChefSpecial'] = isChefSpecial.toString();
      if (discountType != null) fields['discountType'] = discountType;
      if (discountValue != null) fields['discountValue'] = discountValue.toString();
      if (offerLabel != null) fields['offerLabel'] = offerLabel;
      if (offerValidUntil != null) fields['offerValidUntil'] = offerValidUntil.toIso8601String();

      final response = await apiClient.uploadFileWithFieldsPut(
        '/products/$id',
        fieldName: 'image',
        fileBytes: imageBytes,
        fileName: fileName,
        fields: fields,
        includeAuth: true,
      );
      return ProductModel.fromJson(response['product']);
    } else {
      final body = <String, dynamic>{};
      if (name != null) body['name'] = name;
      if (description != null) body['description'] = description;
      if (price != null) body['price'] = price;
      if (categoryId != null) body['category'] = categoryId;
      if (isVeg != null) body['isVeg'] = isVeg;
      if (isAvailable != null) body['isAvailable'] = isAvailable;
      if (isFeatured != null) body['isFeatured'] = isFeatured;
      if (isHotDeal != null) body['isHotDeal'] = isHotDeal;
      if (isDailySpecial != null) body['isDailySpecial'] = isDailySpecial;
      if (isChefSpecial != null) body['isChefSpecial'] = isChefSpecial;
      if (discountType != null) body['discountType'] = discountType;
      if (discountValue != null) body['discountValue'] = discountValue;
      if (offerLabel != null) body['offerLabel'] = offerLabel;
      if (offerValidUntil != null) body['offerValidUntil'] = offerValidUntil.toIso8601String();

      final response = await apiClient.put(
        '/products/$id',
        body,
        includeAuth: true,
      );
      return ProductModel.fromJson(response['product']);
    }
  }

  Future<void> deleteProduct(String id) async {
    await apiClient.delete('/products/$id', includeAuth: true);
  }
}

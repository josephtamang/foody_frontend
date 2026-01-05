import '../../domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.categoryId,
    required super.categoryName,
    required super.image,
    required super.images,
    required super.rating,
    required super.numReviews,
    required super.isAvailable,
    required super.isVeg,
    required super.discountType,
    required super.discountValue,
    required super.isFeatured,
    required super.isHotDeal,
    required super.isDailySpecial,
    required super.isChefSpecial,
    required super.offerLabel,
    super.offerValidUntil,
    required super.finalPrice,
    required super.savingsAmount,
    required super.savingsPercentage,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // Handle category - can be string (ID) or object (populated)
    String catId = '';
    String catName = '';
    if (json['category'] != null) {
      if (json['category'] is String) {
        catId = json['category'];
      } else if (json['category'] is Map) {
        catId = json['category']['_id'] ?? json['category']['id'] ?? '';
        catName = json['category']['name'] ?? '';
      }
    }

    return ProductModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      categoryId: catId,
      categoryName: catName,
      image: json['image'] ?? '',
      images: (json['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
      rating: (json['rating'] ?? 0).toDouble(),
      numReviews: json['numReviews'] ?? 0,
      isAvailable: json['isAvailable'] ?? true,
      isVeg: json['isVeg'] ?? false,
      discountType: json['discountType'] ?? 'none',
      discountValue: (json['discountValue'] ?? 0).toDouble(),
      isFeatured: json['isFeatured'] ?? false,
      isHotDeal: json['isHotDeal'] ?? false,
      isDailySpecial: json['isDailySpecial'] ?? false,
      isChefSpecial: json['isChefSpecial'] ?? false,
      offerLabel: json['offerLabel'] ?? '',
      offerValidUntil: json['offerValidUntil'] != null
          ? DateTime.parse(json['offerValidUntil'])
          : null,
      finalPrice: (json['finalPrice'] ?? json['price'] ?? 0).toDouble(),
      savingsAmount: (json['savingsAmount'] ?? 0).toDouble(),
      savingsPercentage: (json['savingsPercentage'] ?? 0).toDouble(),
    );
  }
}

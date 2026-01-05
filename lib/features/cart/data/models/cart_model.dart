import '../../domain/entities/cart.dart';

class CartModel extends Cart {
  CartModel({
    required super.id,
    required super.user,
    required super.items,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['_id'] ?? '',
      user: json['user'] ?? '',
      items: (json['items'] as List?)
              ?.map((item) => CartItemModel.fromJson(item))
              .toList() ??
          [],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}

class CartItemModel extends CartItem {
  CartItemModel({
    required super.productId,
    required super.productName,
    super.productImage,
    super.categoryName,
    required super.price,
    required super.finalPrice,
    required super.quantity,
    required super.isVeg,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    final product = json['product'] as Map<String, dynamic>?;
    
    if (product == null) {
      throw Exception('Product data is missing in cart item');
    }

    final price = (product['price'] ?? 0).toDouble();
    final finalPrice = (product['finalPrice'] ?? price).toDouble();
    final category = product['category'];
    final categoryName = category is Map ? category['name'] : null;

    return CartItemModel(
      productId: product['_id'] ?? '',
      productName: product['name'] ?? 'Unknown Product',
      productImage: product['image'],
      categoryName: categoryName,
      price: price,
      finalPrice: finalPrice,
      quantity: json['quantity'] ?? 1,
      isVeg: product['isVeg'] ?? false,
    );
  }
}

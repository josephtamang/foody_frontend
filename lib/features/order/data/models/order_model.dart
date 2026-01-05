import '../../domain/entities/order.dart';

class OrderModel extends Order {
  OrderModel({
    required super.id,
    required super.user,
    required super.items,
    super.tableNumber,
    super.notes,
    required super.subtotal,
    required super.tax,
    required super.total,
    required super.status,
    required super.isPaid,
    required super.createdAt,
    required super.updatedAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'] ?? '',
      user: json['user'] is String ? json['user'] : (json['user']?['_id'] ?? ''),
      items: (json['items'] as List?)
              ?.map((item) => OrderItemModel.fromJson(item))
              .toList() ??
          [],
      tableNumber: json['tableNumber'],
      notes: json['notes'],
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      tax: (json['tax'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
      status: OrderStatus.fromString(json['status'] ?? 'pending'),
      isPaid: json['isPaid'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}

class OrderItemModel extends OrderItem {
  OrderItemModel({
    required super.productId,
    required super.name,
    required super.price,
    required super.quantity,
    super.image,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      productId: json['product'] is String 
          ? json['product'] 
          : (json['product']?['_id'] ?? ''),
      name: json['name'] ?? 'Unknown Product',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 1,
      image: json['image'],
    );
  }
}

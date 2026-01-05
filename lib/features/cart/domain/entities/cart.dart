class Cart {
  final String id;
  final String user;
  final List<CartItem> items;
  final DateTime createdAt;
  final DateTime updatedAt;

  Cart({
    required this.id,
    required this.user,
    required this.items,
    required this.createdAt,
    required this.updatedAt,
  });

  double get subtotal {
    return items.fold(0, (sum, item) => sum + item.totalPrice);
  }

  double get tax {
    return subtotal * 0.05; // 5% tax
  }

  double get total {
    return subtotal + tax;
  }

  int get itemCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }
}

class CartItem {
  final String productId;
  final String productName;
  final String? productImage;
  final String? categoryName;
  final double price;
  final double finalPrice;
  final int quantity;
  final bool isVeg;

  CartItem({
    required this.productId,
    required this.productName,
    this.productImage,
    this.categoryName,
    required this.price,
    required this.finalPrice,
    required this.quantity,
    required this.isVeg,
  });

  double get totalPrice => finalPrice * quantity;
}

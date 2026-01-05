class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String categoryId;
  final String categoryName;
  final String image;
  final List<String> images;
  final double rating;
  final int numReviews;
  final bool isAvailable;
  final bool isVeg;
  final String discountType;
  final double discountValue;
  final bool isFeatured;
  final bool isHotDeal;
  final bool isDailySpecial;
  final bool isChefSpecial;
  final String offerLabel;
  final DateTime? offerValidUntil;
  final double finalPrice;
  final double savingsAmount;
  final double savingsPercentage;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.categoryId,
    required this.categoryName,
    required this.image,
    required this.images,
    required this.rating,
    required this.numReviews,
    required this.isAvailable,
    required this.isVeg,
    required this.discountType,
    required this.discountValue,
    required this.isFeatured,
    required this.isHotDeal,
    required this.isDailySpecial,
    required this.isChefSpecial,
    required this.offerLabel,
    this.offerValidUntil,
    required this.finalPrice,
    required this.savingsAmount,
    required this.savingsPercentage,
  });

  bool get hasDiscount => discountType != 'none' && savingsAmount > 0;
  bool get hasOffer => isFeatured || isHotDeal || isDailySpecial || isChefSpecial;
}

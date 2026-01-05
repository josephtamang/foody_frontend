class Category {
  final String id;
  final String name;
  final String? image;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Category({
    required this.id,
    required this.name,
    this.image,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
}

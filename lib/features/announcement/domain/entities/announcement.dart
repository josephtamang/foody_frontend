class Announcement {
  final String id;
  final String title;
  final String body;
  final String type;
  final bool isPinned;
  final bool isActive;
  final DateTime? expiresAt;
  final String createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;

  Announcement({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.isPinned,
    required this.isActive,
    this.expiresAt,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isExpired {
    if (expiresAt == null) return false;
    return expiresAt!.isBefore(DateTime.now());
  }

  bool get isVisible => isActive && !isExpired;
}

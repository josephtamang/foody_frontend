import '../../domain/entities/announcement.dart';

class AnnouncementModel extends Announcement {
  AnnouncementModel({
    required super.id,
    required super.title,
    required super.body,
    required super.type,
    required super.isPinned,
    required super.isActive,
    super.expiresAt,
    required super.createdBy,
    required super.createdAt,
    required super.updatedAt,
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) {
    // Handle createdBy - can be string (ID) or object (populated)
    String createdById = '';
    if (json['createdBy'] != null) {
      if (json['createdBy'] is String) {
        createdById = json['createdBy'];
      } else if (json['createdBy'] is Map) {
        createdById = json['createdBy']['_id'] ?? json['createdBy']['id'] ?? '';
      }
    }

    return AnnouncementModel(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      type: json['type'] ?? 'notice',
      isPinned: json['isPinned'] ?? false,
      isActive: json['isActive'] ?? true,
      expiresAt: json['expiresAt'] != null 
          ? DateTime.parse(json['expiresAt']) 
          : null,
      createdBy: createdById,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
      'type': type,
      'isPinned': isPinned,
      'isActive': isActive,
      'expiresAt': expiresAt?.toIso8601String(),
    };
  }
}

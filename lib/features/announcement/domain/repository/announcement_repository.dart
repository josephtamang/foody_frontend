import '../entities/announcement.dart';

abstract class AnnouncementRepository {
  // Get all announcements (staff/admin)
  Future<List<Announcement>> getAllAnnouncements();
  
  // Get active announcements (customers)
  Future<List<Announcement>> getActiveAnnouncements();
  
  // Create announcement (staff/admin)
  Future<Announcement> createAnnouncement({
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
  });
  
  // Update announcement (staff/admin)
  Future<Announcement> updateAnnouncement({
    required String id,
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
  });
  
  // Delete announcement (staff/admin)
  Future<void> deleteAnnouncement(String id);
}

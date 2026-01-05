import '../entities/announcement.dart';
import '../repository/announcement_repository.dart';

class UpdateAnnouncementUseCase {
  final AnnouncementRepository repository;

  UpdateAnnouncementUseCase(this.repository);

  Future<Announcement> call({
    required String id,
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
  }) {
    return repository.updateAnnouncement(
      id: id,
      title: title,
      body: body,
      type: type,
      isPinned: isPinned,
      isActive: isActive,
      expiresAt: expiresAt,
    );
  }
}

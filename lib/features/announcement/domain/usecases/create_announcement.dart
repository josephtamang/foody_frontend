import '../entities/announcement.dart';
import '../repository/announcement_repository.dart';

class CreateAnnouncementUseCase {
  final AnnouncementRepository repository;

  CreateAnnouncementUseCase(this.repository);

  Future<Announcement> call({
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
  }) {
    return repository.createAnnouncement(
      title: title,
      body: body,
      type: type,
      isPinned: isPinned,
      isActive: isActive,
      expiresAt: expiresAt,
    );
  }
}

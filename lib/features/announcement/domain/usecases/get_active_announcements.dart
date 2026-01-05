import '../entities/announcement.dart';
import '../repository/announcement_repository.dart';

class GetActiveAnnouncementsUseCase {
  final AnnouncementRepository repository;

  GetActiveAnnouncementsUseCase(this.repository);

  Future<List<Announcement>> call() {
    return repository.getActiveAnnouncements();
  }
}

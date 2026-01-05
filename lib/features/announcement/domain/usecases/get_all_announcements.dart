import '../entities/announcement.dart';
import '../repository/announcement_repository.dart';

class GetAllAnnouncementsUseCase {
  final AnnouncementRepository repository;

  GetAllAnnouncementsUseCase(this.repository);

  Future<List<Announcement>> call() {
    return repository.getAllAnnouncements();
  }
}

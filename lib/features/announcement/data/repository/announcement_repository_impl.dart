import '../../domain/entities/announcement.dart';
import '../../domain/repository/announcement_repository.dart';
import '../datasource/announcement_remote_data_source.dart';
import '../models/announcement_model.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final AnnouncementRemoteDataSource remoteDataSource;

  AnnouncementRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Announcement>> getAllAnnouncements() {
    return remoteDataSource.getAllAnnouncements();
  }

  @override
  Future<List<Announcement>> getActiveAnnouncements() {
    return remoteDataSource.getActiveAnnouncements();
  }

  @override
  Future<Announcement> createAnnouncement({
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
  }) {
    final data = AnnouncementModel(
      id: '',
      title: title,
      body: body,
      type: type,
      isPinned: isPinned,
      isActive: isActive,
      expiresAt: expiresAt,
      createdBy: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ).toJson();

    return remoteDataSource.createAnnouncement(data);
  }

  @override
  Future<Announcement> updateAnnouncement({
    required String id,
    required String title,
    required String body,
    required String type,
    required bool isPinned,
    required bool isActive,
    DateTime? expiresAt,
  }) {
    final data = AnnouncementModel(
      id: id,
      title: title,
      body: body,
      type: type,
      isPinned: isPinned,
      isActive: isActive,
      expiresAt: expiresAt,
      createdBy: '',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ).toJson();

    return remoteDataSource.updateAnnouncement(id, data);
  }

  @override
  Future<void> deleteAnnouncement(String id) {
    return remoteDataSource.deleteAnnouncement(id);
  }
}

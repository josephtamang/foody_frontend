import '../../../../core/network/api_client.dart';
import '../models/announcement_model.dart';

class AnnouncementRemoteDataSource {
  final ApiClient apiClient;

  AnnouncementRemoteDataSource({required this.apiClient});

  Future<List<AnnouncementModel>> getAllAnnouncements() async {
    final response = await apiClient.get(
      "/announcements/all",
      includeAuth: true,
    );

    // Backend returns { success: true, announcements: [...], total: X, page: Y, limit: Z }
    final List<dynamic> data = response['announcements'] ?? [];
    return data.map((json) => AnnouncementModel.fromJson(json)).toList();
  }

  Future<List<AnnouncementModel>> getActiveAnnouncements() async {
    final response = await apiClient.get("/announcements");

    // Backend returns { success: true, announcements: [...] }
    final List<dynamic> data = response['announcements'] ?? [];
    return data.map((json) => AnnouncementModel.fromJson(json)).toList();
  }

  Future<AnnouncementModel> createAnnouncement(
    Map<String, dynamic> data,
  ) async {
    final response = await apiClient.post(
      "/announcements",
      data,
      includeAuth: true,
    );

    // Backend returns { success: true, announcement: {...} }
    return AnnouncementModel.fromJson(response['announcement']);
  }

  Future<AnnouncementModel> updateAnnouncement(
    String id,
    Map<String, dynamic> data,
  ) async {
    final response = await apiClient.put(
      "/announcements/$id",
      data,
      includeAuth: true,
    );

    // Backend returns { success: true, announcement: {...} }
    return AnnouncementModel.fromJson(response['announcement']);
  }

  Future<void> deleteAnnouncement(String id) async {
    await apiClient.delete(
      "/announcements/$id",
      includeAuth: true,
    );
  }
}

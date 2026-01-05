import '../../../../core/network/api_client.dart';
import '../models/dashboard_stats_model.dart';

class StatsRemoteDataSource {
  final ApiClient apiClient;

  StatsRemoteDataSource(this.apiClient);

  Future<DashboardStatsModel> getDashboardStats() async {
    try {
      final response = await apiClient.get('/stats/dashboard', includeAuth: true);
      return DashboardStatsModel.fromJson(response);
    } catch (e) {
      throw Exception('Failed to fetch dashboard stats: $e');
    }
  }
}

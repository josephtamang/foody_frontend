import '../entities/dashboard_stats.dart';
import '../repository/stats_repository.dart';

class GetDashboardStatsUseCase {
  final StatsRepository repository;

  GetDashboardStatsUseCase(this.repository);

  Future<DashboardStats> call() async {
    return await repository.getDashboardStats();
  }
}

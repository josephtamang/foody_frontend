import '../entities/dashboard_stats.dart';

abstract class StatsRepository {
  Future<DashboardStats> getDashboardStats();
}

import '../../domain/entities/dashboard_stats.dart';
import '../../domain/repository/stats_repository.dart';
import '../datasource/stats_remote_data_source.dart';

class StatsRepositoryImpl implements StatsRepository {
  final StatsRemoteDataSource remoteDataSource;

  StatsRepositoryImpl(this.remoteDataSource);

  @override
  Future<DashboardStats> getDashboardStats() async {
    return await remoteDataSource.getDashboardStats();
  }
}

import '../../domain/entities/dashboard_stats.dart';

class DashboardStatsModel extends DashboardStats {
  DashboardStatsModel({
    required super.totalOrders,
    required super.pendingOrders,
    required super.totalProducts,
    required super.totalUsers,
    required super.totalBills,
    required super.totalRevenue,
    required super.todayOrders,
    required super.todayRevenue,
    required super.avgOrderValue,
    super.revenueGrowth,
    super.orderGrowth,
    required super.ordersByStatus,
    required super.dailyOrders,
    required super.topProducts,
    required super.categoryBreakdown,
    required super.paymentMethodBreakdown,
    required super.hourlyOrders,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    final stats = json['stats'] as Map<String, dynamic>;
    
    return DashboardStatsModel(
      totalOrders: stats['totalOrders'] ?? 0,
      pendingOrders: stats['pendingOrders'] ?? 0,
      totalProducts: stats['totalProducts'] ?? 0,
      totalUsers: stats['totalUsers'] ?? 0,
      totalBills: stats['totalBills'] ?? 0,
      totalRevenue: (stats['totalRevenue'] ?? 0).toDouble(),
      todayOrders: stats['todayOrders'] ?? 0,
      todayRevenue: (stats['todayRevenue'] ?? 0).toDouble(),
      avgOrderValue: (stats['avgOrderValue'] ?? 0).toDouble(),
      revenueGrowth: stats['revenueGrowth']?.toDouble(),
      orderGrowth: stats['orderGrowth']?.toDouble(),
      ordersByStatus: Map<String, int>.from(stats['ordersByStatus'] ?? {}),
      dailyOrders: (stats['dailyOrders'] as List<dynamic>?)
              ?.map((e) => DailyOrderModel.fromJson(e))
              .toList() ??
          [],
      topProducts: (stats['topProducts'] as List<dynamic>?)
              ?.map((e) => TopProductModel.fromJson(e))
              .toList() ??
          [],
      categoryBreakdown: (stats['categoryBreakdown'] as List<dynamic>?)
              ?.map((e) => CategoryBreakdownModel.fromJson(e))
              .toList() ??
          [],
      paymentMethodBreakdown: (stats['paymentMethodBreakdown'] as List<dynamic>?)
              ?.map((e) => PaymentMethodBreakdownModel.fromJson(e))
              .toList() ??
          [],
      hourlyOrders: (stats['hourlyOrders'] as List<dynamic>?)
              ?.map((e) => HourlyOrderModel.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class DailyOrderModel extends DailyOrder {
  DailyOrderModel({
    required super.date,
    required super.count,
    required super.revenue,
  });

  factory DailyOrderModel.fromJson(Map<String, dynamic> json) {
    return DailyOrderModel(
      date: json['_id'] ?? '',
      count: json['count'] ?? 0,
      revenue: (json['revenue'] ?? 0).toDouble(),
    );
  }
}

class TopProductModel extends TopProduct {
  TopProductModel({
    required super.name,
    required super.totalQuantity,
    required super.totalRevenue,
  });

  factory TopProductModel.fromJson(Map<String, dynamic> json) {
    return TopProductModel(
      name: json['_id'] ?? '',
      totalQuantity: json['totalQuantity'] ?? 0,
      totalRevenue: (json['totalRevenue'] ?? 0).toDouble(),
    );
  }
}

class CategoryBreakdownModel extends CategoryBreakdown {
  CategoryBreakdownModel({
    required super.category,
    required super.totalRevenue,
    required super.totalQuantity,
  });

  factory CategoryBreakdownModel.fromJson(Map<String, dynamic> json) {
    return CategoryBreakdownModel(
      category: json['_id'] ?? '',
      totalRevenue: (json['totalRevenue'] ?? 0).toDouble(),
      totalQuantity: json['totalQuantity'] ?? 0,
    );
  }
}

class PaymentMethodBreakdownModel extends PaymentMethodBreakdown {
  PaymentMethodBreakdownModel({
    required super.method,
    required super.count,
    required super.total,
  });

  factory PaymentMethodBreakdownModel.fromJson(Map<String, dynamic> json) {
    return PaymentMethodBreakdownModel(
      method: json['_id'] ?? '',
      count: json['count'] ?? 0,
      total: (json['total'] ?? 0).toDouble(),
    );
  }
}

class HourlyOrderModel extends HourlyOrder {
  HourlyOrderModel({
    required super.hour,
    required super.count,
  });

  factory HourlyOrderModel.fromJson(Map<String, dynamic> json) {
    return HourlyOrderModel(
      hour: json['_id'] ?? 0,
      count: json['count'] ?? 0,
    );
  }
}

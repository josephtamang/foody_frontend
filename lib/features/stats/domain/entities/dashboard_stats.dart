class DashboardStats {
  final int totalOrders;
  final int pendingOrders;
  final int totalProducts;
  final int totalUsers;
  final int totalBills;
  final double totalRevenue;
  final int todayOrders;
  final double todayRevenue;
  final double avgOrderValue;
  final double? revenueGrowth;
  final double? orderGrowth;
  final Map<String, int> ordersByStatus;
  final List<DailyOrder> dailyOrders;
  final List<TopProduct> topProducts;
  final List<CategoryBreakdown> categoryBreakdown;
  final List<PaymentMethodBreakdown> paymentMethodBreakdown;
  final List<HourlyOrder> hourlyOrders;

  DashboardStats({
    required this.totalOrders,
    required this.pendingOrders,
    required this.totalProducts,
    required this.totalUsers,
    required this.totalBills,
    required this.totalRevenue,
    required this.todayOrders,
    required this.todayRevenue,
    required this.avgOrderValue,
    this.revenueGrowth,
    this.orderGrowth,
    required this.ordersByStatus,
    required this.dailyOrders,
    required this.topProducts,
    required this.categoryBreakdown,
    required this.paymentMethodBreakdown,
    required this.hourlyOrders,
  });
}

class DailyOrder {
  final String date;
  final int count;
  final double revenue;

  DailyOrder({
    required this.date,
    required this.count,
    required this.revenue,
  });
}

class TopProduct {
  final String name;
  final int totalQuantity;
  final double totalRevenue;

  TopProduct({
    required this.name,
    required this.totalQuantity,
    required this.totalRevenue,
  });
}

class CategoryBreakdown {
  final String category;
  final double totalRevenue;
  final int totalQuantity;

  CategoryBreakdown({
    required this.category,
    required this.totalRevenue,
    required this.totalQuantity,
  });
}

class PaymentMethodBreakdown {
  final String method;
  final int count;
  final double total;

  PaymentMethodBreakdown({
    required this.method,
    required this.count,
    required this.total,
  });
}

class HourlyOrder {
  final int hour;
  final int count;

  HourlyOrder({
    required this.hour,
    required this.count,
  });
}

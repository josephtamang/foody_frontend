import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../../../../core/widgets/app_navigation_bar.dart';
import '../../../stats/presentation/bloc/stats_provider.dart';
import 'staff_orders_page.dart';
import 'staff_products_page.dart';
import 'staff_categories_page.dart';
import 'staff_announcements_page.dart';
import 'staff_profile_page.dart';

class StaffDashboard extends StatefulWidget {
  const StaffDashboard({super.key});

  @override
  State<StaffDashboard> createState() => _StaffDashboardState();
}

class _StaffDashboardState extends State<StaffDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const _StaffDashboardHome(),
    const StaffOrdersPage(),
    const StaffProductsPage(),
    const StaffCategoriesPage(),
    const StaffAnnouncementsPage(),
    const StaffProfilePage(),
  ];

  final List<NavigationItem> _navItems = [
    NavigationItem(label: 'Dashboard', icon: Icons.dashboard, route: '/staff-dashboard'),
    NavigationItem(label: 'Orders', icon: Icons.receipt_long, route: '/staff-orders'),
    NavigationItem(label: 'Products', icon: Icons.inventory_2, route: '/staff-products'),
    NavigationItem(label: 'Categories', icon: Icons.category, route: '/staff-categories'),
    NavigationItem(label: 'Announcements', icon: Icons.campaign, route: '/staff-announcements'),
    NavigationItem(label: 'Profile', icon: Icons.person, route: '/staff-profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: AppNavigationBar(
        items: _navItems,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

class _StaffDashboardHome extends StatefulWidget {
  const _StaffDashboardHome({Key? key}) : super(key: key);

  @override
  State<_StaffDashboardHome> createState() => _StaffDashboardHomeState();
}

class _StaffDashboardHomeState extends State<_StaffDashboardHome> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StatsProvider>().fetchDashboardStats();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textColor =
        Theme.of(context).textTheme.bodyLarge?.color ?? const Color(0xFF2D2A5A);
    final mutedTextColor = textColor.withOpacity(0.68);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Staff Dashboard'),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Consumer<StatsProvider>(
        builder: (context, statsProvider, child) {
          if (statsProvider.isLoading && statsProvider.stats == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (statsProvider.error != null && statsProvider.stats == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Error: ${statsProvider.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<StatsProvider>().fetchDashboardStats();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final stats = statsProvider.stats;
          if (stats == null) {
            return const Center(child: Text('No data available'));
          }

          return SafeArea(
            child: RefreshIndicator(
              onRefresh: () async {
                await context.read<StatsProvider>().fetchDashboardStats();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Staff Dashboard',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor)),
                    const SizedBox(height: 4),
                    Text("Welcome back, Staff. Here's your overview.",
                        style: TextStyle(color: mutedTextColor)),
                    const SizedBox(height: 16),
                    _buildStatCards(stats),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildCard('Orders This Week', _ordersWeekChart(stats))),
                        const SizedBox(width: 12),
                        Expanded(child: _buildCard('Order Status Breakdown', _statusBreakdown(stats))),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildCard('Today\'s Hourly Activity', _hourlyActivityChart(stats)),
                    const SizedBox(height: 16),
                    _buildTodaysOverview(stats),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatCards(stats) {
    return Row(
      children: [
        _statCard(Icons.receipt_long, 'Total Orders', '${stats.totalOrders}', null, const Color(0xFFE8D5F5)),
        _statCard(Icons.calendar_today, "Today's Orders", '${stats.todayOrders}', 
            'Rs ${stats.todayRevenue.toStringAsFixed(2)} revenue', const Color(0xFFD5E8F5)),
        _statCard(Icons.pending_actions, 'Pending Orders', '${stats.pendingOrders}', 
            stats.pendingOrders > 0 ? 'Needs attention' : null, const Color(0xFFFFF3CD)),
        _statCard(Icons.inventory_2, 'Total Products', '${stats.totalProducts}', null, const Color(0xFFD5F5E3)),
      ].map((w) => Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: w))).toList(),
    );
  }

  Widget _statCard(IconData icon, String label, String value, String? sub, Color iconBg) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    final mutedTextColor = textColor.withOpacity(0.68);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            CircleAvatar(radius: 16, backgroundColor: iconBg, child: Icon(icon, size: 16, color: textColor)),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: TextStyle(fontSize: 11, color: mutedTextColor))),
          ]),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
          if (sub != null) Text(sub, style: TextStyle(fontSize: 10, color: mutedTextColor)),
        ],
      ),
    );
  }

  Widget _buildCard(String title, Widget child) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _ordersWeekChart(stats) {
    final dailyOrders = stats.dailyOrders;
    
    // Create spots from daily orders data
    List<FlSpot> spots = [];
    if (dailyOrders.isNotEmpty) {
      for (int i = 0; i < dailyOrders.length; i++) {
        spots.add(FlSpot(i.toDouble(), dailyOrders[i].count.toDouble()));
      }
    } else {
      // Default empty data
      spots = [FlSpot(0, 0), FlSpot(1, 0), FlSpot(2, 0), FlSpot(3, 0), FlSpot(4, 0)];
    }

    return SizedBox(
      height: 150,
      child: LineChart(LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
            if (v.toInt() < dailyOrders.length) {
              final date = dailyOrders[v.toInt()].date;
              final parts = date.split('-');
              if (parts.length == 3) {
                return Text('${parts[1]}-${parts[2]}', style: const TextStyle(fontSize: 10));
              }
            }
            return const SizedBox();
          })),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true, 
            color: const Color(0xFFE74C3C), 
            barWidth: 3, 
            dotData: const FlDotData(show: true),
          ),
        ],
      )),
    );
  }

  Widget _statusBreakdown(stats) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    final mutedTextColor = textColor.withOpacity(0.68);
    final ordersByStatus = stats.ordersByStatus;
    final totalOrders = stats.totalOrders > 0 ? stats.totalOrders : 1;
    
    // Get status counts
    final pending = ordersByStatus['pending'] ?? 0;
    final confirmed = ordersByStatus['confirmed'] ?? 0;
    final preparing = ordersByStatus['preparing'] ?? 0;
    final served = ordersByStatus['served'] ?? 0;
    final completed = ordersByStatus['completed'] ?? 0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (pending > 0) ...[
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Pending', style: TextStyle(color: textColor, fontSize: 12)),
            Text('$pending (${((pending / totalOrders) * 100).toStringAsFixed(0)}%)', 
                style: TextStyle(color: textColor, fontSize: 12)),
          ]),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: pending / totalOrders, 
              backgroundColor: const Color(0xFFEEEEEE),
              color: const Color(0xFFE6A817), 
              minHeight: 8
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (preparing > 0) ...[
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Preparing', style: TextStyle(color: textColor, fontSize: 12)),
            Text('$preparing (${((preparing / totalOrders) * 100).toStringAsFixed(0)}%)', 
                style: TextStyle(color: textColor, fontSize: 12)),
          ]),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: preparing / totalOrders, 
              backgroundColor: const Color(0xFFEEEEEE),
              color: const Color(0xFF9B59B6), 
              minHeight: 8
            ),
          ),
        ],
        if (pending == 0 && preparing == 0) ...[
          Text('No pending or preparing orders', 
              style: TextStyle(color: mutedTextColor, fontSize: 12)),
        ],
      ],
    );
  }

  Widget _hourlyActivityChart(stats) {
    final hourlyOrders = stats.hourlyOrders;
    
    // Create a map of all 24 hours with counts
    Map<int, int> hourlyMap = {};
    for (var order in hourlyOrders) {
      hourlyMap[order.hour] = order.count;
    }
    
    // Create bar groups for every 6 hours (0, 6, 12, 18)
    List<BarChartGroupData> barGroups = [];
    for (int i = 0; i < 4; i++) {
      int hour = i * 6;
      int count = hourlyMap[hour] ?? 0;
      barGroups.add(
        BarChartGroupData(
          x: i, 
          barRods: [
            BarChartRodData(
              toY: count.toDouble(), 
              color: const Color(0xFF2D2A5A), 
              width: 20, 
              borderRadius: BorderRadius.circular(4)
            ),
          ]
        )
      );
    }

    return SizedBox(
      height: 120,
      child: BarChart(BarChartData(
        gridData: const FlGridData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (v, _) {
            final labels = ['0h', '6h', '12h', '18h'];
            return v.toInt() < labels.length ? Text(labels[v.toInt()], style: const TextStyle(fontSize: 10)) : const SizedBox();
          })),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        barGroups: barGroups,
      )),
    );
  }

  Widget _buildTodaysOverview(stats) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    final ordersByStatus = stats.ordersByStatus;
    final served = ordersByStatus['served'] ?? 0;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text("Today's Overview", style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
            GestureDetector(
              onTap: () {
                // Navigate to orders page (index 1)
                final dashboardState = context.findAncestorStateOfType<_StaffDashboardState>();
                if (dashboardState != null) {
                  dashboardState.setState(() {
                    dashboardState._currentIndex = 1;
                  });
                }
              },
              child: Text('View All →', style: TextStyle(color: Colors.blue.shade400, fontSize: 13)),
            ),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            _overviewTile('${stats.todayOrders}', 'Orders Today', const Color(0xFFE8D5F5)),
            const SizedBox(width: 8),
            _overviewTile('${stats.pendingOrders}', 'Pending', const Color(0xFFFFF3CD)),
            const SizedBox(width: 8),
            _overviewTile('$served', 'Served', const Color(0xFFD5F5F0)),
            const SizedBox(width: 8),
            _overviewTile('${stats.totalOrders}', 'Total Orders', const Color(0xFFFFE0E0)),
          ]),
        ],
      ),
    );
  }

  Widget _overviewTile(String value, String label, Color bg) {
    final textColor = Theme.of(context).colorScheme.onSurface;
    final mutedTextColor = textColor.withOpacity(0.68);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
        child: Column(children: [
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: mutedTextColor)),
        ]),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../bloc/auth_provider.dart';
import '../../../../routes.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final user = authProvider.user;

    // Redirect based on user role
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (user == null) {
        Navigator.pushReplacementNamed(context, Routes.login);
      } else if (user.role == 'customer') {
        Navigator.pushReplacementNamed(context, Routes.customerDashboard);
      } else if (user.role == 'staff' || user.role == 'admin') {
        Navigator.pushReplacementNamed(context, Routes.staffDashboard);
      } else {
        Navigator.pushReplacementNamed(context, Routes.login);
      }
    });

    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

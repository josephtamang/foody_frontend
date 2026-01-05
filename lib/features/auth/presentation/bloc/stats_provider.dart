import 'package:flutter/material.dart';
import '../../../../core/network/api_client.dart';

class StatsProvider extends ChangeNotifier {
  final ApiClient apiClient;

  StatsProvider({required this.apiClient});
}

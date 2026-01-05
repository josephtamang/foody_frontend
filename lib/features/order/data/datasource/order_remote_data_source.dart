import '../../../../core/network/api_client.dart';
import '../models/order_model.dart';

class OrderRemoteDataSource {
  final ApiClient apiClient;

  OrderRemoteDataSource(this.apiClient);

  Future<OrderModel> createOrder({
    String? tableNumber,
    String? notes,
  }) async {
    final response = await apiClient.post(
      '/orders',
      {
        if (tableNumber != null && tableNumber.isNotEmpty) 'tableNumber': tableNumber,
        if (notes != null && notes.isNotEmpty) 'notes': notes,
      },
      includeAuth: true,
    );
    return OrderModel.fromJson(response['order']);
  }

  Future<List<OrderModel>> getMyOrders({String? status}) async {
    final queryParams = status != null ? '?status=$status' : '';
    final response = await apiClient.get(
      '/orders/my-orders$queryParams',
      includeAuth: true,
    );
    return (response['orders'] as List)
        .map((order) => OrderModel.fromJson(order))
        .toList();
  }

  Future<OrderModel> getOrderById(String orderId) async {
    final response = await apiClient.get(
      '/orders/$orderId',
      includeAuth: true,
    );
    return OrderModel.fromJson(response['order']);
  }

  Future<List<OrderModel>> getAllOrders({String? status}) async {
    final queryParams = status != null ? '?status=$status' : '';
    final response = await apiClient.get(
      '/orders/all$queryParams',
      includeAuth: true,
    );
    return (response['orders'] as List)
        .map((order) => OrderModel.fromJson(order))
        .toList();
  }

  Future<OrderModel> updateOrderStatus(String orderId, String status) async {
    final response = await apiClient.put(
      '/orders/$orderId/status',
      {'status': status},
      includeAuth: true,
    );
    return OrderModel.fromJson(response['order']);
  }
}

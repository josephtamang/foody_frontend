import '../entities/order.dart';

abstract class OrderRepository {
  Future<Order> createOrder({String? tableNumber, String? notes});
  Future<List<Order>> getMyOrders({String? status});
  Future<Order> getOrderById(String orderId);
  Future<List<Order>> getAllOrders({String? status});
  Future<Order> updateOrderStatus(String orderId, OrderStatus status);
}

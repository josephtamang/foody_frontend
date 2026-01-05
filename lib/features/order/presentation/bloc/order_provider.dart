import 'package:flutter/foundation.dart';
import '../../domain/entities/order.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/usecases/get_my_orders.dart';
import '../../domain/usecases/get_order_by_id.dart';
import '../../domain/usecases/get_all_orders.dart';
import '../../domain/usecases/update_order_status.dart';

class OrderProvider extends ChangeNotifier {
  final CreateOrderUseCase createOrderUseCase;
  final GetMyOrdersUseCase getMyOrdersUseCase;
  final GetOrderByIdUseCase getOrderByIdUseCase;
  final GetAllOrdersUseCase getAllOrdersUseCase;
  final UpdateOrderStatusUseCase updateOrderStatusUseCase;

  OrderProvider({
    required this.createOrderUseCase,
    required this.getMyOrdersUseCase,
    required this.getOrderByIdUseCase,
    required this.getAllOrdersUseCase,
    required this.updateOrderStatusUseCase,
  });

  List<Order> _orders = [];
  Order? _selectedOrder;
  bool _isLoading = false;
  String? _error;
  String? _selectedStatusFilter;

  List<Order> get orders => _orders;
  Order? get selectedOrder => _selectedOrder;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get selectedStatusFilter => _selectedStatusFilter;

  Future<void> loadMyOrders({String? status}) async {
    try {
      _isLoading = true;
      _error = null;
      _selectedStatusFilter = status;
      notifyListeners();

      _orders = await getMyOrdersUseCase(status: status);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadOrderById(String orderId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _selectedOrder = await getOrderByIdUseCase(orderId);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Order> createOrder({String? tableNumber, String? notes}) async {
    try {
      _isLoading = true;
      notifyListeners();

      final order = await createOrderUseCase(
        tableNumber: tableNumber,
        notes: notes,
      );
      
      _orders.insert(0, order);
      _isLoading = false;
      notifyListeners();

      return order;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  void clearSelectedOrder() {
    _selectedOrder = null;
    notifyListeners();
  }

  Future<void> loadAllOrders({String? status}) async {
    try {
      _isLoading = true;
      _error = null;
      _selectedStatusFilter = status;
      notifyListeners();

      _orders = await getAllOrdersUseCase(status: status);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateStatus(String orderId, OrderStatus status) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final updatedOrder = await updateOrderStatusUseCase(orderId, status);
      
      // Update the order in the list
      final index = _orders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        _orders[index] = updatedOrder;
      }
      
      // Update selected order if it's the same
      if (_selectedOrder?.id == orderId) {
        _selectedOrder = updatedOrder;
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }

  Map<OrderStatus, int> getOrderCountsByStatus() {
    final counts = <OrderStatus, int>{};
    for (var status in OrderStatus.values) {
      counts[status] = _orders.where((o) => o.status == status).length;
    }
    return counts;
  }
}

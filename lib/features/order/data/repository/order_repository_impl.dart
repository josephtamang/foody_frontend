import '../../domain/entities/order.dart';
import '../../domain/repository/order_repository.dart';
import '../datasource/order_remote_data_source.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;

  OrderRepositoryImpl(this.remoteDataSource);

  @override
  Future<Order> createOrder({String? tableNumber, String? notes}) async {
    return await remoteDataSource.createOrder(
      tableNumber: tableNumber,
      notes: notes,
    );
  }

  @override
  Future<List<Order>> getMyOrders({String? status}) async {
    return await remoteDataSource.getMyOrders(status: status);
  }

  @override
  Future<Order> getOrderById(String orderId) async {
    return await remoteDataSource.getOrderById(orderId);
  }

  @override
  Future<List<Order>> getAllOrders({String? status}) async {
    return await remoteDataSource.getAllOrders(status: status);
  }

  @override
  Future<Order> updateOrderStatus(String orderId, OrderStatus status) async {
    return await remoteDataSource.updateOrderStatus(orderId, status.name);
  }
}

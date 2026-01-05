import '../entities/order.dart';
import '../repository/order_repository.dart';

class UpdateOrderStatusUseCase {
  final OrderRepository repository;

  UpdateOrderStatusUseCase(this.repository);

  Future<Order> call(String orderId, OrderStatus status) async {
    return await repository.updateOrderStatus(orderId, status);
  }
}

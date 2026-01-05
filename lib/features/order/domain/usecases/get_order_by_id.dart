import '../entities/order.dart';
import '../repository/order_repository.dart';

class GetOrderByIdUseCase {
  final OrderRepository repository;

  GetOrderByIdUseCase(this.repository);

  Future<Order> call(String orderId) async {
    return await repository.getOrderById(orderId);
  }
}

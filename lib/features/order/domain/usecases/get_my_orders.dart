import '../entities/order.dart';
import '../repository/order_repository.dart';

class GetMyOrdersUseCase {
  final OrderRepository repository;

  GetMyOrdersUseCase(this.repository);

  Future<List<Order>> call({String? status}) async {
    return await repository.getMyOrders(status: status);
  }
}

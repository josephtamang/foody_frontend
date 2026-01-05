import '../entities/order.dart';
import '../repository/order_repository.dart';

class GetAllOrdersUseCase {
  final OrderRepository repository;

  GetAllOrdersUseCase(this.repository);

  Future<List<Order>> call({String? status}) async {
    return await repository.getAllOrders(status: status);
  }
}

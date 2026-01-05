import '../entities/order.dart';
import '../repository/order_repository.dart';

class CreateOrderUseCase {
  final OrderRepository repository;

  CreateOrderUseCase(this.repository);

  Future<Order> call({String? tableNumber, String? notes}) async {
    return await repository.createOrder(
      tableNumber: tableNumber,
      notes: notes,
    );
  }
}

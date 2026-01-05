import '../entities/cart.dart';
import '../repository/cart_repository.dart';

class GetCartUseCase {
  final CartRepository repository;

  GetCartUseCase(this.repository);

  Future<Cart> call() async {
    return await repository.getCart();
  }
}

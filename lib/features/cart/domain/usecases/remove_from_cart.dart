import '../entities/cart.dart';
import '../repository/cart_repository.dart';

class RemoveFromCartUseCase {
  final CartRepository repository;

  RemoveFromCartUseCase(this.repository);

  Future<Cart> call(String productId) async {
    return await repository.removeFromCart(productId);
  }
}

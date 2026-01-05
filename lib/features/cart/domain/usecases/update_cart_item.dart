import '../entities/cart.dart';
import '../repository/cart_repository.dart';

class UpdateCartItemUseCase {
  final CartRepository repository;

  UpdateCartItemUseCase(this.repository);

  Future<Cart> call(String productId, int quantity) async {
    return await repository.updateCartItem(productId, quantity);
  }
}

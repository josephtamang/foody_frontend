import '../entities/cart.dart';
import '../repository/cart_repository.dart';

class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  Future<Cart> call(String productId, int quantity) async {
    return await repository.addToCart(productId, quantity);
  }
}

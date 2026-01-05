import '../entities/cart.dart';

abstract class CartRepository {
  Future<Cart> getCart();
  Future<Cart> addToCart(String productId, int quantity);
  Future<Cart> updateCartItem(String productId, int quantity);
  Future<Cart> removeFromCart(String productId);
  Future<void> clearCart();
}

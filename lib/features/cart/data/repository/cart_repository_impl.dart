import '../../domain/entities/cart.dart';
import '../../domain/repository/cart_repository.dart';
import '../datasource/cart_remote_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl(this.remoteDataSource);

  @override
  Future<Cart> getCart() async {
    return await remoteDataSource.getCart();
  }

  @override
  Future<Cart> addToCart(String productId, int quantity) async {
    return await remoteDataSource.addToCart(productId, quantity);
  }

  @override
  Future<Cart> updateCartItem(String productId, int quantity) async {
    return await remoteDataSource.updateCartItem(productId, quantity);
  }

  @override
  Future<Cart> removeFromCart(String productId) async {
    return await remoteDataSource.removeFromCart(productId);
  }

  @override
  Future<void> clearCart() async {
    await remoteDataSource.clearCart();
  }
}

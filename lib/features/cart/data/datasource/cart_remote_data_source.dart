import '../../../../core/network/api_client.dart';
import '../models/cart_model.dart';

class CartRemoteDataSource {
  final ApiClient apiClient;

  CartRemoteDataSource(this.apiClient);

  Future<CartModel> getCart() async {
    final response = await apiClient.get('/cart', includeAuth: true);
    return CartModel.fromJson(response['cart']);
  }

  Future<CartModel> addToCart(String productId, int quantity) async {
    final response = await apiClient.post(
      '/cart/add',
      {'productId': productId, 'quantity': quantity},
      includeAuth: true,
    );
    return CartModel.fromJson(response['cart']);
  }

  Future<CartModel> updateCartItem(String productId, int quantity) async {
    final response = await apiClient.put(
      '/cart/$productId',
      {'quantity': quantity},
      includeAuth: true,
    );
    return CartModel.fromJson(response['cart']);
  }

  Future<CartModel> removeFromCart(String productId) async {
    final response = await apiClient.delete(
      '/cart/$productId',
      includeAuth: true,
    );
    return CartModel.fromJson(response['cart']);
  }

  Future<void> clearCart() async {
    await apiClient.delete('/cart', includeAuth: true);
  }
}

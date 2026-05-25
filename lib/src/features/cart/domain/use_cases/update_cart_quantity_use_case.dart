import '../../providers/cart_provider.dart';

class UpdateCartQuantityUseCase {
  final Cart _cartNotifier;

  UpdateCartQuantityUseCase(this._cartNotifier);

  void call(String productId, int quantity) {
    _cartNotifier.updateQuantity(productId, quantity);
  }

  void removeItem(String productId) {
    _cartNotifier.removeItem(productId);
  }

  void clearCart() {
    _cartNotifier.clear();
  }
}

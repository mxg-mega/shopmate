import '../../../catalog/models/product.dart';
import '../../providers/cart_provider.dart';

class AddToCartUseCase {
  final Cart _cartNotifier;

  AddToCartUseCase(this._cartNotifier);

  void call(Product product, {int quantity = 1}) {
    _cartNotifier.addProduct(product, quantity: quantity);
  }
}

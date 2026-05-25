import '../../models/cart_item.dart';
import '../../logic/price_calculator.dart';

class GetCartTotalUseCase {
  double call(List<CartItem> cartItems) {
    double total = 0;
    for (var item in cartItems) {
      total += PriceCalculator.calculate(item.product, item.quantity).totalPrice;
    }
    return total;
  }
}

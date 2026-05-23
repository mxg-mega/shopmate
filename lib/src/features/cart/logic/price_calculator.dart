import '../../catalog/models/product.dart';

class PriceCalculationResult {
  final double pricePerItem;
  final double totalPrice;
  final bool isWholesale;

  const PriceCalculationResult({
    required this.pricePerItem,
    required this.totalPrice,
    required this.isWholesale,
  });
}

class PriceCalculator {
  /// Calculates the applicable price for a product based on its quantity.
  /// Determines if the wholesale threshold is met and returns pricing details accordingly.
  static PriceCalculationResult calculate(Product product, int quantity) {
    final isWholesale = quantity >= product.wholesaleThreshold;
    final pricePerItem = isWholesale ? product.wholesalePrice : product.retailPrice;
    
    return PriceCalculationResult(
      pricePerItem: pricePerItem,
      totalPrice: pricePerItem * quantity,
      isWholesale: isWholesale,
    );
  }
}

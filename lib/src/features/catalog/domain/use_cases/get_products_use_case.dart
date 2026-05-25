import '../../models/product.dart';
import '../../data/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository _productRepository;

  GetProductsUseCase(this._productRepository);

  Future<List<Product>> call() async {
    return _productRepository.getProducts();
  }

  Future<Product?> callById(String productId) async {
    return _productRepository.getProductById(productId);
  }
}

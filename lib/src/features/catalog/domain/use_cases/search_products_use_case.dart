import '../../models/product.dart';
import '../../data/product_repository.dart';

class SearchProductsUseCase {
  final ProductRepository _productRepository;

  SearchProductsUseCase(this._productRepository);

  Future<List<Product>> call(String query) async {
    // Get all products and filter locally for now
    // TODO: Implement server-side search in ProductRepository
    final allProducts = await _productRepository.getProducts();
    final lowerQuery = query.toLowerCase();
    
    return allProducts.where((product) {
      return product.name.toLowerCase().contains(lowerQuery) ||
             product.description.toLowerCase().contains(lowerQuery) ||
             product.category.toLowerCase().contains(lowerQuery) ||
             product.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }
}

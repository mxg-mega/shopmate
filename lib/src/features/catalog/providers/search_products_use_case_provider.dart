import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/use_cases/search_products_use_case.dart';
import '../data/product_repository.dart';

part 'search_products_use_case_provider.g.dart';

@riverpod
SearchProductsUseCase searchProductsUseCase(Ref ref) {
  return SearchProductsUseCase(ref.watch(productRepositoryProvider));
}

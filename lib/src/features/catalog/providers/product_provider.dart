import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/product.dart';
import '../data/product_repository.dart';

part 'product_provider.g.dart';

@riverpod
Stream<List<Product>> products(Ref ref) {
  return ref.watch(productRepositoryProvider).watchProducts();
}

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/shop_repository.dart';
import '../../catalog/data/product_repository.dart';

part 'shop_provider.g.dart';

@riverpod
ShopRepository shopRepository(Ref ref) {
  return ShopRepository(ref.watch(firebaseFirestoreProvider));
}

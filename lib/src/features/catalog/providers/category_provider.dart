import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/category.dart';
import '../data/category_repository.dart';

part 'category_provider.g.dart';

@riverpod
Stream<List<Category>> categories(Ref ref) {
  return ref.watch(categoryRepositoryProvider).watchCategories();
}

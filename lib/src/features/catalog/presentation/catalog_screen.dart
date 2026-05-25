import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../widgets/product_card.dart';
import '../providers/product_provider.dart';
import '../providers/category_provider.dart';
import '../../cart/providers/cart_provider.dart';
import '../../../core/theme/app_colors.dart';

class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({super.key});

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productsProvider);
    final categoriesAsync = ref.watch(categoriesProvider);

    final filteredProducts = productsAsync.when(
      data: (products) {
        if (_selectedCategory == 'All') {
          return products;
        }
        return products.where((p) => p.category == _selectedCategory).toList();
      },
      loading: () => [],
      error: (_, __) => [],
    );

    final cartItemCount = ref.watch(cartProvider).fold<int>(0, (sum, item) => sum + item.quantity);

    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/brand_logo.png',
          height: 40,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              context.push('/search');
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Category Filters
          SizedBox(
            height: 60,
            child: Container(
              color: AppColors.white,
              child: categoriesAsync.when(
                data: (categories) {
                  final categoryNames = ['All', ...categories.map((c) => c.name).toList()];
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.s),
                    scrollDirection: Axis.horizontal,
                    itemCount: categoryNames.length,
                    separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s),
                    itemBuilder: (context, index) {
                      final cat = categoryNames[index];
                      final isSelected = _selectedCategory == cat;
                      return ChoiceChip(
                        label: Text(cat),
                        selected: isSelected,
                        selectedColor: AppColors.primaryGreenLight,
                        labelStyle: TextStyle(
                          color: isSelected ? AppColors.primaryGreenDark : AppColors.darkGray,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedCategory = cat);
                        },
                      );
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => const Center(child: Text('Error loading categories')),
              ),
            ),
          ),
          const Divider(height: 1),
          // Product Grid
          Expanded(
            child: productsAsync.when(
              data: (_) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.m),
                child: GridView.builder(
                  itemCount: filteredProducts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.55,
                    crossAxisSpacing: AppSpacing.m,
                    mainAxisSpacing: AppSpacing.m,
                  ),
                  itemBuilder: (context, index) {
                    return ProductCard(product: filteredProducts[index]);
                  },
                ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                    const SizedBox(height: 16),
                    Text('Error loading products: $error'),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push('/cart');
        },
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.shopping_cart),
        label: Text('Cart ($cartItemCount)'),
      ),
    );
  }
}

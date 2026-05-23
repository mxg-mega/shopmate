import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../../cart/presentation/cart_screen.dart';
import '../../cart/providers/cart_provider.dart';

class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({super.key});

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = ['All', 'Grains', 'Oil', 'Meat'];

  @override
  Widget build(BuildContext context) {
    // Dummy Data for Kaduna Market
    final dummyProducts = [
      const Product(
        id: '1',
        name: 'Local Rice (50kg Bag)',
        description: 'Locally sourced 50kg bag of rice.',
        marketBasePrice: 55000,
        retailPrice: 60500,
        wholesalePrice: 57750,
        wholesaleThreshold: 5,
        category: 'Grains',
        imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e8ac?w=500&q=80',
        isAvailable: true,
      ),
      const Product(
        id: '2',
        name: 'Foreign Rice (50kg Bag)',
        description: 'Imported 50kg bag of rice.',
        marketBasePrice: 120000,
        retailPrice: 132000,
        wholesalePrice: 126000,
        wholesaleThreshold: 5,
        category: 'Grains',
        imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e8ac?w=500&q=80',
        isAvailable: true,
      ),
      const Product(
        id: '3',
        name: 'Vegetable Oil (25L Keg)',
        description: '25 Liters keg of cooking oil.',
        marketBasePrice: 72500,
        retailPrice: 79750,
        wholesalePrice: 76125,
        wholesaleThreshold: 5,
        category: 'Oil',
        imageUrl: 'https://images.unsplash.com/photo-1620021303120-d6dc9b9f71c9?w=500&q=80',
        isAvailable: true,
      ),
      const Product(
        id: '4',
        name: 'Brown Beans (100kg Bag)',
        description: '100kg bag of brown beans.',
        marketBasePrice: 115000,
        retailPrice: 126500,
        wholesalePrice: 120750,
        wholesaleThreshold: 2,
        category: 'Grains',
        imageUrl: 'https://images.unsplash.com/photo-1551326844-4df70f78d0e9?w=500&q=80',
        isAvailable: true,
      ),
    ];

    final filteredProducts = _selectedCategory == 'All'
        ? dummyProducts
        : dummyProducts.where((p) => p.category == _selectedCategory).toList();

    final cartItemCount = ref.watch(cartProvider).fold<int>(0, (sum, item) => sum + item.quantity);

    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/brand_logo.png',
          height: 40,
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Category Filters
          Container(
            height: 60,
            color: Colors.white,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = _selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  selectedColor: Colors.green[100],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.green[900] : Colors.grey[800],
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  onSelected: (selected) {
                    if (selected) setState(() => _selectedCategory = cat);
                  },
                );
              },
            ),
          ),
          const Divider(height: 1),
          // Product Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: GridView.builder(
                itemCount: filteredProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.55, 
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(product: filteredProducts[index]);
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CartScreen()));
        },
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.shopping_cart),
        label: Text('Cart ($cartItemCount)'),
      ),
    );
  }
}

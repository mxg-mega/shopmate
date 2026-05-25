import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopmate/src/features/cart/providers/cart_provider.dart';
import 'package:shopmate/src/features/catalog/models/product.dart';

void main() {
  group('CartProvider', () {
    late ProviderContainer container;
    late Cart cartNotifier;

    setUp(() {
      container = ProviderContainer();
      cartNotifier = container.read(cartProvider.notifier);
    });

    tearDown(() {
      container.dispose();
    });

    test('should start with empty cart', () {
      expect(container.read(cartProvider), isEmpty);
    });

    test('should add product to cart', () {
      final now = DateTime.now();
      final product = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product);

      expect(container.read(cartProvider).length, 1);
      expect(container.read(cartProvider).first.product.id, '1');
      expect(container.read(cartProvider).first.quantity, 1);
      expect(container.read(cartProvider).first.priceAtAdd, 1100);
      expect(container.read(cartProvider).first.addedAt, isNotNull);
    });

    test('should increment quantity when adding existing product', () {
      final now = DateTime.now();
      final product = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product);
      cartNotifier.addProduct(product);

      expect(container.read(cartProvider).length, 1);
      expect(container.read(cartProvider).first.quantity, 2);
    });

    test('should add product with custom quantity', () {
      final now = DateTime.now();
      final product = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product, quantity: 3);

      expect(container.read(cartProvider).length, 1);
      expect(container.read(cartProvider).first.quantity, 3);
    });

    test('should update quantity of existing item', () {
      final now = DateTime.now();
      final product = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product);
      cartNotifier.updateQuantity('1', 5);

      expect(container.read(cartProvider).first.quantity, 5);
    });

    test('should remove item when quantity is set to zero', () {
      final now = DateTime.now();
      final product = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product);
      cartNotifier.updateQuantity('1', 0);

      expect(container.read(cartProvider), isEmpty);
    });

    test('should remove item by ID', () {
      final now = DateTime.now();
      final product1 = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product 1',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      final product2 = Product(
        id: '2',
        shopId: 'shop1',
        name: 'Test Product 2',
        description: 'Test description',
        marketPrice: 2000,
        retailPrice: 2200,
        wholesalePrice: 2100,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product1);
      cartNotifier.addProduct(product2);
      cartNotifier.removeItem('1');

      expect(container.read(cartProvider).length, 1);
      expect(container.read(cartProvider).first.product.id, '2');
    });

    test('should clear all items', () {
      final now = DateTime.now();
      final product = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product);
      cartNotifier.clear();

      expect(container.read(cartProvider), isEmpty);
    });

    test('should set priceAtAdd correctly for wholesale quantity', () {
      final now = DateTime.now();
      final product = Product(
        id: '1',
        shopId: 'shop1',
        name: 'Test Product',
        description: 'Test description',
        marketPrice: 1000,
        retailPrice: 1100,
        wholesalePrice: 1050,
        wholesaleThreshold: 5,
        category: 'Test',
        images: const ['https://example.com/image.jpg'],
        isAvailable: true,
        createdAt: now,
        updatedAt: now,
      );

      cartNotifier.addProduct(product, quantity: 6);

      expect(container.read(cartProvider).first.priceAtAdd, 1050);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/cart_provider.dart';
import '../logic/price_calculator.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../orders/models/order.dart';
import '../../orders/data/order_repository.dart';
import '../../auth/providers/auth_provider.dart';

enum DeliveryOption { homeDelivery, pickup }

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  DeliveryOption _deliveryOption = DeliveryOption.pickup;

  double get _deliveryFee {
    return _deliveryOption == DeliveryOption.homeDelivery ? 1500.0 : 500.0; // Pickup = 500 collection charge
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = ref.watch(cartProvider);
    final user = ref.watch(authStateProvider);
    
    double subtotal = 0;
    for (var item in cartItems) {
      subtotal += PriceCalculator.calculate(item.product, item.quantity).totalPrice;
    }

    final total = subtotal + _deliveryFee;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Delivery Method', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              // Pickup
              RadioListTile<DeliveryOption>(
                title: const Text('Central Market Pickup'),
                subtitle: const Text('Collection Charge: ₦500'),
                value: DeliveryOption.pickup,
                groupValue: _deliveryOption,
                onChanged: (val) {
                  if (val != null) setState(() => _deliveryOption = val);
                },
                activeColor: Colors.green[700],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: _deliveryOption == DeliveryOption.pickup ? Colors.green : Colors.grey[300]!)),
              ),
              const SizedBox(height: 12),
              
              // Delivery
              RadioListTile<DeliveryOption>(
                title: const Text('Home Delivery'),
                subtitle: const Text('Delivery Fee: ₦1,500'),
                value: DeliveryOption.homeDelivery,
                groupValue: _deliveryOption,
                onChanged: (val) {
                  if (val != null) setState(() => _deliveryOption = val);
                },
                activeColor: Colors.green[700],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: _deliveryOption == DeliveryOption.homeDelivery ? Colors.green : Colors.grey[300]!)),
              ),
              const SizedBox(height: 32),
              
              Text('Order Summary', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal:', style: TextStyle(fontSize: 16)),
                          Text(formatNaira(subtotal), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_deliveryOption == DeliveryOption.pickup ? 'Collection Charge:' : 'Delivery Fee:', style: const TextStyle(fontSize: 16)),
                          Text(formatNaira(_deliveryFee), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(formatNaira(total), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (user != null && !user.isPhoneVerified)
                Container(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_outline, color: Colors.orange, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Phone Verification Required',
                        style: TextStyle(color: Colors.orange[800], fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (cartItems.isEmpty || (user != null && !user.isPhoneVerified)) ? null : () async {
                    final order = AppOrder(
                      items: cartItems,
                      subtotal: subtotal,
                      deliveryFee: _deliveryFee,
                      total: total,
                      deliveryMethod: _deliveryOption == DeliveryOption.homeDelivery ? 'Home Delivery' : 'Pickup',
                      createdAt: DateTime.now(),
                    );
                    
                    try {
                      await ref.read(orderRepositoryProvider).createOrder(order);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully!')));
                        ref.read(cartProvider.notifier).clear();
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to place order: $e')));
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Confirm Order'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

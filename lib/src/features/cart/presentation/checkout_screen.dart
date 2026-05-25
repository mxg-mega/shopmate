import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/cart_provider.dart';
import '../logic/price_calculator.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../orders/models/order.dart';
import '../../orders/data/order_repository.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/theme/app_colors.dart';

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
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Delivery Method', style: AppTextStyles.h3),
              const SizedBox(height: AppSpacing.m),
              
              // Delivery options using Radio widgets
              RadioListTile<DeliveryOption>(
                title: const Text('Central Market Pickup', style: AppTextStyles.bodyLarge),
                subtitle: const Text('Collection Charge: ₦500', style: AppTextStyles.bodyMedium),
                value: DeliveryOption.pickup,
                groupValue: _deliveryOption,
                onChanged: (val) {
                  if (val != null) setState(() => _deliveryOption = val);
                },
                activeColor: AppColors.primaryGreen,
              ),
              RadioListTile<DeliveryOption>(
                title: const Text('Home Delivery', style: AppTextStyles.bodyLarge),
                subtitle: const Text('Delivery Fee: ₦1,500', style: AppTextStyles.bodyMedium),
                value: DeliveryOption.homeDelivery,
                groupValue: _deliveryOption,
                onChanged: (val) {
                  if (val != null) setState(() => _deliveryOption = val);
                },
                activeColor: AppColors.primaryGreen,
              ),
              const SizedBox(height: AppSpacing.xl),
              
              Text('Order Summary', style: AppTextStyles.h3),
              const SizedBox(height: AppSpacing.m),
              
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppBorderRadius.large)),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.m),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal:', style: AppTextStyles.bodyLarge),
                          Text(formatNaira(subtotal), style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.m),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(_deliveryOption == DeliveryOption.pickup ? 'Collection Charge:' : 'Delivery Fee:', style: AppTextStyles.bodyLarge),
                          Text(formatNaira(_deliveryFee), style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const Divider(height: AppSpacing.l),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:', style: AppTextStyles.h4),
                          Text(formatNaira(total), style: AppTextStyles.h2.copyWith(color: AppColors.primaryGreen)),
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
        padding: const EdgeInsets.all(AppSpacing.l),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (user != null && !user.isPhoneVerified)
                Container(
                  padding: const EdgeInsets.only(bottom: AppSpacing.m),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.lock_outline, color: AppColors.warning, size: 20),
                      const SizedBox(width: AppSpacing.s),
                      Text(
                        'Phone Verification Required',
                        style: TextStyle(color: AppColors.warning, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (cartItems.isEmpty || (user != null && !user.isPhoneVerified)) ? null : () async {
                    final order = AppOrder(
                      userId: user!.id,
                      items: cartItems,
                      subtotal: subtotal,
                      deliveryFee: _deliveryFee,
                      total: total,
                      deliveryMethod: _deliveryOption == DeliveryOption.homeDelivery ? 'Home Delivery' : 'Pickup',
                      createdAt: DateTime.now(),
                      updatedAt: DateTime.now(),
                    );
                    
                    try {
                      await ref.read(orderRepositoryProvider).createOrder(order);
                      if (!mounted) return;
                      ref.read(cartProvider.notifier).clear();
                      if (!mounted) return;
                      final context = this.context;
                      context.pop();
                      context.push('/customer/orders');
                    } catch (e) {
                      if (!mounted) return;
                      final context = this.context;
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to place order: $e')));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppBorderRadius.large)),
                    textStyle: AppTextStyles.h4,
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

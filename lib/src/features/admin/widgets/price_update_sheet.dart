import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../catalog/models/product.dart';
import '../../catalog/data/product_repository.dart';

class PriceUpdateSheet extends ConsumerStatefulWidget {
  final Product product;

  const PriceUpdateSheet({super.key, required this.product});

  @override
  ConsumerState<PriceUpdateSheet> createState() => _PriceUpdateSheetState();
}

class _PriceUpdateSheetState extends ConsumerState<PriceUpdateSheet> {
  late TextEditingController _marketBaseController;
  late TextEditingController _retailController;
  late TextEditingController _wholesaleController;

  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _marketBaseController = TextEditingController(text: widget.product.marketBasePrice.toStringAsFixed(0));
    _retailController = TextEditingController(text: widget.product.retailPrice.toStringAsFixed(0));
    _wholesaleController = TextEditingController(text: widget.product.wholesalePrice.toStringAsFixed(0));
  }

  @override
  void dispose() {
    _marketBaseController.dispose();
    _retailController.dispose();
    _wholesaleController.dispose();
    super.dispose();
  }

  void _onMarketBaseChanged(String value) {
    final basePrice = double.tryParse(value) ?? 0.0;
    if (basePrice > 0) {
      // Auto-calculate Retail (+10%) and Wholesale (+5%)
      final retail = basePrice * 1.10;
      final wholesale = basePrice * 1.05;

      _retailController.text = retail.toStringAsFixed(0);
      _wholesaleController.text = wholesale.toStringAsFixed(0);
    }
  }

  Future<void> _syncToMarket() async {
    final base = double.tryParse(_marketBaseController.text) ?? widget.product.marketBasePrice;
    final retail = double.tryParse(_retailController.text) ?? widget.product.retailPrice;
    final wholesale = double.tryParse(_wholesaleController.text) ?? widget.product.wholesalePrice;

    setState(() {
      _isUpdating = true;
    });

    try {
      await ref.read(productRepositoryProvider).updateProductPrices(
            widget.product.id,
            marketBasePrice: base,
            retailPrice: retail,
            wholesalePrice: wholesale,
          );
      
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Prices synced to market successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error syncing prices: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUpdating = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Update ${widget.product.name}',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _marketBaseController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Market Base Price (₦)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.storefront),
              ),
              onChanged: _onMarketBaseChanged,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _retailController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Retail Price (₦) [Base + 10%]',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _wholesaleController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Wholesale Price (₦) [Base + 5%]',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.business),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _isUpdating ? null : _syncToMarket,
              icon: _isUpdating
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Icon(Icons.sync),
              label: Text(_isUpdating ? 'Syncing...' : 'Sync to Market'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

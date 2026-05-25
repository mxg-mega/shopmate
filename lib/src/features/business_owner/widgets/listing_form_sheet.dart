import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../catalog/data/product_listing_repository.dart';
import '../../catalog/models/product_listing.dart';

class ListingFormSheet extends ConsumerStatefulWidget {
  final String ownerId;
  final String ownerName;
  final ProductListing? existingListing;

  const ListingFormSheet({
    super.key,
    required this.ownerId,
    required this.ownerName,
    this.existingListing,
  });

  @override
  ConsumerState<ListingFormSheet> createState() => _ListingFormSheetState();
}

class _ListingFormSheetState extends ConsumerState<ListingFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _marketBaseController;
  late TextEditingController _retailController;
  late TextEditingController _wholesaleController;
  late TextEditingController _imageUrlController;
  late TextEditingController _thresholdController;
  
  String _selectedCategory = 'Grains';
  bool _isSubmitting = false;

  final List<String> _categories = ['Grains', 'Oil', 'Meat', 'Vegetables', 'Spices', 'Dairy', 'Uncategorized'];

  bool get _isEditing => widget.existingListing != null;

  @override
  void initState() {
    super.initState();
    final listing = widget.existingListing;
    _nameController = TextEditingController(text: listing?.productName ?? '');
    _descriptionController = TextEditingController(text: listing?.description ?? '');
    _marketBaseController = TextEditingController(text: listing?.marketBasePrice.toStringAsFixed(0) ?? '');
    _retailController = TextEditingController(text: listing?.retailPrice.toStringAsFixed(0) ?? '');
    _wholesaleController = TextEditingController(text: listing?.wholesalePrice.toStringAsFixed(0) ?? '');
    _imageUrlController = TextEditingController(text: listing?.imageUrl ?? '');
    _thresholdController = TextEditingController(text: listing?.wholesaleThreshold.toString() ?? '5');
    _selectedCategory = listing?.category ?? 'Grains';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _marketBaseController.dispose();
    _retailController.dispose();
    _wholesaleController.dispose();
    _imageUrlController.dispose();
    _thresholdController.dispose();
    super.dispose();
  }

  void _onMarketBaseChanged(String value) {
    final basePrice = double.tryParse(value) ?? 0.0;
    if (basePrice > 0) {
      final retail = basePrice * 1.10;
      final wholesale = basePrice * 1.05;
      _retailController.text = retail.toStringAsFixed(0);
      _wholesaleController.text = wholesale.toStringAsFixed(0);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final listing = ProductListing(
      id: widget.existingListing?.id ?? '',
      productName: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      marketBasePrice: double.parse(_marketBaseController.text),
      retailPrice: double.parse(_retailController.text),
      wholesalePrice: double.parse(_wholesaleController.text),
      wholesaleThreshold: int.parse(_thresholdController.text),
      imageUrl: _imageUrlController.text.trim(),
      category: _selectedCategory,
      ownerId: widget.ownerId,
      ownerName: widget.ownerName,
      status: ListingStatus.pending,
      createdAt: widget.existingListing?.createdAt ?? DateTime.now(),
    );

    try {
      final repo = ref.read(productListingRepositoryProvider);
      if (_isEditing) {
        await repo.updateListing(listing);
      } else {
        await repo.createListing(listing);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEditing ? 'Listing updated successfully' : 'Listing submitted for approval'),
            backgroundColor: const Color(0xFF1565C0),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24,
        right: 24,
        top: 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                _isEditing ? 'Edit Listing' : 'Add New Listing',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1565C0),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              
              // Product Name
              TextFormField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Product Name *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.shopping_bag_outlined),
                ),
                validator: (v) => v?.trim().isEmpty == true ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              
              // Description
              TextFormField(
                controller: _descriptionController,
                textInputAction: TextInputAction.next,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description_outlined),
                ),
              ),
              const SizedBox(height: 16),
              
              // Category Dropdown
              DropdownButtonFormField<String>(
                initialValue: _selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) => setState(() => _selectedCategory = v!),
              ),
              const SizedBox(height: 16),
              
              // Market Base Price
              TextFormField(
                controller: _marketBaseController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Market Base Price (₦) *',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.storefront),
                ),
                onChanged: _onMarketBaseChanged,
                validator: (v) {
                  if (v?.isEmpty == true) return 'Required';
                  if (double.tryParse(v!) == null) return 'Invalid number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Retail Price
              TextFormField(
                controller: _retailController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Retail Price (₦) [Base + 10%]',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (v) {
                  if (v?.isEmpty == true) return 'Required';
                  if (double.tryParse(v!) == null) return 'Invalid number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Wholesale Price
              TextFormField(
                controller: _wholesaleController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Wholesale Price (₦) [Base + 5%]',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.business_outlined),
                ),
                validator: (v) {
                  if (v?.isEmpty == true) return 'Required';
                  if (double.tryParse(v!) == null) return 'Invalid number';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // Wholesale Threshold
              TextFormField(
                controller: _thresholdController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Wholesale Threshold (qty)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.format_list_numbered),
                  helperText: 'Quantity needed to qualify for wholesale price',
                ),
              ),
              const SizedBox(height: 16),
              
              // Image URL
              TextFormField(
                controller: _imageUrlController,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Image URL',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.image_outlined),
                ),
              ),
              const SizedBox(height: 24),
              
              // Submit Button
              ElevatedButton.icon(
                onPressed: _isSubmitting ? null : _submit,
                icon: _isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : Icon(_isEditing ? Icons.check : Icons.add),
                label: Text(_isSubmitting 
                    ? 'Submitting...' 
                    : (_isEditing ? 'Update Listing' : 'Submit for Approval')),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              
              // Cancel Button
              TextButton(
                onPressed: _isSubmitting ? null : () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

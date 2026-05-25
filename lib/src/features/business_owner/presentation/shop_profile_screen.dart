import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/services/storage_service.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/models/app_user.dart';
import '../data/shop_repository.dart';
import '../models/shop.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ShopProfileScreen extends ConsumerStatefulWidget {
  const ShopProfileScreen({super.key});

  @override
  ConsumerState<ShopProfileScreen> createState() => _ShopProfileScreenState();
}

class _ShopProfileScreenState extends ConsumerState<ShopProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _phoneController = TextEditingController();
  
  String _imageUrl = '';
  bool _isUploading = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final authState = ref.read(authStateProvider);
    if (authState == null) return;

    final shop = await ref.read(shopRepositoryProvider).getShopByOwnerId(authState.id);
    if (shop != null) {
      setState(() {
        _nameController.text = shop.name;
        _descriptionController.text = shop.description;
        _locationController.text = shop.location;
        _phoneController.text = shop.phone;
        _imageUrl = shop.imageUrl;
      });
    }
  }

  Future<void> _pickImage() async {
    final imageFile = await ref.read(storageServiceProvider).pickImageFromGallery();
    if (imageFile == null) return;

    setState(() {
      _isUploading = true;
    });

    try {
      final url = await ref.read(storageServiceProvider).uploadImage(
        imageFile: imageFile,
        folder: 'shop_logos',
        fileName: '${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      setState(() {
        _imageUrl = url;
        _isUploading = false;
      });
    } catch (e) {
      setState(() {
        _isUploading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload image: $e')),
        );
      }
    }
  }

  Future<void> _removeImage() async {
    if (_imageUrl.isEmpty) return;

    setState(() {
      _imageUrl = '';
    });

    // Delete from storage
    try {
      await ref.read(storageServiceProvider).deleteImage(_imageUrl);
    } catch (e) {
      print('Failed to delete image from storage: $e');
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    final authState = ref.read(authStateProvider);
    if (authState == null) return;

    setState(() {
      _isUploading = true;
    });

    try {
      final existingShop = await ref.read(shopRepositoryProvider).getShopByOwnerId(authState.id);
      
      final shop = existingShop != null
          ? existingShop.copyWith(
              name: _nameController.text.trim(),
              description: _descriptionController.text.trim(),
              location: _locationController.text.trim(),
              phone: _phoneController.text.trim(),
              imageUrl: _imageUrl,
              updatedAt: DateTime.now(),
            )
          : Shop(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              ownerId: authState.id,
              name: _nameController.text.trim(),
              description: _descriptionController.text.trim(),
              location: _locationController.text.trim(),
              phone: _phoneController.text.trim(),
              imageUrl: _imageUrl,
              isActive: true,
              createdAt: DateTime.now(),
              updatedAt: DateTime.now(),
            );

      if (existingShop != null) {
        await ref.read(shopRepositoryProvider).updateShop(shop);
      } else {
        await ref.read(shopRepositoryProvider).createShop(shop);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Shop profile saved successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save profile: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);

    // Role-based access check
    if (authState == null || authState.role != UserRole.shopOwner) {
      return Scaffold(
        appBar: AppBar(title: const Text('Shop Profile')),
        body: const Center(
          child: Text('Access denied. Shop owners only.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Shop Logo Upload
              Center(
                child: GestureDetector(
                  onTap: _isUploading ? null : _pickImage,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: _isUploading
                        ? const Center(child: CircularProgressIndicator())
                        : _imageUrl.isNotEmpty
                            ? ClipOval(
                                child: CachedNetworkImage(
                                  imageUrl: _imageUrl,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                                  errorWidget: (context, url, error) => const Icon(Icons.error),
                                ),
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo, size: 40, color: Colors.grey[600]),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Add Logo',
                                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                  ),
                ),
              ),
              if (_imageUrl.isNotEmpty) ...[
                const SizedBox(height: 12),
                Center(
                  child: TextButton.icon(
                    onPressed: _removeImage,
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    label: const Text('Remove Logo', style: TextStyle(color: Colors.red)),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              // Shop Name
              Text(
                'Shop Information',
                style: AppTextStyles.h3,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Shop Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.store),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter shop name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              // Description
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              // Location
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              // Phone
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32.0),
              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: const Text('Save Profile'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopmate/src/core/theme/app_colors.dart';
import '../providers/auth_provider.dart';
import '../data/user_repository.dart';
import './widgets/phone_verification_dialog.dart';


class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  late TextEditingController _nameController;
  bool _isEditing = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authStateProvider);
    _nameController = TextEditingController(text: user?.name ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _updateProfile() async {
    final user = ref.read(authStateProvider);
    if (user == null) return;

    setState(() => _isLoading = true);
    try {
      final updatedUser = user.copyWith(name: _nameController.text.trim());
      await ref.read(userRepositoryProvider).updateUser(updatedUser);
      setState(() {
        _isEditing = false;
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update profile: $e')),
        );
      }
      setState(() => _isLoading = false);
    }
  }

  void _showVerificationDialog() {
    showDialog(
      context: context,
      builder: (context) => const PhoneVerificationDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider);
    if (user == null) return const Center(child: CircularProgressIndicator());

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => setState(() => _isEditing = true),
            )
          else
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => setState(() => _isEditing = false),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.primaryGreen,
              child: Icon(Icons.person, size: 50, color: AppColors.white),
            ),
            const SizedBox(height: AppSpacing.l),

            // Name field
            TextField(
              controller: _nameController,
              enabled: _isEditing,
              decoration: InputDecoration(
                labelText: 'Full Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppBorderRadius.large),
                ),
                prefixIcon: const Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: AppSpacing.m),

            // Email (ReadOnly)
            TextField(
              controller: TextEditingController(text: user.email),
              enabled: false,
              decoration: InputDecoration(
                labelText: 'Email Address',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppBorderRadius.large),
                ),
                prefixIcon: const Icon(Icons.email_outlined),
                filled: true,
                fillColor: AppColors.lightGray,
              ),
            ),
            const SizedBox(height: AppSpacing.m),

            // Phone with Status
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: TextEditingController(
                      text: user.phoneNumber ?? 'Not set',
                    ),
                    enabled: false,
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppBorderRadius.large),
                      ),
                      prefixIcon: const Icon(Icons.phone_android),
                      filled: true,
                      fillColor: AppColors.lightGray,
                      suffixIcon: user.isPhoneVerified
                          ? const Icon(Icons.check_circle, color: AppColors.success)
                          : const Icon(Icons.warning, color: AppColors.warning),
                    ),
                  ),
                ),
                if (!user.isPhoneVerified) ...[
                  const SizedBox(width: AppSpacing.s),
                  OutlinedButton(
                    onPressed: _showVerificationDialog,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.warning,
                      foregroundColor: AppColors.white,
                    ),
                    child: const Text('Verify'),
                  ),
                ],
              ],
            ),

            const SizedBox(height: AppSpacing.xl),

            if (_isEditing)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _updateProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppBorderRadius.large),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.white,
                          ),
                        )
                      : const Text('Save Changes'),
                ),
              ),

            const SizedBox(height: AppSpacing.xxl),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.error),
              title: const Text(
                'Logout',
                style: TextStyle(color: AppColors.error),
              ),
              onTap: () => ref.read(authStateProvider.notifier).logout(),
            ),
          ],
        ),
      ),
    );
  }
}

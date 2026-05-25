import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/models/app_user.dart';
import '../../features/auth/presentation/widgets/phone_verification_dialog.dart';

class BottomNavigationWrapper extends ConsumerWidget {
  final Widget child;

  const BottomNavigationWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider);
    if (user == null) return child;

    final isAdmin = user.role == UserRole.admin;
    final isBusinessOwner = user.role == UserRole.shopOwner;
    final location = GoRouterState.of(context).matchedLocation;

    // Determine current index based on route
    int currentIndex = 0;
    if (isAdmin) {
      if (location.startsWith('/admin/dashboard') || location.startsWith('/admin/sourcing')) currentIndex = 0;
      else if (location.startsWith('/admin/orders')) currentIndex = 1;
      else if (location.startsWith('/admin/listings')) currentIndex = 2;
      else if (location.startsWith('/admin/categories')) currentIndex = 3;
    } else if (isBusinessOwner) {
      if (location.startsWith('/shop-owner/listings')) currentIndex = 0;
      else if (location.startsWith('/shop-owner/market')) currentIndex = 1;
      else if (location.startsWith('/shop-owner/profile') || location.startsWith('/shop-owner/shop-profile')) currentIndex = 2;
    } else {
      if (location.startsWith('/customer/market') || location.startsWith('/catalog')) currentIndex = 0;
      else if (location.startsWith('/customer/orders')) currentIndex = 1;
      else if (location.startsWith('/customer/profile')) currentIndex = 2;
    }

    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/brand_logo.png',
          height: 35,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authStateProvider.notifier).logout(),
          ),
        ],
      ),
      body: Column(
        children: [
          if (!isAdmin && !user.isPhoneVerified && !isBusinessOwner)
            SizedBox(
              width: double.infinity,
              child: Container(
                color: Colors.orange[100],
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: Colors.orange),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Please verify your phone number to place orders.',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => const PhoneVerificationDialog(),
                        );
                      },
                      child: const Text('Verify Now'),
                    ),
                  ],
                ),
              ),
            ),
          Expanded(child: child),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          if (isAdmin) {
            switch (index) {
              case 0:
                context.push('/admin/dashboard');
                break;
              case 1:
                context.push('/admin/orders');
                break;
              case 2:
                context.push('/admin/listings');
                break;
              case 3:
                context.push('/admin/categories');
                break;
            }
          } else if (isBusinessOwner) {
            switch (index) {
              case 0:
                context.push('/shop-owner/listings');
                break;
              case 1:
                context.push('/shop-owner/market');
                break;
              case 2:
                context.push('/shop-owner/profile');
                break;
            }
          } else {
            switch (index) {
              case 0:
                context.push('/customer/market');
                break;
              case 1:
                context.push('/customer/orders');
                break;
              case 2:
                context.push('/customer/profile');
                break;
            }
          }
        },
        selectedItemColor: isAdmin ? Colors.blueGrey[800] : (isBusinessOwner ? const Color(0xFF1565C0) : Colors.green[800]),
        items: isAdmin
            ? const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard),
                  label: 'Dashboard',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.list_alt),
                  label: 'Orders',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.approval),
                  label: 'Listings',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.category),
                  label: 'Categories',
                ),
              ]
            : isBusinessOwner
                ? const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.storefront),
                      label: 'My Listings',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.store),
                      label: 'Market',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ]
                : const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.store),
                      label: 'Market',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.receipt_long),
                      label: 'My Orders',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                  ],
      ),
    );
  }
}

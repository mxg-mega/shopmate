import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shopmate/src/features/auth/presentation/login_page.dart';
import 'package:shopmate/src/features/auth/presentation/profile_page.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/models/app_user.dart';
import '../../features/catalog/presentation/catalog_screen.dart';
import '../../features/admin/presentation/admin_products_screen.dart';
import '../../features/orders/presentation/admin_orders_screen.dart';
import '../../features/admin/presentation/admin_listings_screen.dart';
import '../../features/business_owner/presentation/business_owner_products_screen.dart';
import '../../features/orders/presentation/customer_orders_screen.dart';
import '../../features/auth/presentation/widgets/phone_verification_dialog.dart';

class MainScaffold extends ConsumerStatefulWidget {
  const MainScaffold({super.key});

  @override
  ConsumerState<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends ConsumerState<MainScaffold> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authStateProvider);

    if (user == null) {
      return const LoginPage();
    }

    final isAdmin = user.role == UserRole.admin;
    final isBusinessOwner = user.role == UserRole.shopOwner;

    final customerScreens = [
      const CatalogScreen(),
      const CustomerOrdersScreen(),
      const ProfilePage(),
    ];

    final businessOwnerScreens = [
      const BusinessOwnerProductsScreen(),
      const CatalogScreen(),
      const ProfilePage(),
    ];

    final adminScreens = [
      const AdminProductsScreen(),
      const AdminOrdersScreen(),
      const AdminListingsScreen(),
    ];

    final screens = isAdmin
        ? adminScreens
        : (isBusinessOwner ? businessOwnerScreens : customerScreens);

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
          Expanded(child: screens[_currentIndex]),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        selectedItemColor: isAdmin ? Colors.blueGrey[800] : (isBusinessOwner ? const Color(0xFF1565C0) : Colors.green[800]),
        items: isAdmin
            ? const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.admin_panel_settings),
                  label: 'Sourcing',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.list_alt),
                  label: 'Orders',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.approval),
                  label: 'Listings',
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

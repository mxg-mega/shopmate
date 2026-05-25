import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/profile_page.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/models/app_user.dart';
import '../../features/catalog/presentation/catalog_screen.dart';
import '../../features/catalog/presentation/product_detail_screen.dart';
import '../../features/catalog/presentation/search_screen.dart';
import '../../features/catalog/models/product.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/cart/presentation/checkout_screen.dart';
import '../../features/admin/presentation/admin_products_screen.dart';
import '../../features/admin/presentation/admin_categories_screen.dart';
import '../../features/orders/presentation/admin_orders_screen.dart';
import '../../features/orders/presentation/admin_order_detail_screen.dart';
import '../../features/admin/presentation/admin_listings_screen.dart';
import '../../features/admin/presentation/admin_dashboard_screen.dart';
import '../../features/business_owner/presentation/business_owner_products_screen.dart';
import '../../features/business_owner/presentation/shop_profile_screen.dart';
import '../../features/orders/presentation/customer_orders_screen.dart';
import '../../core/presentation/bottom_navigation_wrapper.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isAuthenticated = authState != null;
      final isLoginPage = state.matchedLocation == '/login';

      if (!isAuthenticated && !isLoginPage) {
        return '/login';
      }

      if (isAuthenticated && isLoginPage) {
        final user = authState;
        switch (user.role) {
          case UserRole.admin:
            return '/admin/sourcing';
          case UserRole.shopOwner:
            return '/shop-owner/listings';
          case UserRole.customer:
            return '/customer/market';
          default:
            return '/customer/market';
        }
      }

      // Role-based access control
      if (isAuthenticated) {
        final user = authState;
        final location = state.matchedLocation;

        // Admin routes
        if (location.startsWith('/admin') && user.role != UserRole.admin) {
          return _getHomeRouteForRole(user.role);
        }

        // Shop owner routes
        if (location.startsWith('/shop-owner') && user.role != UserRole.shopOwner) {
          return _getHomeRouteForRole(user.role);
        }

        // Customer-only routes
        if ((location.startsWith('/cart') || location.startsWith('/checkout')) &&
            user.role != UserRole.customer) {
          return _getHomeRouteForRole(user.role);
        }
      }

      return null;
    },
    routes: [
      // Login route
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),

      // Customer routes
      GoRoute(
        path: '/customer/market',
        builder: (context, state) => const BottomNavigationWrapper(
          child: CatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/customer/orders',
        builder: (context, state) => const BottomNavigationWrapper(
          child: CustomerOrdersScreen(),
        ),
      ),
      GoRoute(
        path: '/customer/profile',
        builder: (context, state) => const BottomNavigationWrapper(
          child: ProfilePage(),
        ),
      ),

      // Shop owner routes
      GoRoute(
        path: '/shop-owner/listings',
        builder: (context, state) => const BottomNavigationWrapper(
          child: BusinessOwnerProductsScreen(),
        ),
      ),
      GoRoute(
        path: '/shop-owner/market',
        builder: (context, state) => const BottomNavigationWrapper(
          child: CatalogScreen(),
        ),
      ),
      GoRoute(
        path: '/shop-owner/profile',
        builder: (context, state) => const BottomNavigationWrapper(
          child: ProfilePage(),
        ),
      ),
      GoRoute(
        path: '/shop-owner/shop-profile',
        builder: (context, state) => const BottomNavigationWrapper(
          child: ShopProfileScreen(),
        ),
      ),

      // Admin routes
      GoRoute(
        path: '/admin/dashboard',
        builder: (context, state) => const BottomNavigationWrapper(
          child: AdminDashboardScreen(),
        ),
      ),
      GoRoute(
        path: '/admin/sourcing',
        builder: (context, state) => const BottomNavigationWrapper(
          child: AdminProductsScreen(),
        ),
      ),
      GoRoute(
        path: '/admin/orders',
        builder: (context, state) => const BottomNavigationWrapper(
          child: AdminOrdersScreen(),
        ),
      ),
      GoRoute(
        path: '/admin/orders/:orderId',
        builder: (context, state) {
          final orderId = state.pathParameters['orderId']!;
          return AdminOrderDetailScreen(orderId: orderId);
        },
      ),
      GoRoute(
        path: '/admin/listings',
        builder: (context, state) => const BottomNavigationWrapper(
          child: AdminListingsScreen(),
        ),
      ),
      GoRoute(
        path: '/admin/categories',
        builder: (context, state) => const BottomNavigationWrapper(
          child: AdminCategoriesScreen(),
        ),
      ),

      // Shared routes
      GoRoute(
        path: '/catalog/product/:id',
        builder: (context, state) {
          final productId = state.pathParameters['id']!;
          // TODO: Fetch product by ID and pass to ProductDetailScreen
          // For now, we'll need to update ProductDetailScreen to accept productId
          return BottomNavigationWrapper(
            child: ProductDetailScreen(
              product: _getProductById(productId),
            ),
          );
        },
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const BottomNavigationWrapper(
          child: CartScreen(),
        ),
      ),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const BottomNavigationWrapper(
          child: CheckoutScreen(),
        ),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const BottomNavigationWrapper(
          child: SearchScreen(),
        ),
      ),

      // Root redirect
      GoRoute(
        path: '/',
        redirect: (context, state) {
          if (authState == null) {
            return '/login';
          }
          return _getHomeRouteForRole(authState.role);
        },
      ),
    ],
  );
});

String _getHomeRouteForRole(UserRole role) {
  switch (role) {
    case UserRole.admin:
      return '/admin/sourcing';
    case UserRole.shopOwner:
      return '/shop-owner/listings';
    case UserRole.customer:
      return '/customer/market';
    default:
      return '/customer/market';
  }
}

// TODO: Replace with actual product fetching logic
Product _getProductById(String id) {
  // This is a placeholder - in production, fetch from Firestore
  final now = DateTime.now();
  return Product(
    id: id,
    shopId: 'shop1',
    name: 'Product',
    description: 'Description',
    marketPrice: 1000,
    retailPrice: 1100,
    wholesalePrice: 1050,
    wholesaleThreshold: 5,
    category: 'Test',
    images: const [],
    isAvailable: true,
    createdAt: now,
    updatedAt: now,
  );
}

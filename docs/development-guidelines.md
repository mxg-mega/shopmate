# ShopMate Development Guidelines

This document serves as the primary reference for AI agents and developers working on the ShopMate project. It establishes coding standards, best practices, and workflow expectations.

## Project Overview

**ShopMate** is a hyperlocal grocery delivery app for Kaduna, Nigeria. The app enables customers to browse products, place orders, book laundry services, and track deliveries through a Bolt-like shopper system.

### Key Characteristics
- **Target Market**: Kaduna, Nigeria (Central Market, Barnawa, Malali, Kawo, etc.)
- **Currency**: Nigerian Naira (NGN - ₦)
- **Architecture**: Feature-First Clean Architecture
- **Platform**: Flutter (cross-platform: Android, iOS, Web, Windows)
- **Backend**: Firebase (Firestore, Auth, Cloud Functions, Storage)

## Coding Standards

### Dart/Flutter Standards

#### 1. Null Safety
- Strict null-safety enforcement
- Use `?` for nullable types only when necessary
- Prefer non-nullable types with default values
- Use `!` operator sparingly and only when you're certain the value is non-null

#### 2. Const Constructors
- Use `const` constructors wherever possible
- Helps with performance and widget rebuild optimization
- Example:
  ```dart
  const Text('Hello')  // ✅ Good
  Text('Hello')        // ❌ Avoid when const is possible
  ```

#### 3. Final Properties
- Always use `final` for class properties in Models
- Prevents accidental reassignment
- Example:
  ```dart
  class Product {
    final String id;
    final String name;
    final double price;  // ✅ Good
  }
  ```

#### 4. Widget Composition
- Prefer composition over inheritance
- Use `ConsumerWidget` and `ConsumerStatefulWidget` from Riverpod
- Keep widgets focused and single-purpose

### Node.js/Cloud Functions Standards

#### 1. Error Handling
- Always wrap async operations in try-catch blocks
- Log errors with context using `console.error`
- Return meaningful error messages to clients

#### 2. Firestore Operations
- Use transactions for multi-document operations
- Batch writes when possible to reduce costs
- Implement proper security rules on Firestore

## Routing with GoRouter

### Routing Guidelines
- Use `go_router` package for all navigation
- Use `context.go()` for navigation (replaces `Navigator.push`)
- Use `context.goNamed()` for named routes if defined
- Use `context.pop()` to go back (replaces `Navigator.pop`)
- Never use `Navigator.push`, `Navigator.pop`, or `MaterialPageRoute` directly
- All routes are defined in `lib/src/core/router/app_router.dart`

### Route Structure
```
/login - Login page (unauthenticated only)
/customer/market - Customer catalog
/customer/orders - Customer orders
/customer/profile - Customer profile
/shop-owner/listings - Shop owner listings
/shop-owner/market - Shop owner catalog
/shop-owner/profile - Shop owner profile
/shop-owner/shop-profile - Shop owner profile edit
/admin/sourcing - Admin product sourcing
/admin/orders - Admin orders
/admin/listings - Admin listings
/catalog/product/:id - Product detail (parameterized)
/cart - Shopping cart
/checkout - Checkout screen
/search - Search screen
```

### Authentication Guards
- Unauthenticated users are redirected to `/login`
- Authenticated users are redirected to role-based home route
- Role-based access control prevents cross-role navigation
- Admin routes: `/admin/*` (admin only)
- Shop owner routes: `/shop-owner/*` (shop owner only)
- Customer-only routes: `/cart`, `/checkout` (customer only)

### Navigation Examples
```dart
// Navigate to a route (preserves back button)
context.push('/catalog/product/${product.id}');

// Navigate to search
context.push('/search');

// Replace entire route stack (use sparingly)
context.go('/login');

// Go back
context.pop();

// Navigate with parameters
context.push('/catalog/product/123');
```

### Bottom Navigation
- Bottom navigation is handled by `BottomNavigationWrapper`
- Active tab is determined by current route location
- Tapping tabs navigates to corresponding route
- Wrapper is applied to all authenticated routes except login

## Architecture Patterns

### Feature-First Clean Architecture

The project follows a feature-first structure under `lib/src/features/`:

```
lib/src/features/
├── feature_name/
│   ├── data/          # Data models, repositories, data sources
│   ├── domain/        # Use cases, entities
│   └── presentation/  # UI components, controllers, state
```

### State Management with Riverpod

#### Provider Guidelines
- Use `@riverpod` annotations (Riverpod 3.0+ style)
- Generate providers using `build_runner`
- Keep providers focused and single-responsibility
- Use `ConsumerWidget` for widgets that need state
- Use `ref.watch()` for reading state
- Use `ref.read()` for one-time reads (e.g., in callbacks)

#### Provider Types
- `@riverpod` for simple value providers
- `@riverpod` for async value providers (AsyncValue)
- `@riverpod` for state notifier providers
- `@riverpod` for stream providers (real-time data)

Example:
```dart
@riverpod
class ProductList extends _$ProductList {
  @override
  Future<List<Product>> build() async {
    // Fetch products from Firestore
    return [];
  }
}
```

## Firebase Integration Guidelines

### Firestore
- Use collections with plural names (e.g., `products`, `orders`, `users`)
- Use document IDs that are meaningful or auto-generated
- Implement indexes for complex queries
- Use subcollections for hierarchical data

### Authentication
- Use Firebase Auth for user authentication
- Implement OTP-based phone authentication for Nigerian users
- Store user profiles in Firestore `users` collection
- Use custom claims for role-based access (admin, driver, etc.)

### Cloud Functions
- Use Firebase Functions v2 syntax
- Implement server-side validation for critical operations
- Use triggers for data consistency (e.g., order price verification)
- Keep functions focused and single-purpose

### Storage
- Use Firebase Storage for product images
- Implement image compression before upload
- Use organized folder structure (e.g., `products/{productId}/images/`)

## Code Generation Workflow

### build_runner Commands

After creating or modifying models/providers, you MUST run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### When to Run build_runner
- After adding `@JsonSerializable` to a model
- After adding `@riverpod` to a provider
- After modifying model fields
- After adding new providers

### Code Generation Annotations

#### Models (JSON Serialization)
```dart
@JsonSerializable()
class Product {
  final String id;
  final String name;
  final double marketPrice;
  final double retailPrice;
  final double wholesalePrice;

  Product({
    required this.id,
    required this.name,
    required this.marketPrice,
    required this.retailPrice,
    required this.wholesalePrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);
}
```

#### Providers (Riverpod)
```dart
@riverpod
class ProductNotifier extends _$ProductNotifier {
  @override
  Product build() {
    return Product.initial();
  }

  void updatePrice(double newPrice) {
    state = state.copyWith(retailPrice: newPrice);
  }
}
```

## Do's and Don'ts Checklist

### ✅ DO
- Use `const` constructors for widgets and immutable objects
- Use `final` for class properties
- Use `cached_network_image` for product thumbnails
- Use `SizedBox` for spacing instead of `Container`
- Run `build_runner` after model/provider changes
- Run `dart analyze` to check for import mistakes and code errors before committing
- Handle null-safety strictly
- Use `TextInputAction.next` for form fields in sequences
- Implement proper error handling with user-friendly messages
- Use Firestore `update()` for partial updates (e.g., market price updates)
- Follow feature-first architecture
- Write focused, single-purpose functions
- Use meaningful variable and function names

### ❌ DON'T
- Use `Container` just for spacing (use `SizedBox`)
- Use `!` operator without being certain of non-null
- Forget to run `build_runner` after code generation changes
- Skip running `dart analyze` before committing code
- Hardcode currency symbols (use `intl` package)
- Ignore error handling in async operations
- Create overly complex widgets (break them down)
- Use magic numbers (define constants)
- Skip null-safety checks
- Use `setState` directly (use Riverpod providers)
- Create deeply nested widget trees (extract components)
- Ignore performance implications of rebuilds

## File Naming Conventions

### Dart Files
- Use `snake_case` for file names
- Match file name to primary class/function
- Example: `product_model.dart`, `product_list_screen.dart`

### Directory Structure
```
lib/src/features/
├── auth/
│   ├── data/
│   │   ├── models/
│   │   │   └── user_model.dart
│   │   └── repositories/
│   │       └── auth_repository.dart
│   ├── domain/
│   │   └── use_cases/
│   │       └── login_use_case.dart
│   └── presentation/
│       ├── pages/
│       │   └── login_page.dart
│       └── providers/
│           └── auth_provider.dart
```

### Firebase Functions
- Use `camelCase` for function names
- Export functions from `index.js`
- Example: `verifyOrderPrice`, `sendPushNotification`

## Testing Guidelines

### Unit Tests
- Test business logic in isolation
- Mock external dependencies (Firebase, repositories)
- Test edge cases and error scenarios
- Aim for high coverage of critical paths

### Widget Tests
- Test widget rendering and interactions
- Use `pumpWidget` for widget testing
- Test provider integration
- Verify UI updates based on state changes

### Integration Tests
- Test complete user flows
- Test Firebase integration with emulators
- Verify end-to-end functionality

## Git Workflow and Commit Conventions

### Branch Strategy
- `main` - Production-ready code
- `develop` - Integration branch for features
- `feature/feature-name` - Feature branches
- `fix/bug-description` - Bug fix branches

### Commit Message Format
```
<type>(<scope>): <subject>

<body>

<footer>
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `refactor`: Code refactoring
- `docs`: Documentation changes
- `test`: Test additions/changes
- `chore`: Build process or auxiliary tool changes

Example:
```
feat(auth): add OTP-based phone authentication

Implement Firebase Auth phone authentication with OTP verification.
Includes UI for phone number input and OTP entry.

Closes #123
```

## Currency & Localization Rules

### Currency Formatting
- All financial values in NGN (Nigerian Naira)
- Use `intl` package for formatting
- Symbol must be '₦'
- Use `NumberFormat.currency(symbol: '₦', decimalDigits: 0)`

Example:
```dart
final currencyFormat = NumberFormat.currency(symbol: '₦', decimalDigits: 0);
final formattedPrice = currencyFormat.format(1500); // ₦1,500
```

### Location Context
- Primary service area: Kaduna, Nigeria
- Key areas: Central Market, Barnawa, Malali, Kawo
- All location-specific features should consider these areas

## Business Logic Constraints

### Pricing Model
Every product has three price points:
- `marketPrice` - Base price from market
- `retailPrice` - Market price + 10% (default)
- `wholesalePrice` - Market price + 5% (default)

### Wholesale Trigger
- Define `wholesaleThreshold` (default: 5 items)
- If quantity >= threshold, use `wholesalePrice`
- Otherwise, use `retailPrice`

### Monetization Fees
- `deliveryFee` - Based on distance (base + per-km rate)
- `itemCollectionFee` - Fixed per order or per heavy item

Example calculation:
```dart
const deliveryFeeBase = 500; // NGN
const deliveryFeePerKm = 200; // NGN
const itemCollectionFee = 250; // NGN

final deliveryFee = deliveryFeeBase + (deliveryFeePerKm * distanceKm);
final total = subtotal + deliveryFee + itemCollectionFee;
```

## Admin & Market Update Logic

### Quick Price Updates
- Admin UI must allow fast price updates while in market
- Use `TextInputAction.next` for rapid field navigation
- Auto-calculate suggested prices:
  - `retailPrice` = `marketBasePrice` + 10%
  - `wholesalePrice` = `marketBasePrice` + 5%
- Allow manual overrides of auto-calculated values
- Use Firestore `update()` for minimal data usage

### Update Pattern
```dart
// Update only the price fields
await firestore.collection('products').doc(productId).update({
  'marketPrice': newMarketPrice,
  'retailPrice': calculatedRetailPrice,
  'wholesalePrice': calculatedWholesalePrice,
  'updatedAt': FieldValue.serverTimestamp(),
});
```

## Onboarding Checklist for New Developers/AI Agents

### Setup
- [ ] Clone repository
- [ ] Install Flutter SDK (3.11+)
- [ ] Install dependencies: `flutter pub get`
- [ ] Configure Firebase (follow firebase.json)
- [ ] Review [GEMINI.md](../GEMINI.md) for project context
- [ ] Read this development guidelines document
- [ ] Review [tech-stack.md](tech-stack.md)
- [ ] Review [prd.md](prd.md) for product understanding

### Development Workflow
- [ ] Understand feature-first architecture
- [ ] Learn Riverpod state management
- [ ] Set up code generation: `dart run build_runner build --delete-conflicting-outputs`
- [ ] Review existing features in `lib/src/features/`
- [ ] Understand Firebase integration patterns
- [ ] Learn currency formatting with `intl`

### Before Starting Work
- [ ] Read relevant PRD section for feature context
- [ ] Review TRD for technical requirements
- [ ] Check design guide for UI specifications
- [ ] Review timeline for phase context
- [ ] Create feature branch from `develop`
- [ ] Run `flutter analyze` to check for issues

### During Development
- [ ] Follow coding standards in this document
- [ ] Use `const` constructors
- [ ] Use `final` for properties
- [ ] Run `build_runner` after model/provider changes
- [ ] Write tests for new functionality
- [ ] Commit frequently with descriptive messages

### Before Submitting
- [ ] Run `flutter analyze`
- [ ] Run `flutter test`
- [ ] Run `dart run build_runner build --delete-conflicting-outputs`
- [ ] Test on target platforms (Android/iOS)
- [ ] Verify Firebase integration works
- [ ] Check currency formatting
- [ ] Ensure no hardcoded values
- [ ] Update documentation if needed

## Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev/)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- [Project GEMINI.md](../GEMINI.md) - Project-specific instructions

## Workflow Orchestration (from GEMINI.md)

### Plan Node Default
- Enter plan mode for ANY non-trivial task (3+ steps or architectural decisions)
- If something goes sideways, STOP and re-plan immediately
- Write detailed specs upfront to reduce ambiguity

### Subagent Strategy
- Use subagents to keep main context window clean
- Offload research, exploration, and parallel analysis
- One task per subagent for focused execution

### Self-Improvement Loop
- After corrections from user: update lessons learned
- Write rules to prevent same mistakes
- Review lessons at session start

### Verification Before Done
- Never mark task complete without proving it works
- Run tests, check logs, demonstrate correctness
- Ask: "Would a staff engineer approve this?"

### Demand Elegance (Balanced)
- For non-trivial changes: pause and ask "is there a more elegant way?"
- Skip this for simple, obvious fixes
- Challenge your own work before presenting

### Autonomous Bug Fixing
- When given bug report: just fix it
- Point at logs, errors, failing tests then resolve
- Zero context switching required from user

## Core Principles

1. **Simplicity First**: Make every change as simple as possible
2. **No Laziness**: Find root causes. No temporary fixes
3. **Minimal Impact**: Changes should only touch what's necessary
4. **Senior Standards**: Maintain high code quality at all times

---

**Last Updated**: 2026-05-23
**Maintained By**: ShopMate Development Team

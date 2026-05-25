# Deferred Implementations

This document tracks features and implementations that have been deferred to future phases for MVP scope management.

## Phase 2 Deferred Items

### Dynamic Categories
**Status**: ✅ Completed
**Completion Date**: 2026-05-25
**Implementation**: Created Category model, CategoryRepository, category_provider, and AdminCategoriesScreen. Categories are now fetched from Firestore and managed through admin panel.
**Implementation Location**: 
- `lib/src/features/catalog/models/category.dart`
- `lib/src/features/catalog/data/category_repository.dart`
- `lib/src/features/catalog/providers/category_provider.dart`
- `lib/src/features/admin/presentation/admin_categories_screen.dart`

### Firebase Storage Integration
**Status**: ✅ Completed
**Completion Date**: 2026-05-25
**Implementation**: Added firebase_storage and image_picker dependencies. Created StorageService with upload/delete methods. Added image upload widget for shop profiles.
**Implementation Location**:
- `lib/src/core/services/storage_service.dart`
- `lib/src/features/admin/widgets/image_upload_widget.dart`
- `lib/src/features/business_owner/presentation/shop_profile_screen.dart`

### Real Product Data Integration
**Status**: ✅ Completed
**Completion Date**: 2026-05-25
**Implementation**: Replaced dummy data in catalog_screen.dart with real Firestore data using ProductRepository's watchProducts().
**Implementation Location**: `lib/src/features/catalog/presentation/catalog_screen.dart`

### Search Screen Integration with Use Case
**Status**: ✅ Completed
**Completion Date**: 2026-05-25
**Implementation**: Integrated search_screen.dart with SearchProductsUseCase for real-time search across Firestore products.
**Implementation Location**: 
- `lib/src/features/catalog/presentation/search_screen.dart`
- `lib/src/features/catalog/providers/search_products_use_case_provider.dart`

### Shop Profile Save Logic
**Status**: ✅ Completed
**Completion Date**: 2026-05-25
**Implementation**: Created Shop model and ShopRepository. Implemented Firestore save logic in shop_profile_screen.dart with image upload support.
**Implementation Location**:
- `lib/src/features/business_owner/models/shop.dart`
- `lib/src/features/business_owner/data/shop_repository.dart`
- `lib/src/features/business_owner/providers/shop_provider.dart`
- `lib/src/features/business_owner/presentation/shop_profile_screen.dart`

## Phase 3 Deferred Items

### Shop Owner Product Listings
**Status**: Deferred to Phase 4
**Reason**: For MVP, admin should be the ones listing products to make things easier. Shop owners can add products but will need admin approval.
**Implementation Plan**:
- Build shop owner product listing flow
- Implement admin approval workflow
- Add notification system for approvals

### Driver Flow
**Status**: Deferred to Phase 4
**Reason**: Driver registration, order assignment, and location tracking will be implemented in Phase 4 (Service Booking & Shopper System).

## Notes

- All Phase 2 deferred items have been completed as of 2026-05-25
- Each deferred item has a clear implementation plan and target phase
- TODO comments have been replaced with actual implementations
- This document should be updated as deferred items are implemented or new items are identified

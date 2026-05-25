# Phase 2 Analysis: Catalog & Cart Features

## Current State Analysis

### Catalog Feature

#### Data Models
**Product Model** (`lib/src/features/catalog/models/product.dart`)
- ✅ Has: id, name, description, marketBasePrice, retailPrice, wholesalePrice, wholesaleThreshold, imageUrl, category, isAvailable
- ❌ Missing TRD fields:
  - `shopId` - Reference to shops collection
  - `images` - Array of image URLs (currently single `imageUrl`)
  - `unit` - 'kg', 'piece', 'liter', etc.
  - `stock` - Available stock quantity
  - `isFeatured` - Featured product flag
  - `tags` - Search tags array
  - `rating` - Average rating (0-5)
  - `reviewCount` - Total reviews
  - `createdAt` - Creation timestamp
  - `updatedAt` - Update timestamp

**ProductListing Model** (`lib/src/features/catalog/models/product_listing.dart`)
- ✅ Has approval workflow (pending, approved, rejected)
- ✅ Has owner information
- ❌ Missing TRD alignment for products collection

#### Architecture
- ❌ Missing domain/use_cases layer (violates clean architecture)
- ✅ Has data repositories
- ✅ Has providers

#### UI Components
**Catalog Screen** (`lib/src/features/catalog/presentation/catalog_screen.dart`)
- ❌ Uses dummy data instead of Firestore
- ❌ Hardcoded colors (`Color(0xFF2E7D32)`) instead of design system
- ❌ Hardcoded spacing values
- ❌ Missing search functionality
- ❌ Categories are hardcoded
- ❌ No const constructors
- ❌ Uses Container for spacing instead of SizedBox

### Cart Feature

#### Data Models
**CartItem Model** (`lib/src/features/cart/models/cart_item.dart`)
- ✅ Has: product, quantity
- ❌ Missing:
  - `priceAtAdd` - Price when item was added (preserves price if product price changes)
  - `addedAt` - Timestamp when item was added

#### Architecture
- ❌ Missing domain/use_cases layer
- ✅ Has providers
- ✅ Has price calculator logic

#### UI Components
**Cart Screen** (`lib/src/features/cart/presentation/cart_screen.dart`)
- ❌ Hardcoded colors instead of design system
- ❌ Hardcoded spacing values
- ❌ No const constructors
- ❌ Uses Container for spacing

**Checkout Screen** (`lib/src/features/cart/presentation/checkout_screen.dart`)
- ❌ Deprecated Flutter APIs (groupValue, onChanged - should use RadioGroup)
- ❌ BuildContext used across async gaps without proper mounted checks
- ❌ Hardcoded colors

## Refactoring Requirements

### Priority 1: Data Model Updates (TRD Compliance)
1. Update Product model to include all TRD fields
2. Change `imageUrl` to `images` (array)
3. Add missing fields with proper types
4. Update CartItem to include `priceAtAdd` and `addedAt`
5. Run build_runner after model changes

### Priority 2: Architecture Compliance
1. Create domain/use_cases layer for catalog
2. Create domain/use_cases layer for cart
3. Extract business logic from providers to use cases
4. Follow file naming conventions (pages instead of screens)

### Priority 3: UI/UX Refactoring (Design Guide)
1. Apply design system colors (AppColors)
2. Apply design system spacing (AppSpacing)
3. Apply design system border radius (AppBorderRadius)
4. Apply design system text styles (AppTextStyles)
5. Add const constructors
6. Replace Container with SizedBox for spacing
7. Fix deprecated Flutter APIs

### Priority 4: Feature Implementation
1. Replace dummy data with Firestore integration
2. Implement search functionality
3. Make categories dynamic
4. Add product image caching
5. Implement proper error handling and loading states

## Migration Strategy

### Data Migration
Since this is a fresh deployment assumption, no migration needed for existing data. However, if there are existing products:
1. Migrate single `imageUrl` to `images` array
2. Add default values for new fields
3. Add `shopId` references

### Breaking Changes
- Product model changes will require updating all references
- CartItem changes may affect cart persistence
- UI color changes are non-breaking

## Success Criteria
- Product model matches TRD schema exactly
- CartItem includes priceAtAdd and addedAt
- Domain/use_cases layer implemented
- All UI uses design system constants
- No deprecated Flutter APIs
- Dart analyzer passes with no errors

# ShopMate Technical Requirements Document (TRD)

## System Architecture Overview

ShopMate follows a client-server architecture with Firebase as the backend-as-a-service provider. The Flutter mobile/web application serves as the client, while Firebase provides authentication, database (Firestore), cloud functions, and storage services.

### Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                         Client Layer                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │   Flutter    │  │   Flutter    │  │   Flutter    │      │
│  │   Android    │  │     iOS      │  │     Web      │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
└─────────────────────────────────────────────────────────────┘
                              │
                              │ HTTPS/Firebase SDK
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                      Firebase Services                       │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │  Firestore   │  │   Firebase   │  │   Cloud      │      │
│  │   Database   │  │   Auth       │  │  Functions   │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
│  ┌──────────────┐  ┌──────────────┐                         │
│  │   Firebase   │  │   Firebase   │                         │
│  │   Storage    │  │  Messaging   │                         │
│  └──────────────┘  └──────────────┘                         │
└─────────────────────────────────────────────────────────────┘
```

### Data Flow

1. **User Authentication**: Client → Firebase Auth → Firestore (user profile)
2. **Product Browsing**: Client → Firestore (products collection) → Client
3. **Order Placement**: Client → Firestore (orders collection) → Cloud Functions (price verification) → Client
4. **Real-time Updates**: Firestore → Client (stream listeners)
5. **Image Upload**: Client → Firebase Storage → Client (URL)

## Technology Stack Details

### Frontend
- **Framework**: Flutter 3.11+
- **Language**: Dart 3.11+
- **State Management**: Riverpod 3.0+ with code generation
- **UI Library**: Material 3
- **Build Tools**: build_runner, json_serializable

### Backend
- **Database**: Cloud Firestore (NoSQL)
- **Authentication**: Firebase Auth (Phone OTP, Email/Password)
- **Server Logic**: Firebase Cloud Functions (Node.js)
- **Storage**: Firebase Storage
- **Messaging**: Firebase Cloud Messaging (FCM)

### Development Tools
- **IDE**: VS Code / Android Studio
- **Version Control**: Git
- **CI/CD**: Firebase CLI for deployment
- **Testing**: Flutter Test, Firebase Emulator Suite

## Database Schema (Firestore Collections)

### Collection: users
Stores user profiles and authentication data.

**Document Structure**:
```javascript
{
  userId: string,           // Firebase Auth UID
  phoneNumber: string,      // User's phone number
  email: string?,           // Optional email
  displayName: string,      // User's display name
  photoURL: string?,        // Profile photo URL
  role: enum,               // 'customer' | 'shop_owner' | 'driver' | 'admin'
  address: {
    street: string,
    area: string,           // Kaduna area (e.g., 'Barnawa')
    city: string,
    state: string,
    coordinates: {
      latitude: number,
      longitude: number
    }
  },
  isVerified: boolean,      // Account verification status
  createdAt: timestamp,
  updatedAt: timestamp,
  fcmToken: string?         // Push notification token
}
```

**Indexes**:
- Compound index on `role` + `createdAt`
- Single index on `phoneNumber`

### Collection: shops
Stores shop/store information.

**Document Structure**:
```javascript
{
  shopId: string,           // Auto-generated or custom
  ownerId: string,          // Reference to users collection
  name: string,             // Shop name
  description: string,      // Shop description
  logoURL: string,          // Shop logo
  coverImageURL: string,    // Cover image
  address: {
    street: string,
    area: string,
    city: string,
    coordinates: {
      latitude: number,
      longitude: number
    }
  },
  categories: array<string>, // Product categories offered
  rating: number,           // Average rating (0-5)
  reviewCount: number,      // Total number of reviews
  businessHours: {
    [day: string]: {        // 'monday', 'tuesday', etc.
      open: string,         // '09:00'
      close: string,        // '18:00'
      isOpen: boolean
    }
  },
  isActive: boolean,        // Shop active status
  isVerified: boolean,      // Shop verification status
  commissionRate: number,   // Commission percentage (5-10%)
  createdAt: timestamp,
  updatedAt: timestamp
}
```

**Indexes**:
- Compound index on `ownerId` + `isActive`
- Compound index on `area` + `isActive`
- Single index on `rating`

### Collection: products
Stores product information.

**Document Structure**:
```javascript
{
  productId: string,        // Auto-generated
  shopId: string,           // Reference to shops collection
  name: string,             // Product name
  description: string,      // Product description
  category: string,         // Product category
  images: array<string>,    // Image URLs from Firebase Storage
  marketPrice: number,      // Base price from market
  retailPrice: number,      // Market price + 10% (default)
  wholesalePrice: number,    // Market price + 5% (default)
  wholesaleThreshold: number, // Quantity threshold for wholesale (default: 5)
  unit: string,             // 'kg', 'piece', 'liter', etc.
  stock: number,            // Available stock
  isAvailable: boolean,     // Product availability
  isFeatured: boolean,       // Featured product flag
  tags: array<string>,      // Search tags
  rating: number,           // Average rating (0-5)
  reviewCount: number,      // Total reviews
  createdAt: timestamp,
  updatedAt: timestamp
}
```

**Indexes**:
- Compound index on `shopId` + `isAvailable`
- Compound index on `category` + `isAvailable`
- Compound index on `shopId` + `category`
- Single index on `name` (for text search)

### Collection: orders
Stores order information.

**Document Structure**:
```javascript
{
  orderId: string,          // Auto-generated
  customerId: string,       // Reference to users collection
  shopId: string,           // Reference to shops collection
  driverId: string?,        // Reference to users collection (assigned later)
  items: array<{
    productId: string,
    productName: string,
    quantity: number,
    pricePerItem: number,   // Price at time of order
    subtotal: number
  }>,
  calculatedSubtotal: number,       // Server-calculated subtotal
  deliveryFee: number,              // Server-calculated delivery fee
  itemCollectionFee: number,        // Server-calculated collection fee
  totalPrice: number,              // Final total
  isPriceVerified: boolean,         // Price verification status
  priceVerificationError: string?,  // Error message if verification failed
  
  deliveryAddress: {
    street: string,
    area: string,
    city: string,
    coordinates: {
      latitude: number,
      longitude: number
    }
  },
  deliveryDistance: number,         // Distance in km
  deliveryInstructions: string?,
  
  status: enum,                     // 'pending' | 'confirmed' | 'picking' | 'delivering' | 'delivered' | 'cancelled'
  paymentMethod: enum,              // 'cash' | 'mobile_money' | 'card'
  paymentStatus: enum,              // 'pending' | 'paid' | 'failed' | 'refunded'
  
  scheduledTime: timestamp?,        // Scheduled delivery time
  confirmedAt: timestamp?,
  pickedAt: timestamp?,
  deliveredAt: timestamp?,
  cancelledAt: timestamp?,
  
  customerRating: number?,          // Customer rating (0-5)
  driverRating: number?,            // Driver rating (0-5)
  deliveryPhotoURL: string?,       // Proof of delivery photo
  
  createdAt: timestamp,
  updatedAt: timestamp,
  verifiedAt: timestamp?           // Price verification timestamp
}
```

**Indexes**:
- Compound index on `customerId` + `createdAt` (descending)
- Compound index on `shopId` + `status`
- Compound index on `driverId` + `status`
- Compound index on `status` + `createdAt`
- Single index on `createdAt` (descending)

### Collection: carts
Stores shopping cart data (temporary).

**Document Structure**:
```javascript
{
  cartId: string,           // Auto-generated
  customerId: string,      // Reference to users collection
  items: array<{
    productId: string,
    shopId: string,
    quantity: number,
    addedAt: timestamp
  }>,
  createdAt: timestamp,
  updatedAt: timestamp
}
```

**Indexes**:
- Single index on `customerId`

### Collection: services
Stores service bookings (e.g., laundry).

**Document Structure**:
```javascript
{
  serviceId: string,        // Auto-generated
  customerId: string,       // Reference to users collection
  serviceType: enum,       // 'laundry' | 'dry_clean' | 'ironing'
  items: array<{
    itemType: string,       // 'shirt', 'trousers', 'bedsheet', etc.
    quantity: number,
    unitPrice: number,
    subtotal: number
  }>,
  pickupAddress: {
    street: string,
    area: string,
    city: string,
    coordinates: {
      latitude: number,
      longitude: number
    }
  },
  deliveryAddress: {
    street: string,
    area: string,
    city: string,
    coordinates: {
      latitude: number,
      longitude: number
    }
  },
  scheduledPickupTime: timestamp,
  scheduledDeliveryTime: timestamp,
  specialInstructions: string?,
  
  status: enum,            // 'pending' | 'confirmed' | 'picked_up' | 'processing' | 'ready' | 'delivered' | 'cancelled'
  totalPrice: number,
  paymentMethod: enum,
  paymentStatus: enum,
  
  pickupPhotoURL: string?,     // Photo of items at pickup
  deliveryPhotoURL: string?,  // Photo after delivery
  
  createdAt: timestamp,
  updatedAt: timestamp
}
```

**Indexes**:
- Compound index on `customerId` + `createdAt` (descending)
- Compound index on `status` + `scheduledPickupTime`

### Collection: reviews
Stores product and shop reviews.

**Document Structure**:
```javascript
{
  reviewId: string,        // Auto-generated
  customerId: string,      // Reference to users collection
  targetId: string,        // Product ID or Shop ID
  targetType: enum,        // 'product' | 'shop'
  rating: number,          // 1-5 stars
  comment: string,
  images: array<string>,   // Optional review images
  isVerified: boolean,     // Verified purchase
  helpfulCount: number,    // Number of helpful votes
  createdAt: timestamp,
  updatedAt: timestamp
}
```

**Indexes**:
- Compound index on `targetId` + `targetType`
- Compound index on `customerId` + `createdAt`

### Collection: notifications
Stores push notification logs.

**Document Structure**:
```javascript
{
  notificationId: string,  // Auto-generated
  userId: string,          // Reference to users collection
  type: enum,              // 'order_update' | 'promotion' | 'system'
  title: string,
  body: string,
  data: map<string, any>,  // Additional data
  isRead: boolean,
  createdAt: timestamp
}
```

**Indexes**:
- Compound index on `userId` + `isRead` + `createdAt` (descending)

## API Design (Firebase Cloud Functions)

### 1. Order Price Verification
**Trigger**: `onDocumentCreated` for `orders/{orderId}`

**Purpose**: Server-side price verification and fee calculation

**Implementation**: See `functions/index.js`

**Logic**:
1. Re-calculate subtotal using server-side product prices
2. Apply wholesale pricing if quantity >= threshold
3. Calculate delivery fee based on distance
4. Add item collection fee
5. Update order with verified prices

### 2. Send Push Notification
**Trigger**: HTTP callable function

**Purpose**: Send push notifications to users

**Parameters**:
```javascript
{
  userId: string,
  title: string,
  body: string,
  data: object
}
```

### 3. Calculate Delivery Fee
**Trigger**: HTTP callable function

**Purpose**: Calculate delivery fee based on distance

**Parameters**:
```javascript
{
  pickupCoordinates: { latitude, longitude },
  deliveryCoordinates: { latitude, longitude }
}
```

**Returns**:
```javascript
{
  distanceKm: number,
  deliveryFee: number
}
```

### 4. Update Product Prices (Batch)
**Trigger**: HTTP callable function (Admin only)

**Purpose**: Batch update product prices for a shop

**Parameters**:
```javascript
{
  shopId: string,
  priceUpdates: array<{
    productId: string,
    marketPrice: number,
    retailPrice: number,
    wholesalePrice: number
  }>
}
```

## Authentication Flow

### Phone OTP Authentication
1. User enters phone number
2. Firebase Auth sends OTP via SMS
3. User enters OTP
4. Firebase Auth verifies OTP
5. User profile created/updated in Firestore
6. User logged in

### Email/Password Authentication
1. User enters email and password
2. Firebase Auth authenticates
3. User profile created/updated in Firestore
4. User logged in

### Role-Based Access Control
- Custom claims set via Cloud Functions
- Firestore security rules enforce role-based access
- Client-side UI adapts based on user role

## Real-time Data Synchronization

### Firestore Streams
- Use `onSnapshot` for real-time updates
- Implement optimistic UI updates
- Handle connection states
- Cache data locally for offline support

### Synchronization Strategy
- Critical data: Real-time streams (orders, cart)
- Reference data: Cache with periodic refresh (products, shops)
- User data: Real-time streams (profile, notifications)

### Offline Support
- Enable Firestore offline persistence
- Cache images locally
- Queue operations for sync when online
- Display offline status to users

## Payment Integration Requirements

### Mobile Money Integration
- Integrate with Flutterwave or Paystack
- Support USSD and mobile money transfers
- Handle payment callbacks
- Implement payment verification

### Cash on Delivery
- Collect cash amount on delivery
- Record payment in order
- Driver confirms cash receipt

### Payment Flow
1. User selects payment method
2. If digital: Initiate payment, redirect to payment gateway
3. Payment gateway processes payment
4. Webhook callback confirms payment
5. Order status updated to 'paid'
6. If cash: Payment collected on delivery

## Push Notification System

### Notification Types
- Order updates (status changes)
- Delivery alerts (driver nearby)
- Promotional messages
- System notifications

### Implementation
- Firebase Cloud Messaging (FCM)
- Store FCM tokens in user documents
- Cloud Functions trigger notifications
- Handle notification permissions
- Rich notifications with images

### Notification Triggers
- Order created
- Order status change
- Driver assigned
- Delivery completed
- Promotional campaigns

## Geolocation and Delivery Tracking

### Location Services
- Get user location for delivery address
- Track driver location in real-time
- Calculate delivery distance
- Provide ETA estimates

### Implementation
- Use geolocator Flutter package
- Store coordinates in Firestore
- Update driver location periodically
- Display location on map (Google Maps)

### Privacy Considerations
- Request location permissions
- Allow manual address entry
- Don't track when not on delivery
- Provide location sharing controls

## Security Requirements

### Authentication Security
- Strong password requirements
- Session timeout
- Secure token storage
- Multi-factor authentication (future)

### Data Security
- Firestore security rules
- Data encryption at rest (Firebase default)
- SSL/TLS for data in transit
- Sensitive data protection

### API Security
- Validate all inputs
- Rate limiting on Cloud Functions
- CORS configuration
- Admin-only endpoints

### Privacy
- GDPR compliance considerations
- Data retention policies
- User data deletion requests
- Privacy policy implementation

## Performance Requirements

### Response Time Targets
- API calls: <500ms
- Page loads: <2s
- Image loads: <3s
- Real-time updates: <1s latency

### Scalability Targets
- Support 10,000 concurrent users
- Handle 1,000 orders per hour
- Store 100,000 products
- Support 1,000 shops

### Optimization Strategies
- Image compression and lazy loading
- Firestore query optimization
- Efficient state management
- Code splitting for web
- Caching strategies

## Deployment Strategy

### Firebase Deployment
- Use Firebase CLI for deployment
- Deploy to Firebase project: `matjar-e1f2d`
- Separate environments: Development, Staging, Production
- Use Firebase Hosting for web app

### Flutter Deployment
- Android: Google Play Store
- iOS: Apple App Store
- Web: Firebase Hosting
- Windows: Microsoft Store (future)

### CI/CD Pipeline
- Automated testing on push
- Build and deploy on merge to main
- Rollback capability
- Feature flags

## Monitoring and Logging

### Firebase Console
- Real-time database monitoring
- Authentication analytics
- Crash reporting (Crashlytics)
- Performance monitoring

### Cloud Functions Logging
- Structured logging with context
- Error tracking and alerting
- Performance metrics
- Execution time monitoring

### Client-Side Logging
- Error reporting to Firebase
- Analytics events
- Performance monitoring
- User behavior tracking

### Monitoring Dashboards
- Order volume and trends
- User activity metrics
- Error rates and types
- Performance metrics
- System health

## Backup and Recovery

### Firestore Backup
- Scheduled exports to Cloud Storage
- Point-in-time recovery
- Cross-region replication (future)

### Disaster Recovery
- RTO (Recovery Time Objective): 4 hours
- RPO (Recovery Point Objective): 1 hour
- Backup verification
- Recovery testing

## Compliance and Legal

### Data Protection
- Nigerian Data Protection Regulation (NDPR) compliance
- User consent management
- Data processing agreements
- Privacy policy implementation

### Payment Compliance
- CBN regulations for digital payments
- PCI DSS compliance (for card payments)
- Transaction monitoring
- Anti-money laundering (AML)

---

**Last Updated**: 2026-05-23
**Maintained By**: ShopMate Technical Team
**Version**: 1.0

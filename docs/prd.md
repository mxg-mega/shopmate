# ShopMate Product Requirements Document (PRD)

## Executive Summary

ShopMate is a hyperlocal grocery delivery and service booking platform designed for Kaduna, Nigeria. The app connects customers with local markets and shops, enabling convenient product ordering, laundry service booking, and on-demand delivery through a Bolt-like shopper system. ShopMate aims to simplify daily life for Kaduna residents by providing a one-stop solution for groceries and services.

## Product Vision and Goals

### Vision
To become the leading hyperlocal delivery platform in Kaduna, Nigeria, providing seamless access to groceries and services with a focus on affordability, reliability, and community connection.

### Primary Goals
1. **Accessibility**: Make quality groceries and services accessible to all Kaduna residents
2. **Affordability**: Offer competitive pricing with transparent fee structures
3. **Convenience**: Provide easy-to-use app with quick delivery times
4. **Reliability**: Ensure consistent service quality and on-time deliveries
5. **Community**: Support local businesses and create economic opportunities

### Success Metrics
- **Order Volume**: 100+ orders per day by month 6
- **Delivery Time**: Average delivery time under 45 minutes
- **Market Coverage**: Cover 80% of Kaduna's key residential areas
- **User Retention**: 40% monthly active user retention
- **Partner Growth**: Onboard 50+ local shops and businesses

## Target Market

### Geographic Focus
**Primary**: Kaduna, Nigeria
**Key Areas**:
- Central Market
- Barnawa
- Malali
- Kawo
- Unguwan Rimi
- Tudun Wada
- Sabon Tasha

### Demographics
- **Age**: 18-55 years old
- **Income**: Middle to upper-middle class
- **Tech Literacy**: Smartphone users with internet access
- **Occupation**: Working professionals, families, students

### Market Characteristics
- Growing smartphone adoption
- Increasing demand for convenience services
- Limited existing delivery options
- Strong community-based shopping culture
- Cash-based economy transitioning to digital payments

## User Personas

### 1. Customer - Aisha (Working Professional)
**Profile**: 32-year-old marketing manager, busy schedule, values convenience

**Needs**:
- Quick grocery ordering after work
- Reliable delivery timing
- Easy payment options
- Quality product selection

**Pain Points**:
- Limited time for market visits
- Traffic congestion in Kaduna
- Inconsistent market prices
- Difficulty carrying heavy items

### 2. Shop Owner - Mallam Ibrahim (Local Merchant)
**Profile**: 45-year-old shop owner at Central Market, traditional business

**Needs**:
- Expanded customer reach
- Easy inventory management
- Fair commission structure
- Reliable payment system

**Pain Points**:
- Limited local customer base
- Manual inventory tracking
- Price competition challenges
- Payment collection issues

### 3. Delivery Driver - Yusuf (Gig Worker)
**Profile**: 24-year-old motorcycle rider, flexible work schedule

**Needs**:
- Flexible earning opportunities
- Clear delivery instructions
- Fair compensation
- Efficient route planning

**Pain Points**:
- Inconsistent income
- Navigation challenges
- Unclear delivery expectations
- Payment delays

### 4. Super Admin - Fatima (Operations Manager)
**Profile**: 28-year-old operations manager, oversees platform operations

**Needs**:
- Real-time order monitoring
- User management capabilities
- Analytics and reporting
- Quick issue resolution

**Pain Points**:
- Manual order tracking
- Limited visibility into operations
- Difficult user management
- Time-consuming reporting

## Core Features

### MVP Features (Phase 1-4)

#### 1. User Authentication
- Phone-based OTP registration
- Email/password authentication
- Profile creation and management
- Role-based access (Customer, Shop Owner, Driver, Admin)
- Social login (Google, Facebook) - Future

#### 2. Product Cataloging
- Browse products by category
- Search functionality
- Product details with images
- Price display (Market, Retail, Wholesale)
- Stock availability indicators
- Shop/Store information
- Favorites/Wishlist

#### 3. Shopping Cart
- Add/remove products
- Quantity adjustment
- Real-time price calculation
- Wholesale threshold detection
- Cart persistence
- Multiple shop support

#### 4. Order System
- Place orders with delivery address
- Order confirmation
- Real-time order tracking
- Order history
- Order cancellation (before pickup)
- Order modification (before confirmation)

#### 5. Service Booking (Laundry)
- Laundry service selection
- Pickup and delivery scheduling
- Service type selection (wash, iron, dry clean)
- Pricing estimation
- Special instructions

#### 6. Bolt-like Shopper System
- On-demand shopper assignment
- Real-time shopper tracking
- Shopper ratings and reviews
- Communication with shopper
- Delivery confirmation with photo proof

#### 7. Admin Panel
- User management
- Shop/Store management
- Product management
- Order monitoring
- Price updates (Quick Price Updates)
- Analytics dashboard
- Driver management

#### 8. Payment Integration
- Mobile money support
- Card payment (Future)
- Cash on delivery
- Payment history
- Refund processing

### Future Features (Post-MVP)

#### 1. Advanced Features
- Subscription-based ordering
- Scheduled recurring orders
- Group buying for wholesale
- Price comparison across shops
- Product recommendations
- Loyalty program

#### 2. Enhanced Services
- Food delivery from restaurants
- Pharmacy delivery
- Package pickup and delivery
- Errand services
- Grocery list sharing

#### 3. Social Features
- Reviews and ratings
- User profiles with avatars
- Social sharing
- Community forums
- Recipe suggestions

#### 4. Business Features
- Shop analytics for merchants
- Inventory management tools
- Promotional campaigns
- Bulk ordering for businesses
- B2B marketplace

## User Flows and Journeys

### Customer Journey: Grocery Ordering

1. **Discovery**
   - Download app
   - Register with phone number
   - Complete profile setup
   - Browse products or search

2. **Selection**
   - Add products to cart
   - Adjust quantities
   - View cart summary
   - Apply wholesale pricing (if applicable)

3. **Checkout**
   - Enter delivery address
   - Select delivery time
   - Choose payment method
   - Confirm order

4. **Fulfillment**
   - Order assigned to shopper
   - Shopper picks up items
   - Real-time tracking
   - Delivery confirmation

5. **Post-Delivery**
   - Rate shopper
   - Rate products
   - Reorder favorites
   - Leave feedback

### Shop Owner Journey: Product Management

1. **Onboarding**
   - Register as shop owner
   - Verify business details
   - Complete shop profile
   - Upload shop documents

2. **Setup**
   - Add product categories
   - List products with prices
   - Set inventory levels
   - Configure business hours

3. **Operations**
   - Update prices (Quick Price Updates)
   - Manage inventory
   - View orders
   - Accept/reject orders

4. **Analytics**
   - View sales reports
   - Track popular products
   - Monitor performance
   - Optimize offerings

### Driver Journey: Delivery Operations

1. **Registration**
   - Register as driver
   - Verify identity
   - Upload vehicle documents
   - Complete profile

2. **Availability**
   - Go online/offline
   - Set availability zones
   - View available orders
   - Accept/reject orders

3. **Delivery**
   - Navigate to pickup location
   - Confirm pickup
   - Navigate to delivery location
   - Confirm delivery with photo

4. **Earnings**
   - View earnings
   - Track payment history
   - View ratings
   - Access support

## Monetization Strategy

### Revenue Streams

#### 1. Delivery Fees
- **Base fee**: ₦500 per order
- **Distance fee**: ₦200 per kilometer
- **Peak hour surcharge**: 20% during peak times (Future)

#### 2. Item Collection Fee
- **Standard**: ₦250 per order
- **Heavy items**: Additional ₦100 per heavy item (>5kg)
- **Bulk orders**: Reduced fee for large orders (Future)

#### 3. Commission
- **Shop commission**: 5-10% on product value
- **Service commission**: 15% on laundry services
- **Premium placement**: Featured shop listings (Future)

#### 4. Subscription (Future)
- **Monthly subscription**: ₦1,000/month for free delivery
- **Annual subscription**: ₦10,000/year for premium features

### Cost Structure

#### Operating Costs
- Driver payments (70-80% of delivery fee)
- Payment gateway fees (1.5-3%)
- Marketing and user acquisition
- Platform maintenance
- Customer support

#### Break-even Analysis
- **Break-even point**: 200 orders per day
- **Target margin**: 15-20% per order
- **Unit economics**: Positive after 6 months

## Competitive Landscape

### Direct Competitors

#### 1. Jumia Food
- **Strengths**: Established brand, wide network
- **Weaknesses**: Limited to food, higher fees
- **Opportunity**: Focus on groceries and services

#### 2. Glovo
- **Strengths**: Multi-category, good UX
- **Weaknesses**: Limited presence in Kaduna
- **Opportunity**: Local focus and community connection

### Indirect Competitors

#### 1. Traditional Markets
- **Strengths**: Established, trusted, cash-based
- **Weaknesses**: Inconvenient, limited hours
- **Opportunity**: Convenience and time savings

#### 2. Local Delivery Services
- **Strengths**: Personal relationships
- **Weaknesses**: Limited technology, inconsistent
- **Opportunity**: Technology and reliability

### Competitive Advantages

1. **Local Focus**: Deep understanding of Kaduna market
2. **Hybrid Model**: Groceries + Services (laundry)
3. **Transparent Pricing**: Clear fee structure
4. **Wholesale Options**: Bulk purchasing support
5. **Community Connection**: Support local businesses
6. **Technology**: Modern, user-friendly app

## Success Metrics and KPIs

### User Metrics
- **Daily Active Users (DAU)**: Target 500 by month 6
- **Monthly Active Users (MAU)**: Target 2,000 by month 6
- **User Acquisition Cost (CAC)**: Target ₦500 per user
- **Customer Lifetime Value (CLV)**: Target ₦15,000 per user
- **Retention Rate**: Target 40% monthly retention

### Order Metrics
- **Orders per Day**: Target 100 by month 6
- **Average Order Value**: Target ₦3,500
- **Delivery Time**: Target <45 minutes average
- **Order Completion Rate**: Target 95%
- **Cancellation Rate**: Target <5%

### Business Metrics
- **Gross Merchandise Value (GMV)**: Target ₦10M monthly by month 6
- **Revenue**: Target ₦1.5M monthly by month 6
- **Profit Margin**: Target 15-20%
- **Partner Growth**: Target 50 shops by month 6
- **Driver Growth**: Target 30 drivers by month 6

### Quality Metrics
- **Customer Satisfaction (CSAT)**: Target 4.5/5
- **Shopper Rating**: Target 4.5/5
- **On-time Delivery Rate**: Target 90%
- **Error Rate**: Target <2%

## Future Roadmap

### Phase 1-4: MVP (Months 1-2)
- Core authentication
- Product catalog
- Shopping cart
- Order system
- Laundry booking
- Shopper system
- Admin panel
- Basic payment

### Phase 5: Expansion (Months 3-4)
- Enhanced analytics
- Loyalty program
- Subscription model
- Advanced search
- Recommendations
- Social features

### Phase 6: Scale (Months 5-6)
- Multi-city expansion
- B2B marketplace
- API for third-party integration
- White-label solution
- International expansion planning

### Phase 7+: Innovation
- AI-powered recommendations
- Autonomous delivery partnerships
- Voice ordering
- AR shopping experience
- Blockchain for supply chain

## Risks and Mitigation

### Market Risks
- **Risk**: Low adoption in traditional market
- **Mitigation**: Education campaigns, free trials, incentives
- **Risk**: Competition from established players
- **Mitigation**: Local focus, unique features, community engagement

### Operational Risks
- **Risk**: Delivery delays due to traffic
- **Mitigation**: Route optimization, buffer time, real-time updates
- **Risk**: Inventory discrepancies
- **Mitigation**: Real-time stock updates, shop verification

### Financial Risks
- **Risk**: Cash flow issues
- **Mitigation**: Secure funding, monitor burn rate, optimize costs
- **Risk**: Payment fraud
- **Mitigation**: Secure payment systems, verification, fraud detection

### Technical Risks
- **Risk**: App downtime
- **Mitigation**: Redundant systems, monitoring, quick response
- **Risk**: Data security breaches
- **Mitigation**: Encryption, security audits, compliance

## Assumptions and Dependencies

### Key Assumptions
- Smartphone penetration in Kaduna will continue growing
- Users will adopt digital payment methods
- Local businesses will embrace technology
- Delivery infrastructure can support operations
- Regulatory environment will remain favorable

### Dependencies
- Reliable internet connectivity
- Payment gateway integration
- Firebase service availability
- Driver availability
- Shop partner participation

---

**Last Updated**: 2026-05-23
**Maintained By**: ShopMate Product Team
**Version**: 1.0

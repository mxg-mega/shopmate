# ShopMate Design Guide

This document establishes the visual design language and UI/UX guidelines for ShopMate, ensuring a consistent, welcoming, and market-fresh experience across all platforms.

## Design Philosophy

### Core Principles
- **Minimal**: Clean, uncluttered interfaces that focus on content
- **Fun**: Playful elements that make shopping enjoyable
- **Relaxing**: Calm color palette and smooth interactions
- **Welcoming**: Friendly typography and approachable design
- **Market Personality**: Authentic, community-focused aesthetic

### Design Goals
- Create a sense of trust and reliability
- Make complex tasks feel simple
- Celebrate local culture and community
- Provide clear visual hierarchy
- Ensure accessibility for all users

## Color Palette: Market-Fresh

### Primary Colors
Deep greens and earthy tones that evoke freshness, nature, and market authenticity.

#### Primary Green
- **Light**: `#4CAF50` - Success states, positive actions
- **Main**: `#2E7D32` - Primary buttons, brand elements
- **Dark**: `#1B5E20` - Hover states, emphasis

#### Secondary Earth Tones
- **Brown**: `#795548` - Secondary actions, accents
- **Beige**: `#D7CCC8` - Backgrounds, cards
- **Cream**: `#F5F5DC` - Light backgrounds

### Neutral Colors
- **White**: `#FFFFFF` - Primary backgrounds
- **Light Gray**: `#F5F5F5` - Secondary backgrounds
- **Medium Gray**: `#9E9E9E` - Borders, dividers
- **Dark Gray**: `#424242` - Text, icons
- **Black**: `#000000` - High contrast text

### Semantic Colors
- **Success**: `#4CAF50` - Order confirmed, success messages
- **Warning**: `#FF9800` - Alerts, pending states
- **Error**: `#F44336` - Errors, cancellations
- **Info**: `#2196F3` - Information, help

### Color Usage Guidelines
- Use primary green for CTAs and brand elements
- Reserve semantic colors for their intended purposes
- Maintain sufficient contrast for accessibility (WCAG AA)
- Use neutrals for content areas to reduce visual fatigue
- Limit palette to 3-4 colors per screen

## Typography

### Font Families
- **Primary**: Roboto (Material 3 default)
- **Secondary**: Open Sans (for headings, if needed)
- **Monospace**: Roboto Mono (for codes, prices)

### Type Scale

#### Headings
- **H1**: 32px, Bold (600) - Page titles
- **H2**: 28px, SemiBold (500) - Section headers
- **H3**: 24px, Medium (500) - Subsection headers
- **H4**: 20px, Medium (500) - Card titles
- **H5**: 18px, Regular (400) - List headers

#### Body
- **Body Large**: 16px, Regular (400) - Primary content
- **Body Medium**: 14px, Regular (400) - Secondary content
- **Body Small**: 12px, Regular (400) - Captions, labels

#### Special
- **Button**: 14px, Medium (500) - Button text
- **Caption**: 12px, Regular (400) - Helper text
- **Overline**: 10px, Medium (500) - Tags, badges

### Typography Guidelines
- Use sentence case for headings (except proper nouns)
- Maintain line height of 1.5 for body text
- Use bold sparingly for emphasis
- Ensure minimum font size of 12px for readability
- Use appropriate font weights for hierarchy

## Component Library

### Buttons

#### Primary Button
- **Background**: Primary Green (#2E7D32)
- **Text**: White
- **Height**: 48px
- **Border Radius**: 8px
- **Padding**: 16px horizontal
- **Usage**: Main CTAs, confirmations

#### Secondary Button
- **Background**: Transparent
- **Border**: 2px solid Primary Green
- **Text**: Primary Green
- **Height**: 48px
- **Border Radius**: 8px
- **Padding**: 16px horizontal
- **Usage**: Secondary actions, alternatives

#### Text Button
- **Background**: Transparent
- **Text**: Primary Green
- **Height**: 40px
- **Padding**: 8px horizontal
- **Usage**: Links, tertiary actions

#### Icon Button
- **Size**: 48px
- **Icon**: Primary Green
- **Background**: Transparent
- **Usage**: Navigation, actions

### Cards

#### Product Card
- **Background**: White
- **Border Radius**: 12px
- **Elevation**: 2dp
- **Padding**: 12px
- **Image Aspect Ratio**: 1:1
- **Usage**: Product listings

#### Order Card
- **Background**: White
- **Border Radius**: 12px
- **Elevation**: 2dp
- **Padding**: 16px
- **Left Border**: 4px colored strip (status indicator)
- **Usage**: Order history, active orders

#### Info Card
- **Background**: Beige (#D7CCC8)
- **Border Radius**: 8px
- **Padding**: 16px
- **Usage**: Information, tips

### Inputs

#### Text Field
- **Height**: 56px
- **Border Radius**: 8px
- **Border**: 1px solid Medium Gray
- **Focus Border**: 2px solid Primary Green
- **Padding**: 16px horizontal
- **Label**: 12px, Medium Gray, above input
- **Usage**: Text input, search

#### Dropdown
- **Height**: 56px
- **Border Radius**: 8px
- **Border**: 1px solid Medium Gray
- **Padding**: 16px horizontal
- **Usage**: Selection inputs

#### Checkbox
- **Size**: 24px
- **Unchecked**: Border, Medium Gray
- **Checked**: Primary Green background, white checkmark
- **Usage**: Multi-select options

#### Radio Button
- **Size**: 24px
- **Unchecked**: Circle border, Medium Gray
- **Checked**: Primary Green circle with white dot
- **Usage**: Single-select options

### Navigation

#### Bottom Navigation Bar
- **Height**: 64px
- **Background**: White
- **Elevation**: 8dp
- **Icon Size**: 24px
- **Label**: 12px, below icon
- **Active Color**: Primary Green
- **Inactive Color**: Medium Gray
- **Items**: Home, Orders, Services, Profile

#### App Bar
- **Height**: 56px
- **Background**: White
- **Elevation**: 4dp
- **Title**: 20px, SemiBold
- **Actions**: Icon buttons
- **Usage**: Screen headers

#### Back Button
- **Icon**: Arrow back
- **Size**: 24px
- **Color**: Dark Gray
- **Usage**: Navigation back

### Badges and Tags

#### Status Badge
- **Height**: 24px
- **Padding**: 4px 12px
- **Border Radius**: 12px
- **Font**: 12px, Medium
- **Colors**:
  - Pending: Warning (#FF9800)
  - Confirmed: Info (#2196F3)
  - Delivered: Success (#4CAF50)
  - Cancelled: Error (#F44336)

#### Price Tag
- **Background**: Primary Green
- **Text**: White
- **Padding**: 4px 8px
- **Border Radius**: 4px
- **Font**: 14px, Medium
- **Usage**: Product prices

### Lists

#### Product List Item
- **Height**: 80px
- **Padding**: 12px
- **Divider**: 1px, Light Gray
- **Image**: 56x56px, left
- **Content**: Right of image
- **Usage**: Product search results

#### Order List Item
- **Height**: Auto
- **Padding**: 16px
- **Divider**: 1px, Light Gray
- **Usage**: Order history

### Modals and Dialogs

#### Alert Dialog
- **Border Radius**: 16px
- **Padding**: 24px
- **Title**: 20px, SemiBold
- **Content**: 14px, Regular
- **Actions**: Full-width buttons
- **Usage**: Confirmations, alerts

#### Bottom Sheet
- **Border Radius**: 16px (top corners)
- **Padding**: 24px
- **Handle**: 4px height, centered, Medium Gray
- **Usage**: Options, filters

## Spacing and Layout Rules

### Spacing Scale
- **XS**: 4px - Tight spacing
- **S**: 8px - Small spacing
- **M**: 16px - Medium spacing (default)
- **L**: 24px - Large spacing
- **XL**: 32px - Extra large spacing
- **XXL**: 48px - Section spacing

### Layout Guidelines
- Use 8px grid for alignment
- Maintain 16px minimum touch targets
- Use consistent padding within containers
- Ensure 24px margins between sections
- Keep 16px padding from screen edges

### Responsive Breakpoints
- **Mobile**: < 600px
- **Tablet**: 600px - 1024px
- **Desktop**: > 1024px

### Mobile-First Approach
- Design for mobile first
- Scale up for larger screens
- Use flexible layouts
- Test on smallest target device

## Iconography

### Icon Style
- **Style**: Material Icons (filled)
- **Size**: 24px (default)
- **Color**: Dark Gray (default)
- **Usage**: Navigation, actions, indicators

### Common Icons
- **Home**: home
- **Orders**: shopping_cart
- **Services**: local_laundry_service
- **Profile**: person
- **Search**: search
- **Filter**: filter_list
- **Cart**: shopping_bag
- **Location**: location_on
- **Phone**: phone
- **Email**: email
- **Settings**: settings
- **Notifications**: notifications
- **Close**: close
- **Check**: check
- **Warning**: warning
- **Error**: error
- **Info**: info

### Icon Guidelines
- Use Material Icons for consistency
- Maintain 24px size for standard icons
- Use appropriate colors for semantic meaning
- Ensure sufficient touch targets (48px minimum)
- Don't mix icon styles

## Animation Guidelines

### Animation Principles
- **Purposeful**: Animations should have a clear purpose
- **Smooth**: Use easing functions for natural motion
- **Fast**: Keep animations under 300ms
- **Subtle**: Don't distract from content

### Standard Animations

#### Page Transitions
- **Duration**: 300ms
- **Curve**: Ease-in-out
- **Type**: Slide or fade

#### Button Press
- **Duration**: 100ms
- **Curve**: Ease-out
- **Effect**: Scale down to 95%

#### Loading
- **Duration**: Indeterminate
- **Type**: Circular progress indicator
- **Color**: Primary Green

#### Success Feedback
- **Duration**: 500ms
- **Type**: Checkmark animation
- **Color**: Success Green

### Animation Guidelines
- Use animations to provide feedback
- Keep animations short and subtle
- Respect user's reduced motion preferences
- Test animations on lower-end devices
- Don't over-animate

## Accessibility Standards

### Visual Accessibility
- **Color Contrast**: Minimum 4.5:1 for normal text, 3:1 for large text
- **Font Size**: Minimum 12px for body text
- **Touch Targets**: Minimum 48x48px for interactive elements
- **Focus Indicators**: Clear focus states for keyboard navigation

### Content Accessibility
- **Alt Text**: Descriptive alt text for images
- **Labels**: Clear labels for all inputs
- **Error Messages**: Descriptive and actionable error messages
- **Semantic HTML**: Use semantic elements where applicable

### Assistive Technology
- **Screen Readers**: Compatible with TalkBack and VoiceOver
- **Voice Control**: Support voice commands where possible
- **Keyboard Navigation**: Full keyboard navigation support

### Testing
- Test with screen readers
- Test with keyboard only
- Test with high contrast mode
- Test with reduced motion
- Test with different font sizes

## Screen-by-Screen Design Specifications

### Onboarding Screens

#### Welcome Screen
- **Layout**: Centered content
- **Elements**:
  - Logo (large, centered)
  - App name (H1)
  - Tagline (Body Medium)
  - Primary CTA button
  - Secondary link (Login)
- **Background**: White
- **Spacing**: XL between elements

#### Phone Verification Screen
- **Layout**: Centered form
- **Elements**:
  - Phone input (with country code)
  - OTP input (4-6 digits)
  - Resend OTP link
  - Verify button
- **Input Height**: 56px
- **Spacing**: M between inputs

### Main Screens

#### Home Screen
- **Layout**: Scrollable content
- **Elements**:
  - App bar with search
  - Categories carousel (horizontal scroll)
  - Featured products grid
  - Popular shops list
  - Promotional banner
- **Card Spacing**: M
- **Grid Columns**: 2 (mobile)

#### Product Detail Screen
- **Layout**: Scrollable content
- **Elements**:
  - Product images (carousel)
  - Product info (name, price, description)
  - Add to cart button (sticky bottom)
  - Reviews section
  - Similar products
- **Image Height**: 300px
- **Button Height**: 56px

#### Cart Screen
- **Layout**: List with summary
- **Elements**:
  - Cart items list
  - Quantity controls
  - Price summary
  - Checkout button
- **Item Height**: 100px
- **Summary**: Fixed at bottom

#### Order Tracking Screen
- **Layout**: Vertical timeline
- **Elements**:
  - Order info card
  - Status timeline
  - Driver info
  - Map view
  - Contact buttons
- **Timeline**: Vertical line with nodes
- **Map Height**: 200px

### Admin Screens

#### Dashboard Screen
- **Layout**: Grid of stats
- **Elements**:
  - Stats cards (orders, revenue, users)
  - Recent orders list
  - Quick actions
  - Charts (future)
- **Card Height**: 120px
- **Grid**: 2 columns (mobile)

#### Product Management Screen
- **Layout**: List with actions
- **Elements**:
  - Search and filter
  - Product list
  - Add product FAB
  - Quick price update button
- **Item Height**: 80px
- **FAB**: Bottom right

## User Interaction Patterns

### Navigation Patterns
- **Bottom Navigation**: Primary app navigation
- **Back Navigation**: Hierarchical navigation
- **Deep Linking**: Direct access to specific screens
- **Tab Navigation**: For related content

### Input Patterns
- **Form Validation**: Real-time validation with clear errors
- **Auto-complete**: Suggestions for search and addresses
- **Input Masks**: Format phone numbers, dates
- **Default Values**: Pre-fill where possible

### Feedback Patterns
- **Loading States**: Show progress for async operations
- **Success States**: Clear confirmation of successful actions
- **Error States**: Helpful error messages with recovery options
- **Empty States**: Friendly messages when no data exists

### Gesture Patterns
- **Pull to Refresh**: Refresh content lists
- **Swipe to Delete**: Remove items from lists
- **Long Press**: Context menus
- **Pinch to Zoom**: Image viewing

## Error States and Empty States

### Error States
- **Network Error**: Retry button with explanation
- **Server Error**: Friendly message with support contact
- **Validation Error**: Inline error messages
- **Permission Error**: Request permission with explanation

### Empty States
- **No Orders**: Friendly message with CTA to shop
- **No Products**: Message with filter reset option
- **No Results**: Search suggestion or category browse
- **Cart Empty**: CTA to browse products

### Design Principles for States
- Use illustrations or icons
- Provide clear, helpful messages
- Include actionable CTAs
- Maintain brand personality
- Avoid technical jargon

## Responsive Design Guidelines

### Mobile (< 600px)
- Single column layouts
- Bottom navigation
- Touch-optimized controls
- Simplified information density

### Tablet (600px - 1024px)
- Two column layouts where appropriate
- Side navigation option
- Larger touch targets
- More information density

### Desktop (> 1024px)
- Multi-column layouts
- Sidebar navigation
- Hover states
- Maximum content width (1200px)

### Responsive Strategies
- Use flexible layouts (Flexbox, Grid)
- Scale typography proportionally
- Adjust spacing for screen size
- Optimize images for different sizes
- Test on multiple devices

## Design Resources

### Tools
- **Design**: Figma (recommended)
- **Icons**: Material Icons
- **Images**: Firebase Storage
- **Fonts**: Google Fonts (Roboto, Open Sans)

### Assets
- **Logo**: Located in `assets/images/`
- **Brand Image**: Located in `assets/images/brand_image.png`
- **App Icons**: Generated with flutter_launcher_icons

### Design Tokens
- Maintain design tokens in code (constants)
- Use theme system in Flutter
- Document any deviations from this guide

---

**Last Updated**: 2026-05-23
**Maintained By**: ShopMate Design Team
**Version**: 1.0

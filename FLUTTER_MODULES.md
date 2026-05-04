# Flipkart Delivery App - Flutter UI Design

A comprehensive Flutter application for a multi-module delivery platform with support for Customers, Delivery Partners, Sellers, and Admin managers.

## 📱 Project Overview

This is a complete Flutter UI implementation of a Delivery App with the following modules:

### 1. **👤 Customer App**
- **Shopping**: Product listing, details, categories, search, filters, wishlist, recently viewed
- **Ordering**: Add to cart, checkout, address selection, delivery slot selection, coupon codes, order confirmation
- **Payment**: Multiple payment methods (UPI, Card, Net Banking, COD, Wallet)
- **Tracking**: Live order tracking, delivery partner details, ETA, map tracking
- **Notifications**: Order updates, offers, delivery alerts
- **Profile**: My orders, addresses, payment methods, account settings, help & support

### 2. **🚚 Delivery Partner App**
- **Authentication**: Mobile OTP login, document verification, profile setup
- **Order Management**: Accept/reject orders, order details, navigation
- **Delivery**: Start delivery, mark picked up, mark delivered, OTP verification
- **Navigation**: Google Maps integration, route optimization
- **Earnings**: Daily earnings, weekly reports, incentives, bonuses
- **Profile**: Personal info, vehicle info, documents

### 3. **🏪 Seller App**
- **Product Management**: Add, edit, delete products, stock management
- **Order Management**: New orders, processing, shipped, cancelled
- **Payments**: Seller earnings, settlements, reports
- **Analytics**: Sales reports, product performance

### 4. **👨‍💼 Admin Panel** (Most Important)
- **User Management**: Customers, delivery partners, sellers
- **Order Management**: All orders, cancel orders, refunds
- **Delivery Management**: Assign delivery, track delivery, performance monitoring
- **Seller Management**: Approve sellers, manage products, verify documents
- **Finance**: Payments, commissions, payouts
- **Analytics Dashboard**: Orders count, revenue, active users, delivery success rate
- **Offers & Coupons**: Create coupon, discount management
- **Notifications**: Push notifications, SMS, Email

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants.dart          # App-wide constants
│   └── theme.dart              # Theme configuration
│
├── models/
│   └── models.dart             # Data models (User, Product, Order, etc.)
│
├── services/
│   └── (API services placeholder)
│
├── widgets/
│   └── custom_widgets.dart     # Reusable UI components
│
├── views/
│   ├── auth/
│   │   └── auth_screens.dart   # Login, Sign up, OTP screens
│   │
│   ├── customer/
│   │   ├── customer_screens.dart      # Home, Product, Cart
│   │   └── checkout_tracking.dart     # Checkout, Tracking, Orders
│   │
│   ├── delivery_partner/
│   │   └── delivery_partner_screens.dart  # Dashboard, Delivery, Earnings
│   │
│   ├── seller/
│   │   └── seller_screens.dart  # Dashboard, Products, Analytics
│   │
│   └── admin/
│       └── admin_screens.dart   # Dashboard, Users, Orders, Finance
│
└── main.dart                    # Main app entry point
```

## 🎨 Design System

### Colors
- **Primary**: `#1976D2` (Blue)
- **Secondary**: `#00BCD4` (Cyan)
- **Accent**: `#FF6F00` (Orange)
- **Success**: `#4CAF50` (Green)
- **Error**: `#F44336` (Red)
- **Warning**: `#FFC107` (Amber)
- **Info**: `#2196F3` (Light Blue)

### Typography
- **Font Family**: Poppins
- Multiple text styles for headings, body text, and captions

### Components
- Custom buttons with loading states
- Text input fields with validation
- Product cards with ratings and prices
- Order cards with status badges
- Empty state indicators
- Status badges and chips

## 🛠 Installation & Setup

### Prerequisites
- Flutter SDK (v3.2.6 or higher)
- Dart SDK

### Dependencies
Add these to `pubspec.yaml`:

```yaml
dependencies:
  provider: ^6.0.0
  get: ^4.6.5
  google_fonts: ^5.0.0
  google_maps_flutter: ^2.5.0
  geolocator: ^9.0.2
  firebase_core: ^2.20.0
  firebase_messaging: ^14.6.0
  http: ^1.1.0
  dio: ^5.3.0
  sqflite: ^2.2.8
  image_picker: ^1.0.0
  cached_network_image: ^3.3.0
  intl: ^0.18.1
  fl_chart: ^0.63.0
  qr_flutter: ^4.0.0
  razorpay_flutter: ^1.3.5
  url_launcher: ^6.1.14
  share_plus: ^7.0.0
  equatable: ^2.0.5
```

### Setup Steps

1. **Clone or create the project**
   ```bash
   flutter create deliveryapp_provider
   cd deliveryapp_provider
   ```

2. **Update pubspec.yaml** with the dependencies listed above

3. **Get dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Available Screens

### Authentication
- ✅ Login Screen
- ✅ Sign Up Screen
- ✅ OTP Verification

### Customer Module
- ✅ Home Screen (Products & Categories)
- ✅ Product Details
- ✅ Shopping Cart
- ✅ Checkout
- ✅ Order Tracking
- ✅ My Orders

### Delivery Partner Module
- ✅ Dashboard
- ✅ Delivery Status/Active Orders
- ✅ Earnings Dashboard

### Seller Module
- ✅ Dashboard
- ✅ Product Management
- ✅ Analytics

### Admin Module
- ✅ Dashboard with KPIs
- ✅ User Management
- ✅ Order Management
- ✅ Finance Management

## 🔄 Navigation

The app uses named routes for navigation. Access different modules from the home router:

```dart
// Navigate to screens
Navigator.pushNamed(context, '/customer-home');
Navigator.pushNamed(context, '/delivery-partner-home');
Navigator.pushNamed(context, '/seller-dashboard');
Navigator.pushNamed(context, '/admin-dashboard');
```

## 🎯 Key Features

### 1. **Responsive Design**
- Adapts to different screen sizes
- Touch-optimized components
- Proper spacing and padding

### 2. **Consistent UI/UX**
- Material Design 3
- Custom theme system
- Reusable components
- Smooth animations

### 3. **Data Models**
- User (Customer, Seller, Delivery Partner, Admin)
- Product
- Order
- Address
- Cart Items
- Coupons

### 4. **Authentication Flow**
- Email/Password login
- Mobile OTP verification
- Sign up with role selection
- Password reset functionality

## 📊 Data Models

### User
```dart
User(
  id, name, email, phone, role,
  profileImage, fcmToken, isActive,
  createdAt, updatedAt
)
```

### Product
```dart
Product(
  id, sellerId, name, description,
  price, discountPrice, category, stock,
  images, rating, reviews, createdAt
)
```

### Order
```dart
Order(
  id, customerId, deliveryPartnerId,
  items, deliveryAddress, totalAmount,
  discount, tax, deliveryCharge,
  paymentMethod, orderStatus, deliveryStatus,
  orderDate, estimatedDelivery, deliveredAt
)
```

## 🔐 Security Features

- Input validation on all forms
- Error handling and user feedback
- Status-based access control
- OTP verification for sensitive operations

## 📝 Customization Guide

### Change Theme Colors
Edit `lib/core/theme.dart`:

```dart
static const Color primaryColor = Color(0xFF1976D2);
static const Color secondaryColor = Color(0xFF00BCD4);
// ... update colors as needed
```

### Add New Screens
1. Create new file in appropriate `views/` folder
2. Import in `main.dart`
3. Add route in `MaterialApp`

### Modify Components
Edit `lib/widgets/custom_widgets.dart` to customize:
- CustomButton
- CustomTextField
- ProductCard
- OrderCard
- etc.

## 📦 Build APK/iOS

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 🚀 Future Enhancements

- [ ] State management (Provider/GetX integration)
- [ ] API integration
- [ ] Real-time notifications
- [ ] Payment gateway integration
- [ ] Maps integration for live tracking
- [ ] Database persistence (SQLite/Firebase)
- [ ] Unit and widget tests
- [ ] Push notifications setup
- [ ] Image upload functionality
- [ ] Dark mode implementation

## 📞 Quick Navigation Buttons

The home router provides quick access to all samples:

- **Role Selection**: Click role cards to view that module's dashboard
- **Sample Screens**: Quick buttons to navigate to specific screens
- **Bottom Navigation**: In each module for navigation between related screens

## 🤝 Contributing

To add new features:
1. Create components in `widgets/`
2. Create screens in appropriate `views/` folder
3. Update `main.dart` routes
4. Follow the existing code style and patterns

## 📄 License

This project is provided as a UI template for Flutter developers.

---

**Happy Coding! 🎉**

For questions or improvements, refer to the Flutter documentation: https://flutter.dev/docs

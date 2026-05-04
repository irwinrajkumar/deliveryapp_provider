import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'views/auth/auth_screens.dart';
import 'views/customer/customer_screens.dart';
import 'views/customer/checkout_tracking.dart';
import 'views/delivery_partner/delivery_partner_screens.dart';
import 'views/seller/seller_screens.dart';
import 'views/admin/admin_screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flipkart Delivery App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      home: const HomeRouter(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/otp': (context) => const OTPVerificationScreen(),
        '/customer-home': (context) => const CustomerHomeScreen(),
        '/product-details': (context) => const ProductDetailsScreen(),
        '/cart': (context) => const CartScreen(),
        '/checkout': (context) => const CheckoutScreen(),
        '/order-tracking': (context) => const OrderTrackingScreen(),
        '/my-orders': (context) => const MyOrdersScreen(),
        '/delivery-partner-home': (context) => const DeliveryPartnerHomeScreen(),
        '/delivery-status': (context) => const DeliveryStatusScreen(),
        '/earnings': (context) => const EarningsScreen(),
        '/seller-dashboard': (context) => const SellerDashboardScreen(),
        '/product-management': (context) => const ProductManagementScreen(),
        '/seller-analytics': (context) => const AnalyticsScreen(),
        '/admin-dashboard': (context) => const AdminDashboardScreen(),
        '/user-management': (context) => const UserManagementScreen(),
        '/order-management': (context) => const OrderManagementScreen(),
        '/finance-management': (context) => const FinanceManagementScreen(),
      },
    );
  }
}

class HomeRouter extends StatefulWidget {
  const HomeRouter({Key? key}) : super(key: key);

  @override
  State<HomeRouter> createState() => _HomeRouterState();
}

class _HomeRouterState extends State<HomeRouter> {
  int _selectedRole = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 20),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to Delivery App',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select your role to get started',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 32),
                  // Role Selection Grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 1,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: [
                      _buildRoleCard(
                        icon: Icons.shopping_bag,
                        title: 'Customer',
                        description: 'Buy & Receive\nProducts',
                        index: 0,
                        onTap: () {
                          Navigator.pushNamed(context, '/customer-home');
                        },
                      ),
                      _buildRoleCard(
                        icon: Icons.local_shipping,
                        title: 'Delivery\nPartner',
                        description: 'Deliver\nPackages',
                        index: 1,
                        onTap: () {
                          Navigator.pushNamed(context, '/delivery-partner-home');
                        },
                      ),
                      _buildRoleCard(
                        icon: Icons.store,
                        title: 'Seller',
                        description: 'Sell\nProducts',
                        index: 2,
                        onTap: () {
                          Navigator.pushNamed(context, '/seller-dashboard');
                        },
                      ),
                      _buildRoleCard(
                        icon: Icons.admin_panel_settings,
                        title: 'Admin',
                        description: 'Manage\nPlatform',
                        index: 3,
                        onTap: () {
                          Navigator.pushNamed(context, '/admin-dashboard');
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Sample Screens Grid
                  Text(
                    'Explore Sample Screens',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildScreenButton('Login', () {
                        Navigator.pushNamed(context, '/login');
                      }),
                      _buildScreenButton('Product', () {
                        Navigator.pushNamed(context, '/product-details');
                      }),
                      _buildScreenButton('Cart', () {
                        Navigator.pushNamed(context, '/cart');
                      }),
                      _buildScreenButton('Checkout', () {
                        Navigator.pushNamed(context, '/checkout');
                      }),
                      _buildScreenButton('Tracking', () {
                        Navigator.pushNamed(context, '/order-tracking');
                      }),
                      _buildScreenButton('Earnings', () {
                        Navigator.pushNamed(context, '/earnings');
                      }),
                      _buildScreenButton('Analytics', () {
                        Navigator.pushNamed(context, '/seller-analytics');
                      }),
                      _buildScreenButton('Users', () {
                        Navigator.pushNamed(context, '/user-management');
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleCard({
    required IconData icon,
    required String title,
    required String description,
    required int index,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _selectedRole == index
                ? AppTheme.primaryColor
                : AppTheme.dividerColor,
            width: _selectedRole == index ? 2 : 1,
          ),
          color: _selectedRole == index
              ? AppTheme.primaryColor.withOpacity(0.05)
              : Colors.white,
          boxShadow: [
            if (_selectedRole == index)
              BoxShadow(
                color: AppTheme.primaryColor.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 32,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScreenButton(String label, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}

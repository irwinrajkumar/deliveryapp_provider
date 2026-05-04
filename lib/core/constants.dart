class AppConstants {
  // API URLs
  static const String baseUrl = 'https://api.deliveryapp.com';
  
  // Asset Paths
  static const String imagePath = 'assets/images/';
  static const String iconPath = 'assets/icons/';
  
  // Pagination
  static const int pageSize = 20;
  
  // Timeouts
  static const int apiTimeout = 30;
  
  // Local Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userRoleKey = 'user_role';
  static const String userDataKey = 'user_data';
  static const String addressesKey = 'addresses';
  static const String ordersKey = 'orders';
  
  // User Roles
  static const String roleCustomer = 'customer';
  static const String roleDeliveryPartner = 'delivery_partner';
  static const String roleSeller = 'seller';
  static const String roleAdmin = 'admin';
  static const String roleWarehouse = 'warehouse';
  
  // Order Status
  static const String orderPending = 'pending';
  static const String orderConfirmed = 'confirmed';
  static const String orderPickupReady = 'pickup_ready';
  static const String orderPickedUp = 'picked_up';
  static const String orderInTransit = 'in_transit';
  static const String orderDelivered = 'delivered';
  static const String orderCancelled = 'cancelled';
  static const String orderRefunded = 'refunded';
  
  // Payment Methods
  static const String paymentUPI = 'upi';
  static const String paymentCard = 'card';
  static const String paymentNetBanking = 'net_banking';
  static const String paymentCOD = 'cod';
  static const String paymentWallet = 'wallet';
  
  // Delivery Status
  static const String deliveryAssigned = 'assigned';
  static const String deliveryPickedUp = 'picked_up';
  static const String deliveryInTransit = 'in_transit';
  static const String deliveryDelivered = 'delivered';
  static const String deliveryFailed = 'failed';
  static const String deliveryCancelled = 'cancelled';
}

class ErrorMessages {
  static const String networkError = 'Network error. Please check your connection.';
  static const String serverError = 'Server error. Please try again.';
  static const String invalidEmail = 'Invalid email address';
  static const String invalidPassword = 'Password must be at least 6 characters';
  static const String fieldRequired = 'This field is required';
  static const String unauthorised = 'Unauthorised. Please login again.';
  static const String notFound = 'Resource not found';
}

class SuccessMessages {
  static const String loginSuccess = 'Login successful';
  static const String signupSuccess = 'Account created successfully';
  static const String updateSuccess = 'Updated successfully';
  static const String deleteSuccess = 'Deleted successfully';
  static const String orderPlaced = 'Order placed successfully';
  static const String orderCancelled = 'Order cancelled successfully';
}

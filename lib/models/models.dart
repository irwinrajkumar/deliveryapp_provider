import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String? profileImage;
  final String? fcmToken;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImage,
    this.fcmToken,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    role,
    profileImage,
    fcmToken,
    isActive,
    createdAt,
    updatedAt,
  ];
}

class Address extends Equatable {
  final String id;
  final String userId;
  final String label;
  final String fullAddress;
  final String city;
  final String state;
  final String zipCode;
  final double latitude;
  final double longitude;
  final bool isDefault;
  final DateTime createdAt;

  const Address({
    required this.id,
    required this.userId,
    required this.label,
    required this.fullAddress,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.latitude,
    required this.longitude,
    this.isDefault = false,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    label,
    fullAddress,
    city,
    state,
    zipCode,
    latitude,
    longitude,
    isDefault,
    createdAt,
  ];
}

class Product extends Equatable {
  final String id;
  final String sellerId;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final String category;
  final int stock;
  final List<String> images;
  final double rating;
  final int reviews;
  final DateTime createdAt;

  const Product({
    required this.id,
    required this.sellerId,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    required this.category,
    required this.stock,
    required this.images,
    required this.rating,
    required this.reviews,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    sellerId,
    name,
    description,
    price,
    discountPrice,
    category,
    stock,
    images,
    rating,
    reviews,
    createdAt,
  ];
}

class CartItem extends Equatable {
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final String image;

  const CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.image,
  });

  double get total => price * quantity;

  @override
  List<Object?> get props => [productId, productName, price, quantity, image];
}

class Order extends Equatable {
  final String id;
  final String customerId;
  final String? deliveryPartnerId;
  final List<CartItem> items;
  final Address deliveryAddress;
  final double totalAmount;
  final double discount;
  final double tax;
  final double deliveryCharge;
  final String paymentMethod;
  final String orderStatus;
  final String deliveryStatus;
  final DateTime orderDate;
  final DateTime? estimatedDelivery;
  final DateTime? deliveredAt;

  const Order({
    required this.id,
    required this.customerId,
    this.deliveryPartnerId,
    required this.items,
    required this.deliveryAddress,
    required this.totalAmount,
    required this.discount,
    required this.tax,
    required this.deliveryCharge,
    required this.paymentMethod,
    required this.orderStatus,
    required this.deliveryStatus,
    required this.orderDate,
    this.estimatedDelivery,
    this.deliveredAt,
  });

  @override
  List<Object?> get props => [
    id,
    customerId,
    deliveryPartnerId,
    items,
    deliveryAddress,
    totalAmount,
    discount,
    tax,
    deliveryCharge,
    paymentMethod,
    orderStatus,
    deliveryStatus,
    orderDate,
    estimatedDelivery,
    deliveredAt,
  ];
}

class DeliveryPartner extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String vehicleType;
  final String vehicleNumber;
  final String licenseNumber;
  final List<String> documents;
  final bool isDocumentVerified;
  final bool isActive;
  final double rating;
  final int totalDeliveries;
  final DateTime createdAt;

  const DeliveryPartner({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.vehicleType,
    required this.vehicleNumber,
    required this.licenseNumber,
    required this.documents,
    required this.isDocumentVerified,
    required this.isActive,
    required this.rating,
    required this.totalDeliveries,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    vehicleType,
    vehicleNumber,
    licenseNumber,
    documents,
    isDocumentVerified,
    isActive,
    rating,
    totalDeliveries,
    createdAt,
  ];
}

class Seller extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String businessName;
  final String? businessLogo;
  final String? bankDetails;
  final bool isApproved;
  final bool isActive;
  final int totalProducts;
  final double rating;
  final DateTime createdAt;

  const Seller({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.businessName,
    this.businessLogo,
    this.bankDetails,
    required this.isApproved,
    required this.isActive,
    required this.totalProducts,
    required this.rating,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    businessName,
    businessLogo,
    bankDetails,
    isApproved,
    isActive,
    totalProducts,
    rating,
    createdAt,
  ];
}

class Coupon extends Equatable {
  final String id;
  final String code;
  final String description;
  final double discountPercent;
  final double minAmount;
  final int maxUsage;
  final int currentUsage;
  final DateTime expiryDate;
  final bool isActive;

  const Coupon({
    required this.id,
    required this.code,
    required this.description,
    required this.discountPercent,
    required this.minAmount,
    required this.maxUsage,
    required this.currentUsage,
    required this.expiryDate,
    required this.isActive,
  });

  @override
  List<Object?> get props => [
    id,
    code,
    description,
    discountPercent,
    minAmount,
    maxUsage,
    currentUsage,
    expiryDate,
    isActive,
  ];
}

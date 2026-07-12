import 'package:equatable/equatable.dart';
import '../../../../features/catalog/domain/entities/laptop.dart';
import '../../../../features/orders/domain/entities/order.dart';

abstract class SellerState extends Equatable {
  const SellerState();

  @override
  List<Object?> get props => [];
}

class SellerInitial extends SellerState {}

class SellerLoading extends SellerState {}

class SellerLoaded extends SellerState {
  final String storeId;
  final String storeName;
  final String logoUrl;
  final double rating;
  final int reviewsCount;
  final String location;

  // KPI Metrics
  final double todayRevenue;
  final double totalRevenue;
  final int pendingOrdersCount;
  final int processingOrdersCount;
  final int completedOrdersCount;
  final int cancelledOrdersCount;
  final int lowStockProductsCount;
  final int newReviewsCount;

  // Collections
  final List<Laptop> products;
  final List<OrderModel> orders;
  final List<Map<String, dynamic>> reviews;
  final List<Map<String, dynamic>> promotions;

  // Settings
  final String email;
  final String phone;
  final String workingHours;
  final String coverUrl;
  final double shippingFee;
  final double taxRate;

  const SellerLoaded({
    required this.storeId,
    required this.storeName,
    required this.logoUrl,
    required this.rating,
    required this.reviewsCount,
    required this.location,
    required this.todayRevenue,
    required this.totalRevenue,
    required this.pendingOrdersCount,
    required this.processingOrdersCount,
    required this.completedOrdersCount,
    required this.cancelledOrdersCount,
    required this.lowStockProductsCount,
    required this.newReviewsCount,
    required this.products,
    required this.orders,
    required this.reviews,
    required this.promotions,
    required this.email,
    required this.phone,
    required this.workingHours,
    required this.coverUrl,
    required this.shippingFee,
    required this.taxRate,
  });

  SellerLoaded copyWith({
    String? storeId,
    String? storeName,
    String? logoUrl,
    double? rating,
    int? reviewsCount,
    String? location,
    double? todayRevenue,
    double? totalRevenue,
    int? pendingOrdersCount,
    int? processingOrdersCount,
    int? completedOrdersCount,
    int? cancelledOrdersCount,
    int? lowStockProductsCount,
    int? newReviewsCount,
    List<Laptop>? products,
    List<OrderModel>? orders,
    List<Map<String, dynamic>>? reviews,
    List<Map<String, dynamic>>? promotions,
    String? email,
    String? phone,
    String? workingHours,
    String? coverUrl,
    double? shippingFee,
    double? taxRate,
  }) {
    return SellerLoaded(
      storeId: storeId ?? this.storeId,
      storeName: storeName ?? this.storeName,
      logoUrl: logoUrl ?? this.logoUrl,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      location: location ?? this.location,
      todayRevenue: todayRevenue ?? this.todayRevenue,
      totalRevenue: totalRevenue ?? this.totalRevenue,
      pendingOrdersCount: pendingOrdersCount ?? this.pendingOrdersCount,
      processingOrdersCount: processingOrdersCount ?? this.processingOrdersCount,
      completedOrdersCount: completedOrdersCount ?? this.completedOrdersCount,
      cancelledOrdersCount: cancelledOrdersCount ?? this.cancelledOrdersCount,
      lowStockProductsCount: lowStockProductsCount ?? this.lowStockProductsCount,
      newReviewsCount: newReviewsCount ?? this.newReviewsCount,
      products: products ?? this.products,
      orders: orders ?? this.orders,
      reviews: reviews ?? this.reviews,
      promotions: promotions ?? this.promotions,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      workingHours: workingHours ?? this.workingHours,
      coverUrl: coverUrl ?? this.coverUrl,
      shippingFee: shippingFee ?? this.shippingFee,
      taxRate: taxRate ?? this.taxRate,
    );
  }

  @override
  List<Object?> get props => [
        storeId,
        storeName,
        logoUrl,
        rating,
        reviewsCount,
        location,
        todayRevenue,
        totalRevenue,
        pendingOrdersCount,
        processingOrdersCount,
        completedOrdersCount,
        cancelledOrdersCount,
        lowStockProductsCount,
        newReviewsCount,
        products,
        orders,
        reviews,
        promotions,
        email,
        phone,
        workingHours,
        coverUrl,
        shippingFee,
        taxRate,
      ];
}

class SellerError extends SellerState {
  final String message;

  const SellerError(this.message);

  @override
  List<Object?> get props => [message];
}

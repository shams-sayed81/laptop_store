import 'package:equatable/equatable.dart';
import '../../../../features/catalog/domain/entities/brand.dart';
import '../../../../features/catalog/domain/entities/category.dart';
import '../../../../features/catalog/domain/entities/laptop.dart';
import '../../../../features/orders/domain/entities/order.dart';

abstract class AdminState extends Equatable {
  const AdminState();

  @override
  List<Object?> get props => [];
}

class AdminInitial extends AdminState {}

class AdminLoading extends AdminState {}

class AdminLoaded extends AdminState {
  // KPI Metrics
  final double totalRevenue;
  final double monthlyRevenue;
  final double todaySales;
  final int totalOrdersCount;
  final int pendingOrdersCount;
  final int completedOrdersCount;
  final int cancelledOrdersCount;
  final int activeCustomersCount;
  final int activeSellersCount;
  final int pendingSellersCount;
  final int totalProductsCount;
  final int outOfStockProductsCount;

  // Lists & Collections
  final List<Map<String, String>> banners;
  final List<Brand> brands;
  final List<Category> categories;
  final List<Laptop> laptops;
  final List<OrderModel> orders;
  final List<Map<String, dynamic>> coupons;
  final List<Map<String, dynamic>> customers;
  final List<Map<String, dynamic>> sellerRequests;
  final List<Map<String, dynamic>> recentActivities;
  final List<Map<String, dynamic>> reviews;
  final List<Map<String, dynamic>> announcements;
  
  // Settings
  final double taxRate;
  final double shippingFee;
  final List<String> paymentMethods;

  const AdminLoaded({
    required this.totalRevenue,
    required this.monthlyRevenue,
    required this.todaySales,
    required this.totalOrdersCount,
    required this.pendingOrdersCount,
    required this.completedOrdersCount,
    required this.cancelledOrdersCount,
    required this.activeCustomersCount,
    required this.activeSellersCount,
    required this.pendingSellersCount,
    required this.totalProductsCount,
    required this.outOfStockProductsCount,
    required this.banners,
    required this.brands,
    required this.categories,
    required this.laptops,
    required this.orders,
    required this.coupons,
    required this.customers,
    required this.sellerRequests,
    required this.recentActivities,
    required this.reviews,
    required this.announcements,
    required this.taxRate,
    required this.shippingFee,
    required this.paymentMethods,
  });

  AdminLoaded copyWith({
    double? totalRevenue,
    double? monthlyRevenue,
    double? todaySales,
    int? totalOrdersCount,
    int? pendingOrdersCount,
    int? completedOrdersCount,
    int? cancelledOrdersCount,
    int? activeCustomersCount,
    int? activeSellersCount,
    int? pendingSellersCount,
    int? totalProductsCount,
    int? outOfStockProductsCount,
    List<Map<String, String>>? banners,
    List<Brand>? brands,
    List<Category>? categories,
    List<Laptop>? laptops,
    List<OrderModel>? orders,
    List<Map<String, dynamic>>? coupons,
    List<Map<String, dynamic>>? customers,
    List<Map<String, dynamic>>? sellerRequests,
    List<Map<String, dynamic>>? recentActivities,
    List<Map<String, dynamic>>? reviews,
    List<Map<String, dynamic>>? announcements,
    double? taxRate,
    double? shippingFee,
    List<String>? paymentMethods,
  }) {
    return AdminLoaded(
      totalRevenue: totalRevenue ?? this.totalRevenue,
      monthlyRevenue: monthlyRevenue ?? this.monthlyRevenue,
      todaySales: todaySales ?? this.todaySales,
      totalOrdersCount: totalOrdersCount ?? this.totalOrdersCount,
      pendingOrdersCount: pendingOrdersCount ?? this.pendingOrdersCount,
      completedOrdersCount: completedOrdersCount ?? this.completedOrdersCount,
      cancelledOrdersCount: cancelledOrdersCount ?? this.cancelledOrdersCount,
      activeCustomersCount: activeCustomersCount ?? this.activeCustomersCount,
      activeSellersCount: activeSellersCount ?? this.activeSellersCount,
      pendingSellersCount: pendingSellersCount ?? this.pendingSellersCount,
      totalProductsCount: totalProductsCount ?? this.totalProductsCount,
      outOfStockProductsCount: outOfStockProductsCount ?? this.outOfStockProductsCount,
      banners: banners ?? this.banners,
      brands: brands ?? this.brands,
      categories: categories ?? this.categories,
      laptops: laptops ?? this.laptops,
      orders: orders ?? this.orders,
      coupons: coupons ?? this.coupons,
      customers: customers ?? this.customers,
      sellerRequests: sellerRequests ?? this.sellerRequests,
      recentActivities: recentActivities ?? this.recentActivities,
      reviews: reviews ?? this.reviews,
      announcements: announcements ?? this.announcements,
      taxRate: taxRate ?? this.taxRate,
      shippingFee: shippingFee ?? this.shippingFee,
      paymentMethods: paymentMethods ?? this.paymentMethods,
    );
  }

  @override
  List<Object?> get props => [
        totalRevenue,
        monthlyRevenue,
        todaySales,
        totalOrdersCount,
        pendingOrdersCount,
        completedOrdersCount,
        cancelledOrdersCount,
        activeCustomersCount,
        activeSellersCount,
        pendingSellersCount,
        totalProductsCount,
        outOfStockProductsCount,
        banners,
        brands,
        categories,
        laptops,
        orders,
        coupons,
        customers,
        sellerRequests,
        recentActivities,
        reviews,
        announcements,
        taxRate,
        shippingFee,
        paymentMethods,
      ];
}

class AdminError extends AdminState {
  final String message;

  const AdminError(this.message);

  @override
  List<Object?> get props => [message];
}

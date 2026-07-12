import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../features/catalog/domain/entities/brand.dart';
import '../../../../features/catalog/domain/entities/category.dart';
import '../../../../features/catalog/domain/entities/laptop.dart';
import '../../../../features/catalog/domain/entities/store.dart';
import '../../../../features/orders/domain/entities/order.dart';
import 'admin_state.dart';

@injectable
class AdminCubit extends Cubit<AdminState> {
  AdminCubit() : super(AdminInitial());

  Future<void> loadDashboardData() async {
    emit(AdminLoading());
    await Future.delayed(const Duration(milliseconds: 600));
    _refreshState();
  }

  void _refreshState() {
    try {
      // Calculate Stats
      double totalRevenue = 0.0;
      double monthlyRevenue = 0.0;
      double todaySales = 0.0;

      final now = DateTime.now();
      final thirtyDaysAgo = now.subtract(const Duration(days: 30));

      for (final order in MockDatabase.orders) {
        if (order.status != 'Cancelled') {
          totalRevenue += order.total;
          
          if (order.createdAt.isAfter(thirtyDaysAgo)) {
            monthlyRevenue += order.total;
          }

          if (order.createdAt.year == now.year &&
              order.createdAt.month == now.month &&
              order.createdAt.day == now.day) {
            todaySales += order.total;
          }
        }
      }

      final totalOrdersCount = MockDatabase.orders.length;
      final pendingOrdersCount = MockDatabase.orders.where((o) => o.status == 'Pending').length;
      final completedOrdersCount = MockDatabase.orders.where((o) => o.status == 'Delivered').length;
      final cancelledOrdersCount = MockDatabase.orders.where((o) => o.status == 'Cancelled').length;

      final activeCustomersCount = MockDatabase.customers.where((c) => c['status'] == 'Active').length;
      final activeSellersCount = MockDatabase.stores.where((s) {
        final details = MockDatabase.storeDetails[s.id];
        return details != null && details['status'] == 'Active';
      }).length;
      final pendingSellersCount = MockDatabase.pendingSellerRequests.length;

      final totalProductsCount = MockDatabase.laptops.length;
      final outOfStockProductsCount = MockDatabase.laptops.where((l) => l.stockCount == 0 || !l.isAvailable).length;

      // Flatten Reviews
      final List<Map<String, dynamic>> flattenedReviews = [];
      MockDatabase.laptopReviews.forEach((laptopId, reviewsList) {
        final laptop = MockDatabase.laptops.firstWhere(
          (l) => l.id == laptopId,
          orElse: () => Laptop(
            id: laptopId,
            name: 'Unknown Laptop',
            brand: '',
            category: '',
            description: '',
            price: 0,
            imageUrl: '',
            images: const [],
            rating: 0.0,
            reviewsCount: 0,
            specs: const {},
            storeId: '',
            storeName: '',
            isAvailable: false,
            stockCount: 0,
          ),
        );
        for (final r in reviewsList) {
          flattenedReviews.add({
            'id': r.id,
            'laptopId': laptopId,
            'laptopName': laptop.name,
            'userName': r.userName,
            'userAvatarUrl': r.userAvatarUrl,
            'rating': r.rating,
            'content': r.content,
            'createdAt': r.createdAt,
            'isVerified': r.isVerified,
            'helpfulCount': r.helpfulCount,
            'isHidden': MockDatabase.hiddenReviews.contains(r.id),
            'isReported': MockDatabase.reportedReviews.contains(r.id),
          });
        }
      });

      emit(AdminLoaded(
        totalRevenue: totalRevenue,
        monthlyRevenue: monthlyRevenue,
        todaySales: todaySales,
        totalOrdersCount: totalOrdersCount,
        pendingOrdersCount: pendingOrdersCount,
        completedOrdersCount: completedOrdersCount,
        cancelledOrdersCount: cancelledOrdersCount,
        activeCustomersCount: activeCustomersCount,
        activeSellersCount: activeSellersCount,
        pendingSellersCount: pendingSellersCount,
        totalProductsCount: totalProductsCount,
        outOfStockProductsCount: outOfStockProductsCount,
        banners: List<Map<String, String>>.from(MockDatabase.banners),
        brands: List<Brand>.from(MockDatabase.brands),
        categories: List<Category>.from(MockDatabase.categories),
        laptops: List<Laptop>.from(MockDatabase.laptops),
        orders: List<OrderModel>.from(MockDatabase.orders),
        coupons: List<Map<String, dynamic>>.from(MockDatabase.coupons),
        customers: List<Map<String, dynamic>>.from(MockDatabase.customers),
        sellerRequests: List<Map<String, dynamic>>.from(MockDatabase.pendingSellerRequests),
        recentActivities: List<Map<String, dynamic>>.from(MockDatabase.recentActivities),
        reviews: flattenedReviews,
        announcements: List<Map<String, dynamic>>.from(MockDatabase.adminAnnouncements),
        taxRate: MockDatabase.platformTaxRate,
        shippingFee: MockDatabase.platformShippingFee,
        paymentMethods: List<String>.from(MockDatabase.activePaymentMethods),
      ));
    } catch (e) {
      emit(AdminError('Failed to refresh data: ${e.toString()}'));
    }
  }

  // --- Seller Management ---

  Future<void> approveSeller(String requestId) async {
    final req = MockDatabase.pendingSellerRequests.firstWhere((r) => r['id'] == requestId);
    MockDatabase.pendingSellerRequests.remove(req);

    final newStore = Store(
      id: requestId.replaceAll('req_', ''),
      name: req['name'],
      description: req['description'],
      logoUrl: req['logoUrl'],
      rating: 5.0,
      reviewsCount: 0,
      location: req['location'],
      isCertified: true,
    );

    MockDatabase.stores.add(newStore);
    MockDatabase.storeDetails[newStore.id] = {
      'status': 'Active',
      'email': req['email'],
      'phone': req['phone'],
      'workingHours': '09:00 - 18:00',
      'coverUrl': 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=1200',
      'shippingFee': 0.0,
      'taxRate': 0.10,
    };

    MockDatabase.recentActivities.insert(0, {
      'id': 'act_${DateTime.now().millisecondsSinceEpoch}',
      'message': 'Approved seller request for "${newStore.name}"',
      'time': DateTime.now().toString().substring(0, 19),
      'type': 'seller',
    });

    _refreshState();
  }

  Future<void> rejectSeller(String requestId) async {
    MockDatabase.pendingSellerRequests.removeWhere((r) => r['id'] == requestId);
    _refreshState();
  }

  Future<void> suspendSeller(String storeId) async {
    final details = MockDatabase.storeDetails[storeId];
    if (details != null) {
      details['status'] = 'Suspended';
      
      MockDatabase.recentActivities.insert(0, {
        'id': 'act_${DateTime.now().millisecondsSinceEpoch}',
        'message': 'Suspended seller "$storeId"',
        'time': DateTime.now().toString().substring(0, 19),
        'type': 'seller',
      });
    }
    _refreshState();
  }

  Future<void> activateSeller(String storeId) async {
    final details = MockDatabase.storeDetails[storeId];
    if (details != null) {
      details['status'] = 'Active';
    }
    _refreshState();
  }

  Future<void> addSeller(String name, String desc, String logoUrl, String location, String email, String phone) async {
    final id = 'store_${DateTime.now().millisecondsSinceEpoch}';
    final newStore = Store(
      id: id,
      name: name,
      description: desc,
      logoUrl: logoUrl.isNotEmpty ? logoUrl : 'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200',
      rating: 5.0,
      reviewsCount: 0,
      location: location,
      isCertified: true,
    );
    MockDatabase.stores.add(newStore);
    MockDatabase.storeDetails[id] = {
      'status': 'Active',
      'email': email,
      'phone': phone,
      'workingHours': '09:00 - 18:00',
      'coverUrl': 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=1200',
      'shippingFee': 0.0,
      'taxRate': 0.10,
    };
    _refreshState();
  }

  Future<void> editSeller(String id, String name, String desc, String location, String email, String phone) async {
    final storeIndex = MockDatabase.stores.indexWhere((s) => s.id == id);
    if (storeIndex != -1) {
      final old = MockDatabase.stores[storeIndex];
      MockDatabase.stores[storeIndex] = Store(
        id: id,
        name: name,
        description: desc,
        logoUrl: old.logoUrl,
        rating: old.rating,
        reviewsCount: old.reviewsCount,
        location: location,
        isCertified: old.isCertified,
      );
      final details = MockDatabase.storeDetails[id];
      if (details != null) {
        details['email'] = email;
        details['phone'] = phone;
      }
    }
    _refreshState();
  }

  Future<void> deleteSeller(String storeId) async {
    MockDatabase.stores.removeWhere((s) => s.id == storeId);
    MockDatabase.storeDetails.remove(storeId);
    _refreshState();
  }

  // --- Product Management ---

  Future<void> deleteProduct(String laptopId) async {
    MockDatabase.laptops.removeWhere((l) => l.id == laptopId);
    _refreshState();
  }

  Future<void> featureProduct(String laptopId, bool feature) async {
    final index = MockDatabase.laptops.indexWhere((l) => l.id == laptopId);
    if (index != -1) {
      final old = MockDatabase.laptops[index];
      MockDatabase.laptops[index] = old.copyWith(isHotDeal: feature);
    }
    _refreshState();
  }

  Future<void> editProductPrice(String laptopId, double price) async {
    final index = MockDatabase.laptops.indexWhere((l) => l.id == laptopId);
    if (index != -1) {
      final old = MockDatabase.laptops[index];
      MockDatabase.laptops[index] = old.copyWith(price: price);
    }
    _refreshState();
  }

  // --- Category & Brand ---

  Future<void> addCategory(String name, String icon) async {
    final id = name.toLowerCase().replaceAll(' ', '_');
    MockDatabase.categories.add(Category(id: id, name: name, iconName: icon, laptopCount: 0));
    _refreshState();
  }

  Future<void> editCategory(String id, String name, String icon) async {
    final index = MockDatabase.categories.indexWhere((c) => c.id == id);
    if (index != -1) {
      final old = MockDatabase.categories[index];
      MockDatabase.categories[index] = Category(id: id, name: name, iconName: icon, laptopCount: old.laptopCount);
    }
    _refreshState();
  }

  Future<void> deleteCategory(String id) async {
    MockDatabase.categories.removeWhere((c) => c.id == id);
    _refreshState();
  }

  Future<void> addBrand(String name, String logo) async {
    final id = name.toLowerCase().replaceAll(' ', '_');
    MockDatabase.brands.add(Brand(id: id, name: name, logoUrl: logo.isNotEmpty ? logo : 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=200', laptopCount: 0));
    _refreshState();
  }

  Future<void> editBrand(String id, String name, String logo) async {
    final index = MockDatabase.brands.indexWhere((b) => b.id == id);
    if (index != -1) {
      final old = MockDatabase.brands[index];
      MockDatabase.brands[index] = Brand(id: id, name: name, logoUrl: logo.isNotEmpty ? logo : old.logoUrl, laptopCount: old.laptopCount);
    }
    _refreshState();
  }

  Future<void> deleteBrand(String id) async {
    MockDatabase.brands.removeWhere((b) => b.id == id);
    _refreshState();
  }

  // --- Banners ---

  Future<void> addBanner(String title, String subtitle, String imageUrl, String tag) async {
    MockDatabase.banners.add({
      'title': title,
      'subtitle': subtitle,
      'imageUrl': imageUrl,
      'tag': tag,
    });
    _refreshState();
  }

  Future<void> editBanner(int index, String title, String subtitle, String imageUrl, String tag) async {
    if (index >= 0 && index < MockDatabase.banners.length) {
      MockDatabase.banners[index] = {
        'title': title,
        'subtitle': subtitle,
        'imageUrl': imageUrl,
        'tag': tag,
      };
    }
    _refreshState();
  }

  Future<void> deleteBanner(int index) async {
    if (index >= 0 && index < MockDatabase.banners.length) {
      MockDatabase.banners.removeAt(index);
    }
    _refreshState();
  }

  Future<void> reorderBanners(int oldIndex, int newIndex) async {
    if (newIndex > oldIndex) newIndex -= 1;
    final item = MockDatabase.banners.removeAt(oldIndex);
    MockDatabase.banners.insert(newIndex, item);
    _refreshState();
  }

  // --- Coupons ---

  Future<void> addCoupon(String code, double discount, String type, bool isActive, DateTime expiry) async {
    MockDatabase.coupons.add({
      'code': code.toUpperCase(),
      'discount': discount,
      'type': type,
      'isActive': isActive,
      'expiryDate': expiry,
    });
    _refreshState();
  }

  Future<void> editCoupon(String oldCode, String code, double discount, String type, bool isActive, DateTime expiry) async {
    final index = MockDatabase.coupons.indexWhere((c) => c['code'] == oldCode);
    if (index != -1) {
      MockDatabase.coupons[index] = {
        'code': code.toUpperCase(),
        'discount': discount,
        'type': type,
        'isActive': isActive,
        'expiryDate': expiry,
      };
    }
    _refreshState();
  }

  Future<void> deleteCoupon(String code) async {
    MockDatabase.coupons.removeWhere((c) => c['code'] == code);
    _refreshState();
  }

  Future<void> toggleCouponActive(String code) async {
    final index = MockDatabase.coupons.indexWhere((c) => c['code'] == code);
    if (index != -1) {
      final old = MockDatabase.coupons[index];
      old['isActive'] = !old['isActive'];
    }
    _refreshState();
  }

  Future<void> expireCoupon(String code) async {
    final index = MockDatabase.coupons.indexWhere((c) => c['code'] == code);
    if (index != -1) {
      final old = MockDatabase.coupons[index];
      old['expiryDate'] = DateTime.now().subtract(const Duration(days: 1));
      old['isActive'] = false;
    }
    _refreshState();
  }

  // --- Orders ---

  Future<void> updateOrderStatus(String orderId, String status) async {
    final index = MockDatabase.orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final old = MockDatabase.orders[index];
      
      // We need to recreate order since fields are final
      final updatedOrder = OrderModel(
        id: old.id,
        items: old.items,
        subtotal: old.subtotal,
        shipping: old.shipping,
        total: old.total,
        paymentMethod: old.paymentMethod,
        status: status,
        createdAt: old.createdAt,
        address: old.address,
      );
      MockDatabase.orders[index] = updatedOrder;

      MockDatabase.recentActivities.insert(0, {
        'id': 'act_${DateTime.now().millisecondsSinceEpoch}',
        'message': 'Order ${old.id} status updated to "$status"',
        'time': DateTime.now().toString().substring(0, 19),
        'type': 'order',
      });
    }
    _refreshState();
  }

  // --- Customers ---

  Future<void> toggleCustomerBlock(String customerId) async {
    final index = MockDatabase.customers.indexWhere((c) => c['id'] == customerId);
    if (index != -1) {
      final old = MockDatabase.customers[index];
      final newStatus = old['status'] == 'Active' ? 'Blocked' : 'Active';
      old['status'] = newStatus;

      MockDatabase.recentActivities.insert(0, {
        'id': 'act_${DateTime.now().millisecondsSinceEpoch}',
        'message': 'Customer "${old['name']}" was $newStatus',
        'time': DateTime.now().toString().substring(0, 19),
        'type': 'customer',
      });
    }
    _refreshState();
  }

  // --- Reviews Moderation ---

  Future<void> hideReview(String reviewId) async {
    if (MockDatabase.hiddenReviews.contains(reviewId)) {
      MockDatabase.hiddenReviews.remove(reviewId);
    } else {
      MockDatabase.hiddenReviews.add(reviewId);
    }
    _refreshState();
  }

  Future<void> deleteReview(String laptopId, String reviewId) async {
    final list = MockDatabase.laptopReviews[laptopId];
    if (list != null) {
      list.removeWhere((r) => r.id == reviewId);
    }
    _refreshState();
  }

  Future<void> reportReview(String reviewId) async {
    if (MockDatabase.reportedReviews.contains(reviewId)) {
      MockDatabase.reportedReviews.remove(reviewId);
    } else {
      MockDatabase.reportedReviews.add(reviewId);
    }
    _refreshState();
  }

  // --- Settings ---

  Future<void> updatePlatformSettings(double tax, double shipping, List<String> methods) async {
    MockDatabase.platformTaxRate = tax;
    MockDatabase.platformShippingFee = shipping;
    MockDatabase.activePaymentMethods = List<String>.from(methods);
    _refreshState();
  }

  // --- Announcements ---

  Future<void> sendAnnouncement(String title, String message, String audience) async {
    MockDatabase.adminAnnouncements.insert(0, {
      'id': 'ann_${DateTime.now().millisecondsSinceEpoch}',
      'title': title,
      'message': message,
      'audience': audience,
      'time': DateTime.now(),
    });

    // Also dispatch notification to users
    MockDatabase.notifications.insert(0, {
      'id': 'noti_${DateTime.now().millisecondsSinceEpoch}',
      'title': title,
      'message': message,
      'time': DateTime.now(),
      'isRead': false,
    });

    _refreshState();
  }
}

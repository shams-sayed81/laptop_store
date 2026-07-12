import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../features/catalog/domain/entities/laptop.dart';
import '../../../../features/catalog/domain/entities/store.dart';
import '../../../../features/orders/domain/entities/order.dart';
import 'seller_state.dart';

@injectable
class SellerCubit extends Cubit<SellerState> {
  String _currentStoreId = 'store_nexus';

  SellerCubit() : super(SellerInitial());

  void setStoreId(String storeId) {
    _currentStoreId = storeId;
    loadSellerData();
  }

  Future<void> loadSellerData() async {
    emit(SellerLoading());
    await Future.delayed(const Duration(milliseconds: 600));
    _refreshState();
  }

  void _refreshState() {
    try {
      final store = MockDatabase.stores.firstWhere(
        (s) => s.id == _currentStoreId,
        orElse: () => Store(
          id: _currentStoreId,
          name: _currentStoreId.replaceAll('_', ' ').toUpperCase(),
          description: 'No description',
          logoUrl: 'https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?w=200',
          location: 'Remote',
          rating: 5.0,
          reviewsCount: 0,
        ),
      );

      final details = MockDatabase.storeDetails[_currentStoreId] ?? {
        'status': 'Active',
        'email': 'seller@marketplace.com',
        'phone': '+1 (555) 000-0000',
        'workingHours': '09:00 - 18:00',
        'coverUrl': 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=1200',
        'shippingFee': 15.0,
        'taxRate': 0.10,
      };

      // Filter products
      final productsList = MockDatabase.laptops.where((l) => l.storeId == _currentStoreId).toList();

      // Filter orders containing items for this seller
      final storeOrders = <OrderModel>[];
      double totalRevenue = 0.0;
      double todayRevenue = 0.0;
      int pendingOrdersCount = 0;
      int processingOrdersCount = 0;
      int completedOrdersCount = 0;
      int cancelledOrdersCount = 0;

      final now = DateTime.now();

      for (final order in MockDatabase.orders) {
        final hasSellerItem = order.items.any((item) => item.laptop.storeId == _currentStoreId);
        if (hasSellerItem) {
          storeOrders.add(order);

          // Calculate revenue from this seller's items in the order
          double orderSellerSubtotal = 0.0;
          for (final item in order.items) {
            if (item.laptop.storeId == _currentStoreId) {
              orderSellerSubtotal += item.laptop.price * item.quantity;
            }
          }

          if (order.status != 'Cancelled') {
            totalRevenue += orderSellerSubtotal;
            if (order.createdAt.year == now.year &&
                order.createdAt.month == now.month &&
                order.createdAt.day == now.day) {
              todayRevenue += orderSellerSubtotal;
            }
          }

          if (order.status == 'Pending') {
            pendingOrdersCount++;
          } else if (order.status == 'Dispatched') {
            processingOrdersCount++;
          } else if (order.status == 'Delivered') {
            completedOrdersCount++;
          } else if (order.status == 'Cancelled') {
            cancelledOrdersCount++;
          }
        }
      }

      // Count low stock
      final lowStockCount = productsList.where((l) => l.stockCount < 5).length;

      // Filter and flatten reviews
      final List<Map<String, dynamic>> flattenedReviews = [];
      int newReviewsCount = 0;

      MockDatabase.laptopReviews.forEach((laptopId, reviewsList) {
        final laptop = MockDatabase.laptops.firstWhere((l) => l.id == laptopId, orElse: () => productsList.first);
        if (laptop.storeId == _currentStoreId) {
          for (final r in reviewsList) {
            final hasReply = MockDatabase.reviewReplies.containsKey(r.id);
            if (!hasReply) newReviewsCount++;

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
              'reply': MockDatabase.reviewReplies[r.id],
            });
          }
        }
      });

      // Scoped promotions (coupons matching code pattern or general list)
      final storeCoupons = MockDatabase.coupons;

      emit(SellerLoaded(
        storeId: _currentStoreId,
        storeName: store.name,
        logoUrl: store.logoUrl,
        rating: store.rating,
        reviewsCount: store.reviewsCount,
        location: store.location,
        todayRevenue: todayRevenue,
        totalRevenue: totalRevenue,
        pendingOrdersCount: pendingOrdersCount,
        processingOrdersCount: processingOrdersCount,
        completedOrdersCount: completedOrdersCount,
        cancelledOrdersCount: cancelledOrdersCount,
        lowStockProductsCount: lowStockCount,
        newReviewsCount: newReviewsCount,
        products: productsList,
        orders: storeOrders,
        reviews: flattenedReviews,
        promotions: List<Map<String, dynamic>>.from(storeCoupons),
        email: details['email'] ?? '',
        phone: details['phone'] ?? '',
        workingHours: details['workingHours'] ?? '',
        coverUrl: details['coverUrl'] ?? '',
        shippingFee: (details['shippingFee'] as num?)?.toDouble() ?? 0.0,
        taxRate: (details['taxRate'] as num?)?.toDouble() ?? 0.0,
      ));
    } catch (e) {
      emit(SellerError('Failed to load seller data: ${e.toString()}'));
    }
  }

  // --- Product CRUD ---

  Future<void> addProduct({
    required String name,
    required String brand,
    required String category,
    required double price,
    required int stock,
    required String imageUrl,
    required Map<String, String> specs,
  }) async {
    final id = 'laptop_${_currentStoreId}_${DateTime.now().millisecondsSinceEpoch}';
    final newLaptop = Laptop(
      id: id,
      name: name,
      brand: brand,
      category: category,
      description: 'Premium laptop featuring specs: ${specs.values.join(", ")}.',
      price: price,
      imageUrl: imageUrl.isNotEmpty ? imageUrl : 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800',
      images: [imageUrl.isNotEmpty ? imageUrl : 'https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800'],
      rating: 5.0,
      reviewsCount: 0,
      specs: specs,
      storeId: _currentStoreId,
      storeName: state is SellerLoaded ? (state as SellerLoaded).storeName : 'Nexus Tech',
      isAvailable: stock > 0,
      stockCount: stock,
    );

    MockDatabase.laptops.insert(0, newLaptop);
    
    MockDatabase.recentActivities.insert(0, {
      'id': 'act_${DateTime.now().millisecondsSinceEpoch}',
      'message': 'Store "${newLaptop.storeName}" added new laptop "${newLaptop.name}"',
      'time': DateTime.now().toString().substring(0, 19),
      'type': 'product',
    });

    _refreshState();
  }

  Future<void> editProduct({
    required String id,
    required String name,
    required String brand,
    required String category,
    required double price,
    required int stock,
    required String imageUrl,
    required Map<String, String> specs,
  }) async {
    final index = MockDatabase.laptops.indexWhere((l) => l.id == id);
    if (index != -1) {
      final old = MockDatabase.laptops[index];
      MockDatabase.laptops[index] = Laptop(
        id: id,
        name: name,
        brand: brand,
        category: category,
        description: old.description,
        price: price,
        imageUrl: imageUrl.isNotEmpty ? imageUrl : old.imageUrl,
        rating: old.rating,
        reviewsCount: old.reviewsCount,
        specs: specs,
        storeId: _currentStoreId,
        storeName: old.storeName,
        isAvailable: stock > 0,
        stockCount: stock,
        images: old.images,
        gallery: old.gallery,
        richDescription: old.richDescription,
      );
    }
    _refreshState();
  }

  Future<void> deleteProduct(String id) async {
    MockDatabase.laptops.removeWhere((l) => l.id == id);
    _refreshState();
  }

  Future<void> updateStock(String id, int stock) async {
    final index = MockDatabase.laptops.indexWhere((l) => l.id == id);
    if (index != -1) {
      final old = MockDatabase.laptops[index];
      MockDatabase.laptops[index] = old.copyWith(
        stockCount: stock,
        isAvailable: stock > 0,
      );
    }
    _refreshState();
  }

  // --- Order Operations ---

  Future<void> acceptOrder(String orderId) async {
    _updateOrderStatus(orderId, 'Dispatched');
  }

  Future<void> rejectOrder(String orderId) async {
    _updateOrderStatus(orderId, 'Cancelled');
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    _updateOrderStatus(orderId, status);
  }

  void _updateOrderStatus(String orderId, String status) {
    final index = MockDatabase.orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      final old = MockDatabase.orders[index];
      MockDatabase.orders[index] = OrderModel(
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
    }
    _refreshState();
  }

  // --- Reviews ---

  Future<void> replyToReview(String reviewId, String reply) async {
    MockDatabase.reviewReplies[reviewId] = reply;
    _refreshState();
  }

  // --- Store Settings ---

  Future<void> updateStoreSettings({
    required String email,
    required String phone,
    required String workingHours,
    required String coverUrl,
    required double shippingFee,
  }) async {
    final details = MockDatabase.storeDetails[_currentStoreId];
    if (details != null) {
      details['email'] = email;
      details['phone'] = phone;
      details['workingHours'] = workingHours;
      details['coverUrl'] = coverUrl;
      details['shippingFee'] = shippingFee;
    }
    _refreshState();
  }

  // --- Promotions ---

  Future<void> addPromotion(String code, double discount, String type, DateTime expiry) async {
    MockDatabase.coupons.add({
      'code': code.toUpperCase(),
      'discount': discount,
      'type': type,
      'isActive': true,
      'expiryDate': expiry,
    });
    _refreshState();
  }
}

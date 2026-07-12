import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/mock/mock_database.dart';
import 'package:laptop_store/features/cart_wishlist/domain/entities/cart_item.dart';
import '../../domain/entities/order.dart';
import 'order_state.dart';

@injectable
class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderInitial());

  Future<void> placeOrder({
    required List<CartItem> items,
    required double subtotal,
    required double shipping,
    required double discount,
    required double total,
    required String paymentMethod,
    required String address,
  }) async {
    emit(OrderLoading());
    
    // Simulate payment transaction delay
    await Future.delayed(const Duration(milliseconds: 1500));

    try {
      if (items.isEmpty) {
        emit(const OrderError('Cannot place an order with an empty cart.'));
        return;
      }

      final newOrder = OrderModel(
        id: 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
        items: items,
        subtotal: subtotal,
        shipping: shipping,
        total: total,
        paymentMethod: paymentMethod,
        status: 'Pending',
        createdAt: DateTime.now(),
        address: address,
      );

      // Add to database
      MockDatabase.orders.insert(0, newOrder);
      
      // Inject transaction alert to notification system
      MockDatabase.notifications.insert(0, {
        'id': 'noti_${DateTime.now().millisecondsSinceEpoch}',
        'title': 'Order Placed!',
        'message': 'Your order ${newOrder.id} has been received and is being processed.',
        'time': DateTime.now(),
        'isRead': false,
      });

      emit(OrderSuccess(newOrder));
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }

  Future<void> loadOrderHistory() async {
    emit(OrderLoading());
    await Future.delayed(const Duration(milliseconds: 600));
    emit(OrderHistoryLoaded(List<OrderModel>.from(MockDatabase.orders)));
  }
}

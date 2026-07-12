import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:laptop_store/core/mock/mock_database.dart';
import 'package:laptop_store/features/catalog/domain/entities/laptop.dart';
import '../../domain/entities/cart_item.dart';
import 'cart_state.dart';

@injectable
class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState.initial()) {
    loadCart();
  }

  void loadCart() {
    emit(state.copyWith(isLoading: true));
    final items = List<CartItem>.from(MockDatabase.cartItems);
    _recalculate(items, state.activeCoupon);
  }

  void addToCart(Laptop laptop) {
    final items = List<CartItem>.from(MockDatabase.cartItems);
    final index = items.indexWhere((item) => item.laptop.id == laptop.id);

    if (index >= 0) {
      items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
    } else {
      final newItem = CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(), // Generate clean unique ID
        laptop: laptop,
        quantity: 1,
      );
      items.add(newItem);
    }

    MockDatabase.cartItems.clear();
    MockDatabase.cartItems.addAll(items);
    _recalculate(items, state.activeCoupon);
  }

  void removeFromCart(String id) {
    final items = List<CartItem>.from(MockDatabase.cartItems);
    items.removeWhere((item) => item.id == id);

    MockDatabase.cartItems.clear();
    MockDatabase.cartItems.addAll(items);
    _recalculate(items, state.activeCoupon);
  }

  void changeQuantity(String id, int quantity) {
    if (quantity < 1) return;

    final items = List<CartItem>.from(MockDatabase.cartItems);
    final index = items.indexWhere((item) => item.id == id);

    if (index >= 0) {
      items[index] = items[index].copyWith(quantity: quantity);
    }

    MockDatabase.cartItems.clear();
    MockDatabase.cartItems.addAll(items);
    _recalculate(items, state.activeCoupon);
  }

  void applyCoupon(String code) {
    if (code.toLowerCase() == 'voltluxe20') {
      _recalculate(MockDatabase.cartItems, 'VOLTLUXE20');
    } else {
      _recalculate(MockDatabase.cartItems, null);
    }
  }

  void clearCart() {
    MockDatabase.cartItems.clear();
    _recalculate([], null);
  }

  void _recalculate(List<CartItem> items, String? coupon) {
    double subtotal = 0.0;
    for (var item in items) {
      subtotal += item.totalPrice;
    }

    double discount = 0.0;
    if (coupon == 'VOLTLUXE20') {
      discount = subtotal * 0.20; // 20% discount
    }

    // Flat shipping fee if cart not empty, free shipping if subtotal > $2500
    double shipping = 0.0;
    if (items.isNotEmpty) {
      shipping = subtotal > 2500 ? 0.0 : 25.0;
    }

    double total = (subtotal - discount) + shipping;
    if (total < 0) total = 0.0;

    emit(CartState(
      items: items,
      subtotal: subtotal,
      shipping: shipping,
      discount: discount,
      total: total,
      activeCoupon: coupon,
      isLoading: false,
    ));
  }
}

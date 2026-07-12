import 'package:equatable/equatable.dart';
import '../../domain/entities/cart_item.dart';

class CartState extends Equatable {
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final double discount;
  final double total;
  final String? activeCoupon;
  final bool isLoading;

  const CartState({
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.discount,
    required this.total,
    this.activeCoupon,
    required this.isLoading,
  });

  factory CartState.initial() {
    return const CartState(
      items: [],
      subtotal: 0.0,
      shipping: 0.0,
      discount: 0.0,
      total: 0.0,
      activeCoupon: null,
      isLoading: false,
    );
  }

  CartState copyWith({
    List<CartItem>? items,
    double? subtotal,
    double? shipping,
    double? discount,
    double? total,
    String? Function()? activeCoupon,
    bool? isLoading,
  }) {
    return CartState(
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      shipping: shipping ?? this.shipping,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      activeCoupon: activeCoupon != null ? activeCoupon() : this.activeCoupon,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [items, subtotal, shipping, discount, total, activeCoupon, isLoading];
}

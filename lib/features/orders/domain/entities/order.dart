import 'package:equatable/equatable.dart';
import 'package:laptop_store/features/cart_wishlist/domain/entities/cart_item.dart';

class OrderModel extends Equatable {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double shipping;
  final double total;
  final String paymentMethod;
  final String status; // 'Pending', 'Dispatched', 'Delivered'
  final DateTime createdAt;
  final String address;

  const OrderModel({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.total,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
    required this.address,
  });

  @override
  List<Object?> get props => [id, items, subtotal, shipping, total, paymentMethod, status, createdAt, address];
}

import 'package:equatable/equatable.dart';
import 'package:laptop_store/features/catalog/domain/entities/laptop.dart';

class CartItem extends Equatable {
  final String id;
  final Laptop laptop;
  final int quantity;

  const CartItem({
    required this.id,
    required this.laptop,
    required this.quantity,
  });

  double get totalPrice => laptop.price * quantity;

  CartItem copyWith({
    String? id,
    Laptop? laptop,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      laptop: laptop ?? this.laptop,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object?> get props => [id, laptop, quantity];
}

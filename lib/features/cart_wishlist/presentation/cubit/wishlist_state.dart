import 'package:equatable/equatable.dart';
import 'package:laptop_store/features/catalog/domain/entities/laptop.dart';

class WishlistState extends Equatable {
  final List<Laptop> items;
  final bool isLoading;

  const WishlistState({required this.items, required this.isLoading});

  factory WishlistState.initial() => const WishlistState(items: [], isLoading: false);

  @override
  List<Object?> get props => [items, isLoading];
}

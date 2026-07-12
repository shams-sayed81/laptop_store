import 'package:equatable/equatable.dart';
import '../../domain/entities/laptop.dart';

abstract class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object?> get props => [];
}

class ProductDetailsInitial extends ProductDetailsState {}

class ProductDetailsLoading extends ProductDetailsState {}

class ProductDetailsLoaded extends ProductDetailsState {
  final Laptop laptop;
  final List<Laptop> relatedLaptops;

  const ProductDetailsLoaded({
    required this.laptop,
    required this.relatedLaptops,
  });

  @override
  List<Object?> get props => [laptop, relatedLaptops];
}

class ProductDetailsError extends ProductDetailsState {
  final String message;
  const ProductDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

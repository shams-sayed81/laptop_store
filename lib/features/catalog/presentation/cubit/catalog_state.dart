import 'package:equatable/equatable.dart';
import '../../domain/entities/brand.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/laptop.dart';
import '../../domain/entities/store.dart';

abstract class CatalogState extends Equatable {
  const CatalogState();

  @override
  List<Object?> get props => [];
}

class CatalogInitial extends CatalogState {}

class CatalogLoading extends CatalogState {}

class CatalogLoaded extends CatalogState {
  final List<Map<String, String>> banners;
  final List<Category> categories;
  final List<Brand> brands;
  final List<Store> stores;
  final List<Laptop> hotDeals;
  final List<Laptop> recommendedLaptops;

  const CatalogLoaded({
    required this.banners,
    required this.categories,
    required this.brands,
    required this.stores,
    required this.hotDeals,
    required this.recommendedLaptops,
  });

  @override
  List<Object?> get props => [banners, categories, brands, stores, hotDeals, recommendedLaptops];
}

class CatalogError extends CatalogState {
  final String message;
  const CatalogError(this.message);

  @override
  List<Object?> get props => [message];
}

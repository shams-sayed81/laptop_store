import 'package:equatable/equatable.dart';
import '../../domain/entities/laptop.dart';

class SearchState extends Equatable {
  final List<Laptop> results;
  final String query;
  final String? selectedCategory;
  final String? selectedBrand;
  final String? selectedStoreId;
  final double minPrice;
  final double maxPrice;
  final String sortBy; // 'price_asc', 'price_desc', 'rating'
  final bool isLoading;

  const SearchState({
    required this.results,
    required this.query,
    this.selectedCategory,
    this.selectedBrand,
    this.selectedStoreId,
    required this.minPrice,
    required this.maxPrice,
    required this.sortBy,
    required this.isLoading,
  });

  factory SearchState.initial() {
    return const SearchState(
      results: [],
      query: '',
      selectedCategory: null,
      selectedBrand: null,
      selectedStoreId: null,
      minPrice: 0.0,
      maxPrice: 5000.0,
      sortBy: 'rating',
      isLoading: false,
    );
  }

  SearchState copyWith({
    List<Laptop>? results,
    String? query,
    String? Function()? selectedCategory,
    String? Function()? selectedBrand,
    String? Function()? selectedStoreId,
    double? minPrice,
    double? maxPrice,
    String? sortBy,
    bool? isLoading,
  }) {
    return SearchState(
      results: results ?? this.results,
      query: query ?? this.query,
      selectedCategory: selectedCategory != null ? selectedCategory() : this.selectedCategory,
      selectedBrand: selectedBrand != null ? selectedBrand() : this.selectedBrand,
      selectedStoreId: selectedStoreId != null ? selectedStoreId() : this.selectedStoreId,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      sortBy: sortBy ?? this.sortBy,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [
        results,
        query,
        selectedCategory,
        selectedBrand,
        selectedStoreId,
        minPrice,
        maxPrice,
        sortBy,
        isLoading,
      ];
}

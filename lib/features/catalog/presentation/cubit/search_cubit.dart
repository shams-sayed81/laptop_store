import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:laptop_store/core/mock/mock_database.dart';
import 'search_state.dart';

@injectable
class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchState.initial()) {
    executeSearch(); // Load initial full list
  }

  void updateQuery(String query) {
    emit(state.copyWith(query: query));
    executeSearch();
  }

  void selectCategory(String? categoryName) {
    emit(state.copyWith(selectedCategory: () => categoryName));
    executeSearch();
  }

  void selectBrand(String? brandName) {
    emit(state.copyWith(selectedBrand: () => brandName));
    executeSearch();
  }

  void selectStore(String? storeId) {
    emit(state.copyWith(selectedStoreId: () => storeId));
    executeSearch();
  }

  void updatePriceRange(double min, double max) {
    emit(state.copyWith(minPrice: min, maxPrice: max));
    executeSearch();
  }

  void updateSort(String sortBy) {
    emit(state.copyWith(sortBy: sortBy));
    executeSearch();
  }

  void clearFilters() {
    emit(SearchState.initial());
    executeSearch();
  }

  Future<void> executeSearch() async {
    emit(state.copyWith(isLoading: true));
    
    // Simulate short UI transition delay
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      var filtered = MockDatabase.laptops.where((laptop) {
        // Query match (case insensitive)
        if (state.query.isNotEmpty) {
          final queryLower = state.query.toLowerCase();
          final matchesName = laptop.name.toLowerCase().contains(queryLower);
          final matchesBrand = laptop.brand.toLowerCase().contains(queryLower);
          final matchesDesc = laptop.description.toLowerCase().contains(queryLower);
          if (!matchesName && !matchesBrand && !matchesDesc) {
            return false;
          }
        }

        // Category filter
        if (state.selectedCategory != null && laptop.category != state.selectedCategory) {
          return false;
        }

        // Brand filter
        if (state.selectedBrand != null && laptop.brand != state.selectedBrand) {
          return false;
        }

        // Store filter
        if (state.selectedStoreId != null && laptop.storeId != state.selectedStoreId) {
          return false;
        }

        // Price filter
        if (laptop.price < state.minPrice || laptop.price > state.maxPrice) {
          return false;
        }

        return true;
      }).toList();

      // Apply sorting
      if (state.sortBy == 'price_asc') {
        filtered.sort((a, b) => a.price.compareTo(b.price));
      } else if (state.sortBy == 'price_desc') {
        filtered.sort((a, b) => b.price.compareTo(a.price));
      } else if (state.sortBy == 'rating') {
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
      }

      emit(state.copyWith(results: filtered, isLoading: false));
    } catch (e) {
      emit(state.copyWith(results: [], isLoading: false));
    }
  }
}

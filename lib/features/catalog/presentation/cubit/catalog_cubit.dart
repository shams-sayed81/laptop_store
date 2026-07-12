import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:laptop_store/core/mock/mock_database.dart';
import 'catalog_state.dart';

@injectable
class CatalogCubit extends Cubit<CatalogState> {
  CatalogCubit() : super(CatalogInitial());

  Future<void> loadCatalog() async {
    emit(CatalogLoading());
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate networking delay

    try {
      final hot = MockDatabase.laptops.where((item) => item.isHotDeal).toList();
      final recommended = MockDatabase.laptops.where((item) => !item.isHotDeal).toList();

      emit(CatalogLoaded(
        banners: MockDatabase.banners,
        categories: MockDatabase.categories,
        brands: MockDatabase.brands,
        stores: MockDatabase.stores,
        hotDeals: hot,
        recommendedLaptops: recommended,
      ));
    } catch (e) {
      emit(CatalogError(e.toString()));
    }
  }
}

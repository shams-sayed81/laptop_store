import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:laptop_store/core/mock/mock_database.dart';
import 'product_details_state.dart';

@injectable
class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(ProductDetailsInitial());

  Future<void> loadProductDetails(String laptopId) async {
    emit(ProductDetailsLoading());
    await Future.delayed(const Duration(milliseconds: 600));

    try {
      final laptop = MockDatabase.laptops.firstWhere(
        (item) => item.id == laptopId,
        orElse: () => throw Exception('Product not found'),
      );

      final related = MockDatabase.laptops
          .where((item) => (item.brand == laptop.brand || item.category == laptop.category) && item.id != laptopId)
          .toList();

      emit(ProductDetailsLoaded(
        laptop: laptop,
        relatedLaptops: related,
      ));
    } catch (e) {
      emit(ProductDetailsError(e.toString()));
    }
  }
}

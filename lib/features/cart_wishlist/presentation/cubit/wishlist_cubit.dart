import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:laptop_store/core/mock/mock_database.dart';
import 'package:laptop_store/features/catalog/domain/entities/laptop.dart';
import 'wishlist_state.dart';

@injectable
class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(WishlistState.initial()) {
    loadWishlist();
  }

  void loadWishlist() {
    emit(const WishlistState(items: [], isLoading: true));

    final favs = MockDatabase.laptops
        .where((laptop) => MockDatabase.wishlistIds.contains(laptop.id))
        .toList();

    emit(WishlistState(items: favs, isLoading: false));
  }

  void toggleWishlist(Laptop laptop) {
    if (MockDatabase.wishlistIds.contains(laptop.id)) {
      MockDatabase.wishlistIds.remove(laptop.id);
    } else {
      MockDatabase.wishlistIds.add(laptop.id);
    }
    loadWishlist();
  }

  bool isFavorite(String laptopId) {
    return MockDatabase.wishlistIds.contains(laptopId);
  }
}

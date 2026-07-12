import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:laptop_store/core/mock/mock_database.dart';
import '../../domain/entities/laptop.dart';
import 'compare_state.dart';

@injectable
class CompareCubit extends Cubit<CompareState> {
  CompareCubit() : super(const CompareState([]));

  void toggleCompare(Laptop laptop) {
    final currentList = List<Laptop>.from(state.items);
    final exists = currentList.any((item) => item.id == laptop.id);

    if (exists) {
      currentList.removeWhere((item) => item.id == laptop.id);
      MockDatabase.compareIds.remove(laptop.id);
    } else {
      if (currentList.length >= 3) {
        // Enforce max limit of 3 laptops
        return;
      }
      currentList.add(laptop);
      MockDatabase.compareIds.add(laptop.id);
    }
    emit(CompareState(currentList));
  }

  void removeFromCompare(String laptopId) {
    final currentList = List<Laptop>.from(state.items);
    currentList.removeWhere((item) => item.id == laptopId);
    MockDatabase.compareIds.remove(laptopId);
    emit(CompareState(currentList));
  }

  void clearCompare() {
    MockDatabase.compareIds.clear();
    emit(const CompareState([]));
  }

  bool isCompared(String id) {
    return state.items.any((item) => item.id == id);
  }
}

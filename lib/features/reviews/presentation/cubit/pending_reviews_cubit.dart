import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/review_repository.dart';
import 'pending_reviews_state.dart';

@injectable
class PendingReviewsCubit extends Cubit<PendingReviewsState> {
  final ReviewRepository _repository;

  PendingReviewsCubit(this._repository) : super(PendingReviewsInitial());

  Future<void> loadPendingReviews() async {
    emit(PendingReviewsLoading());
    try {
      final items = await _repository.getPendingReviews();
      emit(PendingReviewsLoaded(items));
    } catch (e) {
      emit(PendingReviewsError(e.toString()));
    }
  }

  /// Called after a successful review submission to refresh the list.
  Future<void> refresh() => loadPendingReviews();
}

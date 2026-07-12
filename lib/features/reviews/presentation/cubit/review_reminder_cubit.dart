import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/review_repository.dart';
import 'review_reminder_state.dart';

/// Manages the one-per-session review reminder logic.
/// Once the reminder has been shown or dismissed, it will NOT appear again
/// until the next cold start of the application.
@injectable
class ReviewReminderCubit extends Cubit<ReviewReminderState> {
  final ReviewRepository _repository;
  bool _shownThisSession = false;

  ReviewReminderCubit(this._repository) : super(ReviewReminderIdle());

  /// Called from HomePage.initState().
  /// Checks for pending reviews and, if found and not yet shown this session,
  /// emits [ReviewReminderReady] to trigger the bottom sheet.
  Future<void> checkAndMaybeShowReminder() async {
    if (_shownThisSession) return;
    try {
      final items = await _repository.getPendingReviews();
      if (items.isNotEmpty) {
        _shownThisSession = true;
        emit(ReviewReminderReady(items));
      }
    } catch (_) {
      // Silently ignore — reminder is non-critical UX
    }
  }

  void markShown() {
    _shownThisSession = true;
    emit(ReviewReminderShown());
  }

  void dismiss() {
    emit(ReviewReminderDismissed());
  }
}

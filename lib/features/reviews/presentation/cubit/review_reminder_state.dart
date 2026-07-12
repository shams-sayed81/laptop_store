import 'package:equatable/equatable.dart';
import '../../domain/entities/pending_review.dart';

abstract class ReviewReminderState extends Equatable {
  const ReviewReminderState();
  @override
  List<Object?> get props => [];
}

class ReviewReminderIdle extends ReviewReminderState {}

class ReviewReminderReady extends ReviewReminderState {
  final List<PendingReview> pendingItems;
  const ReviewReminderReady(this.pendingItems);
  @override
  List<Object?> get props => [pendingItems];
}

class ReviewReminderShown extends ReviewReminderState {}
class ReviewReminderDismissed extends ReviewReminderState {}

import 'package:equatable/equatable.dart';
import '../../domain/entities/pending_review.dart';

abstract class PendingReviewsState extends Equatable {
  const PendingReviewsState();
  @override
  List<Object?> get props => [];
}

class PendingReviewsInitial extends PendingReviewsState {}
class PendingReviewsLoading extends PendingReviewsState {}

class PendingReviewsLoaded extends PendingReviewsState {
  final List<PendingReview> items;
  const PendingReviewsLoaded(this.items);
  @override
  List<Object?> get props => [items];
}

class PendingReviewsError extends PendingReviewsState {
  final String message;
  const PendingReviewsError(this.message);
  @override
  List<Object?> get props => [message];
}

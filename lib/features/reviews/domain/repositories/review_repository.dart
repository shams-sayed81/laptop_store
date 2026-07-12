import '../entities/pending_review.dart';
import '../entities/user_review.dart';
import '../entities/review_params.dart';

/// Abstract repository interface for the Reviews feature.
/// All methods are designed to map directly to backend API endpoints.
/// Swap [ReviewRepositoryImpl] with an HTTP implementation without
/// touching domain or presentation layers.
abstract class ReviewRepository {
  /// GET /api/reviews/pending
  /// Returns all delivered order items the user has not yet reviewed.
  Future<List<PendingReview>> getPendingReviews();

  /// GET /api/reviews/user
  /// Returns all reviews ever submitted by the current user.
  Future<List<UserReview>> getUserReviews();

  /// POST /api/reviews
  /// Submits a new review. Throws on validation failure or network error.
  Future<UserReview> submitReview(SubmitReviewParams params);

  /// PATCH /api/reviews/:reviewId
  /// Edits an existing review. Throws if reviewId not found.
  Future<UserReview> editReview(EditReviewParams params);

  /// DELETE /api/reviews/:reviewId
  /// Permanently deletes a review.
  Future<void> deleteReview(String reviewId);
}

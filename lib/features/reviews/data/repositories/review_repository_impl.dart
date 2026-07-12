import 'package:injectable/injectable.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../../features/catalog/domain/entities/review.dart';
import '../../domain/entities/pending_review.dart';
import '../../domain/entities/review_params.dart';
import '../../domain/entities/user_review.dart';
import '../../domain/repositories/review_repository.dart';

/// Mock implementation of [ReviewRepository].
/// Uses in-memory [MockDatabase] as the data source.
/// Replace the body of each method with HTTP client calls to connect to a real backend.
@LazySingleton(as: ReviewRepository)
class ReviewRepositoryImpl implements ReviewRepository {
  @override
  Future<List<PendingReview>> getPendingReviews() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final pending = <PendingReview>[];
    for (final order in MockDatabase.orders) {
      if (order.status == 'Delivered') {
        for (final item in order.items) {
          final key = '${order.id}:${item.id}';
          if (!MockDatabase.reviewedOrderItems.contains(key)) {
            pending.add(PendingReview(
              orderId: order.id,
              itemId: item.id,
              laptopId: item.laptop.id,
              laptopName: item.laptop.name,
              laptopImageUrl: item.laptop.imageUrl,
              brand: item.laptop.brand,
              orderDate: order.createdAt,
            ));
          }
        }
      }
    }
    return pending;
  }

  @override
  Future<List<UserReview>> getUserReviews() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List<UserReview>.from(MockDatabase.userReviews);
  }

  @override
  Future<UserReview> submitReview(SubmitReviewParams params) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final review = UserReview(
      id: 'urev_${DateTime.now().millisecondsSinceEpoch}',
      orderId: params.orderId,
      itemId: params.itemId,
      laptopId: params.laptopId,
      laptopName: params.laptopName,
      laptopImageUrl: params.laptopImageUrl,
      rating: params.rating,
      title: params.title,
      content: params.content,
      imageUrls: params.imageUrls,
      isAnonymous: params.isAnonymous,
      status: ReviewEditStatus.reviewed,
      createdAt: DateTime.now(),
    );

    // Persist in-memory
    MockDatabase.userReviews.insert(0, review);
    MockDatabase.reviewedOrderItems.add('${params.orderId}:${params.itemId}');

    // Push into product page reviews
    final userName =
        params.isAnonymous ? 'Anonymous User' : MockDatabase.currentUser.name;
    final productReview = Review(
      id: review.id,
      userName: userName,
      userAvatarUrl: MockDatabase.currentUser.avatarUrl,
      rating: params.rating,
      content: params.content,
      createdAt: review.createdAt,
      imageUrls: params.imageUrls,
      isVerified: true,
      helpfulCount: 0,
    );
    MockDatabase.laptopReviews[params.laptopId] ??= [];
    MockDatabase.laptopReviews[params.laptopId]!.insert(0, productReview);

    // Award loyalty points
    MockDatabase.loyaltyPoints += 50;
    MockDatabase.pointsHistory.insert(0, {
      'activity': 'Review submitted for ${params.laptopName}',
      'points': 50,
      'date': DateTime.now(),
      'isEarned': true,
    });

    return review;
  }

  @override
  Future<UserReview> editReview(EditReviewParams params) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final index =
        MockDatabase.userReviews.indexWhere((r) => r.id == params.reviewId);
    if (index < 0) throw Exception('Review not found');
    final updated = MockDatabase.userReviews[index].copyWith(
      rating: params.rating,
      title: params.title,
      content: params.content,
      imageUrls: params.imageUrls,
      isAnonymous: params.isAnonymous,
      status: ReviewEditStatus.reviewEdited,
      updatedAt: DateTime.now(),
    );
    MockDatabase.userReviews[index] = updated;
    return updated;
  }

  @override
  Future<void> deleteReview(String reviewId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final review = MockDatabase.userReviews.firstWhere(
      (r) => r.id == reviewId,
      orElse: () => throw Exception('Review not found'),
    );
    MockDatabase.userReviews.removeWhere((r) => r.id == reviewId);
    MockDatabase.reviewedOrderItems.remove('${review.orderId}:${review.itemId}');
  }
}

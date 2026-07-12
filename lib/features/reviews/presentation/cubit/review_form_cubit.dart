import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/review_params.dart';
import '../../domain/entities/user_review.dart';
import '../../domain/repositories/review_repository.dart';
import 'review_form_state.dart';

@injectable
class ReviewFormCubit extends Cubit<ReviewFormState> {
  final ReviewRepository _repository;

  ReviewFormCubit(this._repository) : super(const ReviewFormInitial());

  void setRating(double rating) => emit(_editing().copyWithField(rating: rating));
  void setTitle(String title) => emit(_editing().copyWithField(title: title));
  void setContent(String content) => emit(_editing().copyWithField(content: content));
  void toggleAnonymous() => emit(_editing().copyWithField(isAnonymous: !state.isAnonymous));

  void addImage(String imageUrl) {
    final updated = List<String>.from(state.imageUrls)..add(imageUrl);
    emit(_editing().copyWithField(imageUrls: updated));
  }

  void removeImage(int index) {
    final updated = List<String>.from(state.imageUrls)..removeAt(index);
    emit(_editing().copyWithField(imageUrls: updated));
  }

  /// Pre-populate the form when editing an existing review.
  void loadForEdit(UserReview review) {
    emit(ReviewFormEditing(
      rating: review.rating,
      title: review.title ?? '',
      content: review.content,
      imageUrls: List<String>.from(review.imageUrls),
      isAnonymous: review.isAnonymous,
    ));
  }

  Future<void> submit({
    required String orderId,
    required String itemId,
    required String laptopId,
    required String laptopName,
    required String laptopImageUrl,
  }) async {
    final current = _editing();

    if (current.rating == 0) {
      emit(ReviewFormError(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        message: 'Please select a star rating before submitting.',
        validationError: ReviewFormValidationError.noRating,
      ));
      return;
    }
    if (current.content.trim().isEmpty) {
      emit(ReviewFormError(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        message: 'Please write a review description.',
        validationError: ReviewFormValidationError.noContent,
      ));
      return;
    }

    emit(ReviewFormSubmitting(
      rating: current.rating, title: current.title, content: current.content,
      imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
    ));

    try {
      final submitted = await _repository.submitReview(SubmitReviewParams(
        orderId: orderId, itemId: itemId,
        laptopId: laptopId, laptopName: laptopName, laptopImageUrl: laptopImageUrl,
        rating: current.rating,
        title: current.title.isEmpty ? null : current.title,
        content: current.content.trim(),
        imageUrls: current.imageUrls,
        isAnonymous: current.isAnonymous,
      ));
      emit(ReviewFormSuccess(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        submittedReview: submitted, pointsAwarded: 50,
      ));
    } catch (e) {
      emit(ReviewFormError(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        message: e.toString(),
      ));
    }
  }

  Future<void> submitEdit(String reviewId) async {
    final current = _editing();

    if (current.rating == 0) {
      emit(ReviewFormError(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        message: 'Please select a star rating.',
        validationError: ReviewFormValidationError.noRating,
      ));
      return;
    }
    if (current.content.trim().isEmpty) {
      emit(ReviewFormError(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        message: 'Review description cannot be empty.',
        validationError: ReviewFormValidationError.noContent,
      ));
      return;
    }

    emit(ReviewFormSubmitting(
      rating: current.rating, title: current.title, content: current.content,
      imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
    ));

    try {
      final updated = await _repository.editReview(EditReviewParams(
        reviewId: reviewId,
        rating: current.rating,
        title: current.title.isEmpty ? null : current.title,
        content: current.content.trim(),
        imageUrls: current.imageUrls,
        isAnonymous: current.isAnonymous,
      ));
      emit(ReviewFormEditSuccess(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        updatedReview: updated,
      ));
    } catch (e) {
      emit(ReviewFormError(
        rating: current.rating, title: current.title, content: current.content,
        imageUrls: current.imageUrls, isAnonymous: current.isAnonymous,
        message: e.toString(),
      ));
    }
  }

  ReviewFormEditing _editing() {
    final s = state;
    if (s is ReviewFormEditing) return s;
    return ReviewFormEditing(
      rating: s.rating, title: s.title, content: s.content,
      imageUrls: s.imageUrls, isAnonymous: s.isAnonymous,
    );
  }
}

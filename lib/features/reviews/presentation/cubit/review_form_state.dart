import 'package:equatable/equatable.dart';
import '../../domain/entities/user_review.dart';

enum ReviewFormValidationError { noRating, noContent }

abstract class ReviewFormState extends Equatable {
  final double rating;
  final String title;
  final String content;
  final List<String> imageUrls;
  final bool isAnonymous;

  const ReviewFormState({
    this.rating = 0,
    this.title = '',
    this.content = '',
    this.imageUrls = const [],
    this.isAnonymous = false,
  });

  @override
  List<Object?> get props => [rating, title, content, imageUrls, isAnonymous];
}

class ReviewFormInitial extends ReviewFormState {
  const ReviewFormInitial() : super();
}

class ReviewFormEditing extends ReviewFormState {
  const ReviewFormEditing({
    super.rating,
    super.title,
    super.content,
    super.imageUrls,
    super.isAnonymous,
  });

  ReviewFormEditing copyWithField({
    double? rating,
    String? title,
    String? content,
    List<String>? imageUrls,
    bool? isAnonymous,
  }) {
    return ReviewFormEditing(
      rating: rating ?? this.rating,
      title: title ?? this.title,
      content: content ?? this.content,
      imageUrls: imageUrls ?? this.imageUrls,
      isAnonymous: isAnonymous ?? this.isAnonymous,
    );
  }
}

class ReviewFormSubmitting extends ReviewFormState {
  const ReviewFormSubmitting({
    super.rating,
    super.title,
    super.content,
    super.imageUrls,
    super.isAnonymous,
  });
}

class ReviewFormSuccess extends ReviewFormState {
  final UserReview submittedReview;
  final int pointsAwarded;
  const ReviewFormSuccess({
    super.rating,
    super.title,
    super.content,
    super.imageUrls,
    super.isAnonymous,
    required this.submittedReview,
    this.pointsAwarded = 50,
  });
  @override
  List<Object?> get props => [...super.props, submittedReview, pointsAwarded];
}

class ReviewFormError extends ReviewFormState {
  final String message;
  final ReviewFormValidationError? validationError;
  const ReviewFormError({
    super.rating,
    super.title,
    super.content,
    super.imageUrls,
    super.isAnonymous,
    required this.message,
    this.validationError,
  });
  @override
  List<Object?> get props => [...super.props, message, validationError];
}

class ReviewFormEditSuccess extends ReviewFormState {
  final UserReview updatedReview;
  const ReviewFormEditSuccess({
    super.rating,
    super.title,
    super.content,
    super.imageUrls,
    super.isAnonymous,
    required this.updatedReview,
  });
  @override
  List<Object?> get props => [...super.props, updatedReview];
}

class SubmitReviewParams {
  final String orderId;
  final String itemId;
  final String laptopId;
  final String laptopName;
  final String laptopImageUrl;
  final double rating;
  final String? title;
  final String content;
  final List<String> imageUrls;
  final bool isAnonymous;

  const SubmitReviewParams({
    required this.orderId,
    required this.itemId,
    required this.laptopId,
    required this.laptopName,
    required this.laptopImageUrl,
    required this.rating,
    this.title,
    required this.content,
    this.imageUrls = const [],
    this.isAnonymous = false,
  });
}

class EditReviewParams {
  final String reviewId;
  final double rating;
  final String? title;
  final String content;
  final List<String> imageUrls;
  final bool isAnonymous;

  const EditReviewParams({
    required this.reviewId,
    required this.rating,
    this.title,
    required this.content,
    this.imageUrls = const [],
    this.isAnonymous = false,
  });
}

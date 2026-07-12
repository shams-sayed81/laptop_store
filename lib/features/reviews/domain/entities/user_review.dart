import 'package:equatable/equatable.dart';

enum ReviewEditStatus { reviewed, reviewEdited }

class UserReview extends Equatable {
  final String id;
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
  final ReviewEditStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const UserReview({
    required this.id,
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
    this.status = ReviewEditStatus.reviewed,
    required this.createdAt,
    this.updatedAt,
  });

  UserReview copyWith({
    String? id,
    String? orderId,
    String? itemId,
    String? laptopId,
    String? laptopName,
    String? laptopImageUrl,
    double? rating,
    String? title,
    String? content,
    List<String>? imageUrls,
    bool? isAnonymous,
    ReviewEditStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserReview(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      itemId: itemId ?? this.itemId,
      laptopId: laptopId ?? this.laptopId,
      laptopName: laptopName ?? this.laptopName,
      laptopImageUrl: laptopImageUrl ?? this.laptopImageUrl,
      rating: rating ?? this.rating,
      title: title ?? this.title,
      content: content ?? this.content,
      imageUrls: imageUrls ?? this.imageUrls,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props =>
      [id, orderId, itemId, laptopId, rating, content, status, createdAt];
}

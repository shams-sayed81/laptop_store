import 'package:equatable/equatable.dart';

class Review extends Equatable {
  final String id;
  final String userName;
  final String userAvatarUrl;
  final double rating;
  final String content;
  final DateTime createdAt;
  final List<String> imageUrls;
  final bool isVerified;
  final int helpfulCount;

  const Review({
    required this.id,
    required this.userName,
    required this.userAvatarUrl,
    required this.rating,
    required this.content,
    required this.createdAt,
    required this.imageUrls,
    required this.isVerified,
    this.helpfulCount = 0,
  });

  @override
  List<Object?> get props => [
        id,
        userName,
        userAvatarUrl,
        rating,
        content,
        createdAt,
        imageUrls,
        isVerified,
        helpfulCount,
      ];
}

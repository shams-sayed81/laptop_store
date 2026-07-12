import 'package:equatable/equatable.dart';

class Store extends Equatable {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final double rating;
  final int reviewsCount;
  final String location;
  final bool isCertified;

  const Store({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.rating,
    required this.reviewsCount,
    required this.location,
    this.isCertified = false,
  });

  @override
  List<Object?> get props => [id, name, description, logoUrl, rating, reviewsCount, location, isCertified];
}

import 'package:equatable/equatable.dart';
import 'description_block.dart';

class Laptop extends Equatable {
  final String id;
  final String name;
  final String brand;
  final String category;
  final String description;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviewsCount;
  final String imageUrl;
  final List<String> images;
  final Map<String, String> specs;
  final String storeId;
  final String storeName;
  final bool isAvailable;
  final bool isHotDeal;
  final int stockCount;
  final List<GalleryImage>? gallery;
  final List<DescriptionBlock>? richDescription;

  const Laptop({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.description,
    required this.price,
    this.oldPrice,
    required this.rating,
    required this.reviewsCount,
    required this.imageUrl,
    required this.images,
    required this.specs,
    required this.storeId,
    required this.storeName,
    required this.isAvailable,
    this.isHotDeal = false,
    required this.stockCount,
    this.gallery,
    this.richDescription,
  });

  bool get hasDiscount => oldPrice != null && oldPrice! > price;
  double get discountPercent => hasDiscount ? (((oldPrice! - price) / oldPrice!) * 100).roundToDouble() : 0.0;

  @override
  List<Object?> get props => [
        id,
        name,
        brand,
        category,
        description,
        price,
        oldPrice,
        rating,
        reviewsCount,
        imageUrl,
        images,
        specs,
        storeId,
        storeName,
        isAvailable,
        isHotDeal,
        stockCount,
        gallery,
        richDescription,
      ];

  Laptop copyWith({
    String? id,
    String? name,
    String? brand,
    String? category,
    String? description,
    double? price,
    double? oldPrice,
    double? rating,
    int? reviewsCount,
    String? imageUrl,
    List<String>? images,
    Map<String, String>? specs,
    String? storeId,
    String? storeName,
    bool? isAvailable,
    bool? isHotDeal,
    int? stockCount,
    List<GalleryImage>? gallery,
    List<DescriptionBlock>? richDescription,
  }) {
    return Laptop(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      description: description ?? this.description,
      price: price ?? this.price,
      oldPrice: oldPrice ?? this.oldPrice,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? this.images,
      specs: specs ?? this.specs,
      storeId: storeId ?? this.storeId,
      storeName: storeName ?? this.storeName,
      isAvailable: isAvailable ?? this.isAvailable,
      isHotDeal: isHotDeal ?? this.isHotDeal,
      stockCount: stockCount ?? this.stockCount,
      gallery: gallery ?? this.gallery,
      richDescription: richDescription ?? this.richDescription,
    );
  }
}


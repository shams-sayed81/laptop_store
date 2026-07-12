import 'package:equatable/equatable.dart';

class PendingReview extends Equatable {
  final String orderId;
  final String itemId;
  final String laptopId;
  final String laptopName;
  final String laptopImageUrl;
  final String brand;
  final DateTime orderDate;

  const PendingReview({
    required this.orderId,
    required this.itemId,
    required this.laptopId,
    required this.laptopName,
    required this.laptopImageUrl,
    required this.brand,
    required this.orderDate,
  });

  @override
  List<Object?> get props => [orderId, itemId, laptopId];
}

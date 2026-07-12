import 'package:equatable/equatable.dart';

class Brand extends Equatable {
  final String id;
  final String name;
  final String logoUrl;
  final int laptopCount;

  const Brand({
    required this.id,
    required this.name,
    required this.logoUrl,
    required this.laptopCount,
  });

  @override
  List<Object?> get props => [id, name, logoUrl, laptopCount];
}

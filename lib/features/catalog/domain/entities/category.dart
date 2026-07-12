import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String name;
  final String iconName; // Maps to local icons or CupertinoIcons key
  final int laptopCount;

  const Category({
    required this.id,
    required this.name,
    required this.iconName,
    required this.laptopCount,
  });

  @override
  List<Object?> get props => [id, name, iconName, laptopCount];
}

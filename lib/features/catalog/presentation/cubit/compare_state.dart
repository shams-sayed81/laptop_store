import 'package:equatable/equatable.dart';
import '../../domain/entities/laptop.dart';

class CompareState extends Equatable {
  final List<Laptop> items;

  const CompareState(this.items);

  @override
  List<Object?> get props => [items];
}

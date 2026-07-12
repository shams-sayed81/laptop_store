import 'package:equatable/equatable.dart';
import '../../../authentication/domain/entities/user.dart';

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final UserProfile profile;
  final List<Map<String, dynamic>> notifications;

  const UserLoaded({required this.profile, required this.notifications});

  @override
  List<Object?> get props => [profile, notifications];
}

class UserUpdateSuccess extends UserState {
  final UserProfile profile;
  const UserUpdateSuccess(this.profile);

  @override
  List<Object?> get props => [profile];
}

class UserError extends UserState {
  final String message;
  const UserError(this.message);

  @override
  List<Object?> get props => [message];
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/mock/mock_database.dart';
import '../../../authentication/domain/entities/user.dart';
import 'user_state.dart';

@injectable
class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  void loadUserData() {
    emit(UserLoading());
    emit(UserLoaded(
      profile: MockDatabase.currentUser,
      notifications: List<Map<String, dynamic>>.from(MockDatabase.notifications),
    ));
  }

  Future<void> updateProfile({
    required String name,
    required String phoneNumber,
    required String address,
  }) async {
    emit(UserLoading());
    await Future.delayed(const Duration(milliseconds: 800));

    try {
      final updated = MockDatabase.currentUser.copyWith(
        name: name,
        phoneNumber: phoneNumber,
        address: address,
      );
      MockDatabase.currentUser = updated;
      
      emit(UserUpdateSuccess(updated));
      loadUserData();
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  void markNotificationAsRead(String id) {
    final index = MockDatabase.notifications.indexWhere((n) => n['id'] == id);
    if (index >= 0) {
      MockDatabase.notifications[index]['isRead'] = true;
    }
    loadUserData();
  }

  void clearNotifications() {
    MockDatabase.notifications.clear();
    loadUserData();
  }

  Future<void> updateRole(UserRole role) async {
    emit(UserLoading());
    try {
      final updated = MockDatabase.currentUser.copyWith(role: role);
      MockDatabase.currentUser = updated;
      emit(UserUpdateSuccess(updated));
      loadUserData();
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}

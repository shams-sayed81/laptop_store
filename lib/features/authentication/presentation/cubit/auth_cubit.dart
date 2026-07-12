import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:laptop_store/core/mock/mock_database.dart';
import '../../domain/entities/user.dart';
import 'auth_state.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  final SharedPreferences _prefs;

  AuthCubit(this._prefs) : super(AuthInitial());

  Future<void> checkAuthStatus() async {
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 1200)); // Simulate splash delay

    final hasSeenOnboarding = _prefs.getBool('seen_onboarding') ?? false;
    if (!hasSeenOnboarding) {
      emit(AuthOnboardingRequired());
      return;
    }

    final token = _prefs.getString('auth_token');
    if (token != null && token.isNotEmpty) {
      emit(AuthenticatedState(MockDatabase.currentUser));
    } else {
      emit(UnauthenticatedState());
    }
  }

  Future<void> completeOnboarding() async {
    await _prefs.setBool('seen_onboarding', true);
    emit(UnauthenticatedState());
  }

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || password.isEmpty) {
      emit(const AuthError('Email and password cannot be empty.'));
      return;
    }

    if (!email.contains('@')) {
      emit(const AuthError('Please enter a valid email address.'));
      return;
    }

    // Mock Login
    await _prefs.setString('auth_token', 'mock_user_token_12345');
    emit(AuthenticatedState(MockDatabase.currentUser));
  }

  Future<void> register(String name, String email, String password, String confirmPassword) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      emit(const AuthError('All fields are required.'));
      return;
    }

    if (password != confirmPassword) {
      emit(const AuthError('Passwords do not match.'));
      return;
    }

    // Mock Registration
    MockDatabase.currentUser = UserProfile(
      id: 'user_new',
      email: email,
      name: name,
      avatarUrl: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150',
      phoneNumber: '+1 (555) 123-4567',
      address: '10 Main Street, San Francisco, CA',
      role: UserRole.customer,
    );
    await _prefs.setString('auth_token', 'mock_user_token_new');
    emit(AuthenticatedState(MockDatabase.currentUser));
  }

  Future<void> forgotPassword(String email) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (email.isEmpty || !email.contains('@')) {
      emit(const AuthError('Please enter a valid email address.'));
      return;
    }

    emit(AuthOtpSent(email));
  }

  Future<void> verifyOtp(String email, String otp) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 800));

    if (otp.length != 4) {
      emit(const AuthError('Please enter a valid 4-digit code.'));
      return;
    }

    emit(AuthResetSuccess());
  }

  Future<void> resetPassword(String email, String newPassword, String confirmPassword) async {
    emit(AuthLoading());
    await Future.delayed(const Duration(seconds: 1));

    if (newPassword.isEmpty || confirmPassword.isEmpty) {
      emit(const AuthError('Passwords cannot be empty.'));
      return;
    }

    if (newPassword != confirmPassword) {
      emit(const AuthError('Passwords do not match.'));
      return;
    }

    emit(UnauthenticatedState());
  }

  Future<void> logout() async {
    emit(AuthLoading());
    await _prefs.remove('auth_token');
    await Future.delayed(const Duration(milliseconds: 500));
    emit(UnauthenticatedState());
  }
}

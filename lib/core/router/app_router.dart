import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/authentication/presentation/cubit/auth_cubit.dart';
import '../../features/authentication/presentation/cubit/auth_state.dart';
import '../../features/authentication/domain/entities/user.dart';
import '../../features/authentication/presentation/pages/splash_page.dart';
import '../../features/authentication/presentation/pages/onboarding_page.dart';
import '../../features/authentication/presentation/pages/login_page.dart';
import '../../features/authentication/presentation/pages/register_page.dart';
import '../../features/authentication/presentation/pages/forgot_password_page.dart';
import '../../features/authentication/presentation/pages/otp_page.dart';
import '../../features/authentication/presentation/pages/reset_password_page.dart';
import '../../features/home/presentation/pages/main_layout.dart';
import '../../features/catalog/presentation/pages/home_page.dart';
import '../../features/catalog/presentation/pages/categories_page.dart';
import '../../features/catalog/presentation/pages/brands_page.dart';
import '../../features/catalog/presentation/pages/stores_page.dart';
import '../../features/catalog/presentation/pages/store_details_page.dart';
import '../../features/catalog/presentation/pages/product_details_page.dart';
import '../../features/catalog/presentation/pages/compare_page.dart';
import '../../features/catalog/presentation/pages/search_page.dart';
import '../../features/catalog/presentation/pages/ai_chat_page.dart';
import '../../features/catalog/presentation/pages/nearby_stores_page.dart';
import '../../features/cart_wishlist/presentation/pages/wishlist_page.dart';
import '../../features/cart_wishlist/presentation/pages/cart_page.dart';
import '../../features/orders/presentation/pages/checkout_page.dart';
import '../../features/orders/presentation/pages/payment_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/orders/presentation/pages/order_details_page.dart';
import '../../features/user/presentation/pages/notifications_page.dart';
import '../../features/user/presentation/pages/profile_page.dart';
import '../../features/user/presentation/pages/edit_profile_page.dart';
import '../../features/user/presentation/pages/loyalty_rewards_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/settings/presentation/pages/about_page.dart';
import '../../features/settings/presentation/pages/help_center_page.dart';
import '../../features/reviews/presentation/pages/review_form_page.dart';
import '../../features/reviews/domain/entities/user_review.dart';
import '../../features/admin_dashboard/presentation/pages/admin_dashboard_page.dart';
import '../../features/seller_dashboard/presentation/pages/seller_dashboard_page.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

  static GoRouter? _router;

  static GoRouter router(BuildContext context) {
    if (_router == null) {
      final authCubit = context.read<AuthCubit>();
      _router = GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/splash',
      refreshListenable: GoRouterRefreshStream(authCubit.stream),
      redirect: (routerContext, state) {
        final authState = authCubit.state;
        final goingToSplash = state.uri.path == '/splash';
        final goingToOnboarding = state.uri.path == '/onboarding';
        final goingToLogin = state.uri.path == '/login';
        final goingToRegister = state.uri.path == '/register';
        final goingToForgot = state.uri.path == '/forgot-password';
        final goingToOtp = state.uri.path == '/otp';
        final goingToReset = state.uri.path == '/reset-password';

        final isAuthGateRoute = goingToLogin || goingToRegister || goingToForgot || goingToOtp || goingToReset;

        if (authState is AuthInitial) {
          return goingToSplash ? null : '/splash';
        }

        if (authState is AuthOnboardingRequired) {
          return goingToOnboarding ? null : '/onboarding';
        }

        if (authState is UnauthenticatedState) {
          return isAuthGateRoute ? null : '/login';
        }

        if (authState is AuthenticatedState) {
          if (goingToSplash || isAuthGateRoute || goingToOnboarding) {
            final user = authState.user;
            if (user.role == UserRole.admin) {
              return '/admin';
            } else if (user.role == UserRole.seller) {
              return '/seller';
            } else {
              return '/';
            }
          }
        }

        return null;
      },
      routes: [
        // Splash route
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashPage(),
        ),
        // Onboarding route
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingPage(),
        ),
        // Auth gate routes
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterPage(),
        ),
        GoRoute(
          path: '/forgot-password',
          builder: (context, state) => const ForgotPasswordPage(),
        ),
        GoRoute(
          path: '/otp',
          builder: (context, state) {
            final email = state.extra as String? ?? '';
            return OtpPage(email: email);
          },
        ),
        GoRoute(
          path: '/reset-password',
          builder: (context, state) {
            final email = state.extra as String? ?? '';
            return ResetPasswordPage(email: email);
          },
        ),

        // Shell Routing (Tabs Layout with Bottom Nav)
        ShellRoute(
          navigatorKey: _shellNavigatorKey,
          builder: (context, state, child) {
            return MainLayout(child: child);
          },
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HomePage(),
            ),
            GoRoute(
              path: '/wishlist',
              builder: (context, state) => const WishlistPage(),
            ),
            GoRoute(
              path: '/search',
              builder: (context, state) => const SearchPage(),
            ),
            GoRoute(
              path: '/cart',
              builder: (context, state) => const CartPage(),
            ),
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),

        // Detail pages (outside bottom nav shell)
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/categories',
          builder: (context, state) => const CategoriesPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/brands',
          builder: (context, state) => const BrandsPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/stores',
          builder: (context, state) => const StoresPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/store/:id',
          builder: (context, state) {
            final storeId = state.pathParameters['id'] ?? '';
            return StoreDetailsPage(storeId: storeId);
          },
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/product/:id',
          builder: (context, state) {
            final laptopId = state.pathParameters['id'] ?? '';
            return ProductDetailsPage(laptopId: laptopId);
          },
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/compare',
          builder: (context, state) => const ComparePage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/checkout',
          builder: (context, state) => const CheckoutPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/payment',
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>? ?? {};
            return PaymentPage(checkoutData: data);
          },
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/orders',
          builder: (context, state) => const OrdersPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/order/:id',
          builder: (context, state) {
            final orderId = state.pathParameters['id'] ?? '';
            return OrderDetailsPage(orderId: orderId);
          },
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/notifications',
          builder: (context, state) => const NotificationsPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/edit-profile',
          builder: (context, state) => const EditProfilePage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/settings',
          builder: (context, state) => const SettingsPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/admin',
          builder: (context, state) => const AdminDashboardPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/seller',
          builder: (context, state) => const SellerDashboardPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/about',
          builder: (context, state) => const AboutPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/help',
          builder: (context, state) => const HelpCenterPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/ai-assistant',
          builder: (context, state) => const AiChatPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/nearby-stores',
          builder: (context, state) => const NearbyStoresPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/rewards',
          builder: (context, state) => const LoyaltyRewardsPage(),
        ),
        GoRoute(
          parentNavigatorKey: _rootNavigatorKey,
          path: '/review/:laptopId',
          builder: (context, state) {
            final laptopId = state.pathParameters['laptopId'] ?? '';
            final q = state.uri.queryParameters;
            final existingReview = state.extra as UserReview?;
            return ReviewFormPage(
              laptopId: laptopId,
              orderId: q['orderId'] ?? '',
              itemId: q['itemId'] ?? '',
              laptopName: q['laptopName'] ?? 'Laptop',
              laptopImageUrl: q['imageUrl'] ?? '',
              existingReview: existingReview,
            );
          },
        ),
      ],
    );
    }
    return _router!;
  }
}

class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

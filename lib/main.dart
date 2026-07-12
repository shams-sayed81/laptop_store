import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/presentation/cubit/settings_cubit.dart';
import 'features/settings/presentation/cubit/settings_state.dart';
import 'features/authentication/presentation/cubit/auth_cubit.dart';
import 'features/catalog/presentation/cubit/catalog_cubit.dart';
import 'features/catalog/presentation/cubit/product_details_cubit.dart';
import 'features/catalog/presentation/cubit/compare_cubit.dart';
import 'features/catalog/presentation/cubit/search_cubit.dart';
import 'features/cart_wishlist/presentation/cubit/cart_cubit.dart';
import 'features/cart_wishlist/presentation/cubit/wishlist_cubit.dart';
import 'features/orders/presentation/cubit/order_cubit.dart';
import 'features/user/presentation/cubit/user_cubit.dart';
import 'features/reviews/presentation/cubit/review_reminder_cubit.dart';
import 'features/reviews/presentation/cubit/pending_reviews_cubit.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency locator
  await configureDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsCubit>(create: (_) => getIt<SettingsCubit>()),
        BlocProvider<AuthCubit>(create: (_) => getIt<AuthCubit>()),
        BlocProvider<CatalogCubit>(create: (_) => getIt<CatalogCubit>()),
        BlocProvider<ProductDetailsCubit>(create: (_) => getIt<ProductDetailsCubit>()),
        BlocProvider<CompareCubit>(create: (_) => getIt<CompareCubit>()),
        BlocProvider<SearchCubit>(create: (_) => getIt<SearchCubit>()),
        BlocProvider<CartCubit>(create: (_) => getIt<CartCubit>()),
        BlocProvider<WishlistCubit>(create: (_) => getIt<WishlistCubit>()),
        BlocProvider<OrderCubit>(create: (_) => getIt<OrderCubit>()),
        BlocProvider<UserCubit>(create: (_) => getIt<UserCubit>()),
        BlocProvider<ReviewReminderCubit>(create: (_) => getIt<ReviewReminderCubit>()),
        BlocProvider<PendingReviewsCubit>(create: (_) => getIt<PendingReviewsCubit>()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settingsState) {
          final routerInstance = AppRouter.router(context);

          return MaterialApp.router(
            title: 'VoltLuxe Market',
            debugShowCheckedModeBanner: false,
            // Routing configuration
            routerConfig: routerInstance,
            // Theme configuration
            themeMode: settingsState.themeMode,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            // Localization configuration
            locale: settingsState.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en'), // English
              Locale('ar'), // Arabic
            ],
          );
        },
      ),
    );
  }
}

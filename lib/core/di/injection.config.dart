// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/admin_dashboard/presentation/cubit/admin_cubit.dart'
    as _i541;
import '../../features/authentication/presentation/cubit/auth_cubit.dart'
    as _i678;
import '../../features/cart_wishlist/presentation/cubit/cart_cubit.dart'
    as _i29;
import '../../features/cart_wishlist/presentation/cubit/wishlist_cubit.dart'
    as _i244;
import '../../features/catalog/presentation/cubit/catalog_cubit.dart' as _i686;
import '../../features/catalog/presentation/cubit/compare_cubit.dart' as _i248;
import '../../features/catalog/presentation/cubit/product_details_cubit.dart'
    as _i500;
import '../../features/catalog/presentation/cubit/search_cubit.dart' as _i608;
import '../../features/orders/presentation/cubit/order_cubit.dart' as _i972;
import '../../features/reviews/data/repositories/review_repository_impl.dart'
    as _i29;
import '../../features/reviews/domain/repositories/review_repository.dart'
    as _i985;
import '../../features/reviews/presentation/cubit/pending_reviews_cubit.dart'
    as _i630;
import '../../features/reviews/presentation/cubit/review_form_cubit.dart'
    as _i336;
import '../../features/reviews/presentation/cubit/review_reminder_cubit.dart'
    as _i413;
import '../../features/seller_dashboard/presentation/cubit/seller_cubit.dart'
    as _i568;
import '../../features/settings/presentation/cubit/settings_cubit.dart'
    as _i792;
import '../../features/user/presentation/cubit/user_cubit.dart' as _i617;
import '../network/api_client.dart' as _i557;
import '../network/api_interceptor.dart' as _i724;
import 'modules/core_module.dart' as _i134;
import 'modules/network_module.dart' as _i851;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final coreModule = _$CoreModule();
    final networkModule = _$NetworkModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => coreModule.prefs,
      preResolve: true,
    );
    gh.factory<_i541.AdminCubit>(() => _i541.AdminCubit());
    gh.factory<_i29.CartCubit>(() => _i29.CartCubit());
    gh.factory<_i244.WishlistCubit>(() => _i244.WishlistCubit());
    gh.factory<_i686.CatalogCubit>(() => _i686.CatalogCubit());
    gh.factory<_i248.CompareCubit>(() => _i248.CompareCubit());
    gh.factory<_i500.ProductDetailsCubit>(() => _i500.ProductDetailsCubit());
    gh.factory<_i608.SearchCubit>(() => _i608.SearchCubit());
    gh.factory<_i972.OrderCubit>(() => _i972.OrderCubit());
    gh.factory<_i568.SellerCubit>(() => _i568.SellerCubit());
    gh.factory<_i617.UserCubit>(() => _i617.UserCubit());
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio);
    gh.lazySingleton<_i985.ReviewRepository>(() => _i29.ReviewRepositoryImpl());
    gh.factory<_i678.AuthCubit>(
      () => _i678.AuthCubit(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i792.SettingsCubit>(
      () => _i792.SettingsCubit(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i630.PendingReviewsCubit>(
      () => _i630.PendingReviewsCubit(gh<_i985.ReviewRepository>()),
    );
    gh.factory<_i336.ReviewFormCubit>(
      () => _i336.ReviewFormCubit(gh<_i985.ReviewRepository>()),
    );
    gh.factory<_i413.ReviewReminderCubit>(
      () => _i413.ReviewReminderCubit(gh<_i985.ReviewRepository>()),
    );
    gh.lazySingleton<_i724.ApiInterceptor>(
      () => networkModule.apiInterceptor(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i557.ApiClient>(
      () =>
          networkModule.apiClient(gh<_i361.Dio>(), gh<_i724.ApiInterceptor>()),
    );
    return this;
  }
}

class _$CoreModule extends _i134.CoreModule {}

class _$NetworkModule extends _i851.NetworkModule {}

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../network/api_client.dart';
import '../../network/api_interceptor.dart';

@module
abstract class NetworkModule {
  @lazySingleton
  Dio get dio => Dio();

  @lazySingleton
  ApiInterceptor apiInterceptor(SharedPreferences prefs) => ApiInterceptor(prefs);

  @lazySingleton
  ApiClient apiClient(Dio dio, ApiInterceptor interceptor) => ApiClient(dio, interceptor);
}

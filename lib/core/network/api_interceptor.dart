import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiInterceptor extends Interceptor {
  final SharedPreferences _sharedPreferences;

  ApiInterceptor(this._sharedPreferences);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add authentication token if available
    final token = _sharedPreferences.getString('auth_token');
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    // Set default headers
    options.headers['Accept'] = 'application/json';
    options.headers['Content-Type'] = 'application/json';

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle specific status codes, like unauthorized token refreshes
    if (err.response?.statusCode == 401) {
      // Logic for token expiration can go here
      // For instance: clear token and redirect to login, or refresh token
      _sharedPreferences.remove('auth_token');
    }
    super.onError(err, handler);
  }
}

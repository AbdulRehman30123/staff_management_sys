import 'package:ams/shared/packages/packages.dart';

class DioService {
  static final DioService _instance = DioService._internal();
  late final Dio _dio;

  factory DioService() => _instance;

  DioService._internal() {
    _dio = Dio();
    _configureDio();
  }

  Dio get dio => _dio;

  void _configureDio() {
    _dio.options.baseUrl = ApiInfo.BASEURL;
    _dio.options.headers = ApiInfo.API_HEADERS;
    _dio.options.connectTimeout = ApiInfo.API_RETRY_DURATION;
    _dio.options.receiveTimeout = ApiInfo.API_RETRY_DURATION;
    _dio.options.sendTimeout = ApiInfo.API_RETRY_DURATION;

    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (object) => debugPrint(object.toString()),
      ),
    );

    CustomLogger().info('Dio service configured globally');
  }

  // Method to update headers (useful for auth tokens)
  void updateHeaders(Map<String, dynamic> headers) {
    _dio.options.headers.addAll(headers);
  }

  // Method to add auth token
  void setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  // Method to remove auth token
  void clearAuthToken() {
    _dio.options.headers.remove('Authorization');
  }
}

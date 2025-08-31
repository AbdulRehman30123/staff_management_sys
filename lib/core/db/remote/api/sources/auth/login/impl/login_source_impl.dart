import 'package:ams/shared/packages/packages.dart';

class LoginSourceImpl implements LoginSourceAbs {
  final Dio _dio;

  LoginSourceImpl(this._dio) {
    _configureDio();
  }

  void _configureDio() {
    _dio.options.baseUrl = ApiInfo.BASEURL;
    _dio.options.headers = ApiInfo.API_HEADERS;
    _dio.options.connectTimeout = ApiInfo.API_RETRY_DURATION;
    _dio.options.receiveTimeout = ApiInfo.API_RETRY_DURATION;
    _dio.options.sendTimeout = ApiInfo.API_RETRY_DURATION;

    // Add interceptors for logging (optional)
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (object) => debugPrint(object.toString()),
      ),
    );
  }

  @override
  login({
    required LoginModel loginModel,
    Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) async {
    try {
      // Prepare request data
      final requestData = {
        'email': loginModel.email,
        'password': loginModel.password,
      };

      CustomLogger().info(
        'Login API call initiated for email: ${loginModel.email}',
      );

      // Make API call
      final response = await _dio.post(ApiInfo.LOGIN_URL, data: requestData);

      CustomLogger().info(
        'Login API response received: ${response.statusCode}',
      );

      // Handle successful response
      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        // Check if response contains expected data
        if (responseData != null) {
          CustomLogger().success('Login successful');
          onSuccess?.call(ResultWrapper.success(message: 'Login successful'));
        } else {
          CustomLogger().error('Login response data is null');
          onError?.call(
            ResultWrapper.fail(
              message: 'Invalid response from server',
              data: LoginStatusCode.unknown,
            ),
          );
        }
      } else {
        // Handle non-200 status codes
        _handleErrorResponse(response, onError);
      }
    } on DioException catch (dioError) {
      CustomLogger().error('Dio error occurred: ${dioError.message}');
      _handleDioError(dioError, onError);
    } catch (error) {
      CustomLogger().error('Unexpected error occurred: $error');
      onError?.call(
        ResultWrapper.fail(
          message: 'An unexpected error occurred. Please try again.',
          data: LoginStatusCode.unknown,
        ),
      );
    }
  }

  void _handleErrorResponse(
    Response response,
    Function(ResultWrapper error)? onError,
  ) {
    String errorMessage = 'Login failed. Please try again.';

    try {
      // Try to extract error message from response
      if (response.data != null) {
        final responseData = response.data;

        if (responseData is Map<String, dynamic>) {
          // Common error message fields
          errorMessage =
              responseData['message'] ??
              responseData['error'] ??
              responseData['msg'] ??
              errorMessage;
        }
      }
    } catch (e) {
      CustomLogger().error('Error parsing error response: $e');
    }

    CustomLogger().error(
      'API error - Status: ${response.statusCode}, Message: $errorMessage',
    );

    onError?.call(ResultWrapper.fail(message: errorMessage));
  }

  void _handleDioError(
    DioException dioError,
    Function(ResultWrapper error)? onError,
  ) {
    String errorMessage = 'Something went wrong. Please try again.';
    LoginStatusCode loginStatusCode = LoginStatusCode.unknown;
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        errorMessage =
            'Connection timeout. Please check your internet connection.';
        break;
      case DioExceptionType.sendTimeout:
        errorMessage = 'Request timeout. Please try again.';
        break;
      case DioExceptionType.receiveTimeout:
        errorMessage = 'Server response timeout. Please try again.';
        break;
      case DioExceptionType.badResponse:
        // Handle HTTP error responses (4xx, 5xx)
        final statusCode = dioError.response?.statusCode;
        final responseData = dioError.response?.data;

        if (statusCode == 401) {
          errorMessage = 'Invalid email or password.';
          loginStatusCode = LoginStatusCode.invalidCredentials;
        } else if (statusCode == 400) {
          errorMessage = 'Bad request. Please check your input.';
        } else if (statusCode == 403) {
          errorMessage = 'Please Verify your email first.';
          loginStatusCode = LoginStatusCode.emailNotVerified;
        } else if (statusCode == 404) {
          errorMessage = 'Service not found. Please try again later.';
          loginStatusCode = LoginStatusCode.unknown;
        } else if (statusCode == 500) {
          errorMessage = 'Server error. Please try again later.';
          loginStatusCode = LoginStatusCode.serverError;
        } else {
          errorMessage = 'Login failed. Please try again.';

          if (responseData != null && responseData is Map<String, dynamic>) {
            errorMessage =
                responseData['message'] ??
                responseData['error'] ??
                responseData['msg'] ??
                errorMessage;
          }
        }
        break;
      case DioExceptionType.cancel:
        errorMessage = 'Request was cancelled.';
        break;
      case DioExceptionType.connectionError:
        errorMessage = 'No internet connection. Please check your network.';
        break;
      case DioExceptionType.badCertificate:
        errorMessage = 'Security certificate error. Please try again.';
        break;
      case DioExceptionType.unknown:
        errorMessage = 'Unknown error. Please try again.';
    }

    CustomLogger().error(
      'Dio error - Type: ${dioError.type}, Message: $errorMessage',
    );

    onError?.call(
      ResultWrapper.fail(message: errorMessage, data: loginStatusCode),
    );
  }
}

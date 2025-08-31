import 'package:ams/shared/packages/packages.dart';

class SignupSourceImpl implements SignupSourceAbs {
  final Dio _dio;

  SignupSourceImpl() : _dio = DioService().dio;

  @override
  Future<void> signup({
    required SignupModel signupModel,
    required Function(ResultWrapper success)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) async {
    try {
      final requestData = {
        'username': signupModel.name,
        'email': signupModel.email,
        'password': signupModel.password,
      };

      CustomLogger().info(
        'Signup API call initiated for email: ${signupModel.email}',
      );

      final response = await _dio.post(ApiInfo.REGISTER_URL, data: requestData);

      CustomLogger().info(
        'Signup API response received: ${response.statusCode}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        if (responseData != null) {
          CustomLogger().success('Signup successful');
          onSuccess?.call(
            ResultWrapper.success(
              message: 'Signup successful',
              data: responseData,
            ),
          );
        } else {
          CustomLogger().error('Signup response data is null');
          onError?.call(
            ResultWrapper.fail(message: 'Invalid response from server'),
          );
        }
      } else {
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
        ),
      );
    }
  }

  void _handleErrorResponse(
    Response response,
    Function(ResultWrapper error)? onError,
  ) {
    String errorMessage = 'Signup failed. Please try again.';

    try {
      if (response.data != null) {
        final responseData = response.data;

        if (responseData is Map<String, dynamic>) {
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
        final statusCode = dioError.response?.statusCode;
        final responseData = dioError.response?.data;

        // Extract message from API response first
        if (responseData != null && responseData is Map<String, dynamic>) {
          errorMessage =
              responseData['message'] ??
              responseData['error'] ??
              responseData['msg'] ??
              'Request failed. Please try again.';
        } else if (statusCode == 400) {
          errorMessage = 'Bad request. Please check your input.';
        } else if (statusCode == 409) {
          errorMessage = 'Email already exists. Please use a different email.';
        } else if (statusCode == 404) {
          errorMessage = 'Service not found. Please try again later.';
        } else if (statusCode == 500) {
          errorMessage = 'Server error. Please try again later.';
        } else {
          errorMessage = 'Signup failed. Please try again.';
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
        errorMessage = 'Something went wrong. Please try again.';
        break;
    }

    CustomLogger().error(
      'Dio error - Type: ${dioError.type}, Message: $errorMessage',
    );

    onError?.call(ResultWrapper.fail(message: errorMessage));
  }
}

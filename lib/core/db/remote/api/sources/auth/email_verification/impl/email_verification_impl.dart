import 'package:ams/shared/packages/packages.dart';

class EmailVerificationSourceImpl implements EmailVerificationSourceAbs {
  final Dio _dio;

  EmailVerificationSourceImpl() : _dio = DioService().dio;

  @override
  Future<void> verifyEmail({
    required EmailVerificationModel emailVerificationModel,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) async {
    try {
      final requestData = {
        'email': emailVerificationModel.email,
        'verificationCode': emailVerificationModel.verificationCode,
      };

      CustomLogger().info(
        'Email verification API call initiated for email: ${emailVerificationModel.email}',
      );

      final response = await _dio.post(ApiInfo.VERIFY_EMAIL, data: requestData);

      CustomLogger().info(
        'Email verification API response received: ${response.statusCode}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        if (responseData != null) {
          CustomLogger().success('Email verification successful');

          // Extract success message and data from response
          String successMessage = 'Email verified successfully';
          if (responseData is Map<String, dynamic>) {
            successMessage =
                responseData['message'] ??
                responseData['msg'] ??
                successMessage;
          }

          onSuccess?.call(
            ResultWrapper.success(message: successMessage, data: responseData),
          );
        } else {
          CustomLogger().error('Email verification response data is null');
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
    String errorMessage = 'Email verification failed. Please try again.';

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
              'Verification failed. Please try again.';
        } else if (statusCode == 400) {
          errorMessage =
              'Invalid verification code. Please check and try again.';
        } else if (statusCode == 404) {
          errorMessage = 'Verification code not found or expired.';
        } else if (statusCode == 410) {
          errorMessage =
              'Verification code has expired. Please request a new one.';
        } else if (statusCode == 500) {
          errorMessage = 'Server error. Please try again later.';
        } else {
          errorMessage = 'Email verification failed. Please try again.';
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

import 'package:ams/core/db/remote/api/sources/auth/resend_email_verification/abstract/resend_email_code_source_abs.dart';
import 'package:ams/shared/packages/packages.dart';

class ResendEmailCodeSourceImpl implements ResendEmailCodeSourceAbs {
  final Dio _dio;

  ResendEmailCodeSourceImpl() : _dio = DioService().dio;
  @override
  resendEmailCode({
    required String email,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) async {
    try {
      final requestData = {'email': email};

      CustomLogger().info(
        'Resend email verification API call initiated for email: $email',
      );

      final response = await _dio.post(
        ApiInfo.RESEND_VERIFICATION,
        data: requestData,
      );

      CustomLogger().info(
        'Resend email verification API response received: ${response.statusCode}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = response.data;

        if (responseData != null) {
          CustomLogger().success('Resend email verification successful');

          // Extract success message and data from response
          String successMessage = 'Resend email verification successful';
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
          CustomLogger().error(
            'Resend email verification response data is null',
          );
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
    String errorMessage = 'Resend email verification failed. Please try again.';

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
        final responseData = dioError.response?.data;

        // Extract message from API response first
        if (responseData != null && responseData is Map<String, dynamic>) {
          errorMessage =
              responseData['message'] ??
              responseData['error'] ??
              responseData['msg'] ??
              'Resend email verification failed. Please try again.';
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
  }
}

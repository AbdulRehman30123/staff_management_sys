import 'package:ams/shared/packages/packages.dart';

abstract class ResendEmailCodeSourceAbs {
  Future<void> resendEmailCode({
    required String email,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  });
}

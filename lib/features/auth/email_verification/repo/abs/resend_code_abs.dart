import 'package:ams/shared/packages/packages.dart';

abstract class ResendCodeAbs {
  resendCode({
    required String email,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  });
}

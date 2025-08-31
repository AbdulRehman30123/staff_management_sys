import 'package:ams/shared/packages/packages.dart';

abstract class EmailVerificationSourceAbs {
  verifyEmail({
    required EmailVerificationModel emailVerificationModel,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  });
}

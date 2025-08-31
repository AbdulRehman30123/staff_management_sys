import 'package:ams/shared/packages/packages.dart';

abstract class EmailVerificationRepoAbs {
  verifyEmail({
    required EmailVerificationModel emailVerificationModel,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  });
}

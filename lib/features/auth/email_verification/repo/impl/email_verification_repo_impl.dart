import 'package:ams/shared/packages/packages.dart';

class EmailVerificationRepoImpl implements EmailVerificationRepoAbs {
  final EmailVerificationSourceAbs emailVerificationSourceAbs;

  EmailVerificationRepoImpl(this.emailVerificationSourceAbs);

  @override
  verifyEmail({
    required EmailVerificationModel emailVerificationModel,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    emailVerificationSourceAbs.verifyEmail(
      emailVerificationModel: emailVerificationModel,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}

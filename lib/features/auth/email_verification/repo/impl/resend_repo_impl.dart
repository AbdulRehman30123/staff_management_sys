import 'package:ams/shared/packages/packages.dart';

class ResendCodeRepoImpl implements ResendCodeAbs {
  final ResendEmailCodeSourceAbs resendCodeSourceAbs;

  ResendCodeRepoImpl(this.resendCodeSourceAbs);

  @override
  resendCode({
    required String email,
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    resendCodeSourceAbs.resendEmailCode(
      email: email,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}

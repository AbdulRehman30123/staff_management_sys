import 'package:ams/shared/packages/packages.dart';

class EmailVerificationUseCaseWithValidation
    implements EmailVerificationUseCaseAbs {
  final AuthValidatorAbs emailValidator;

  final EmailVerificationRepoAbs emailVerificationRepoAbs;

  EmailVerificationUseCaseWithValidation(
    this.emailValidator,

    this.emailVerificationRepoAbs,
  );

  // use case
  // validate email
  // validate verification code (6 digits)
  // call repo
  // handle success/error
  @override
  execute(
    EmailVerificationModel emailVerificationModel,
    Function(ResultWrapper result)? onSuccess,
    Function(ResultWrapper error)? onError,
  ) {
    CustomLogger().info('email verification use case called');

    ResultWrapper emailValidation = emailValidator.validate(
      emailVerificationModel.email,
    );
    bool codeValidation = emailVerificationModel.verificationCode.length == 6;

    if (!emailValidation.isSuccess) {
      onError?.call(emailValidation);
    } else if (!codeValidation) {
      onError?.call(
        ResultWrapper.fail(message: 'Verification code must be 6 digits'),
      );
    } else {
      emailVerificationRepoAbs.verifyEmail(
        emailVerificationModel: emailVerificationModel,
        onSuccess: onSuccess,
        onError: onError,
      );
    }
  }
}

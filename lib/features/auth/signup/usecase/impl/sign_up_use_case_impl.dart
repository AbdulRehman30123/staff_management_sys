import 'package:ams/shared/packages/packages.dart';

class SignupUseCaseWithMailVerification implements SignupUseCaseAbs {
  final AuthValidatorAbs nameValidator;
  final AuthValidatorAbs emailValidator;
  final AuthValidatorAbs passwordValidator;
  final SignupRepoAbs signupRepoAbs;

  SignupUseCaseWithMailVerification(
    this.nameValidator,
    this.emailValidator,
    this.passwordValidator,
    this.signupRepoAbs,
  );

  // use case
  // validate name
  // validate email
  // validate password
  // call repo
  // if yes go to verification
  // if no go show message
  @override
  execute(
    SignupModel signupModel,
    Function(ResultWrapper success)? onSuccess,
    Function(ResultWrapper error)? onError,
  ) {
    CustomLogger().info('signup use case called');

    ResultWrapper nameValidation = nameValidator.validate(signupModel.name);
    ResultWrapper emailValidation = emailValidator.validate(signupModel.email);
    ResultWrapper passwordValidation = passwordValidator.validate(
      signupModel.password,
    );

    if (!nameValidation.isSuccess) {
      onError?.call(nameValidation);
    } else if (!emailValidation.isSuccess) {
      onError?.call(emailValidation);
    } else if (!passwordValidation.isSuccess) {
      onError?.call(passwordValidation);
    } else {
      signupRepoAbs.signup(
        signupModel: signupModel,
        onSuccess: onSuccess,
        onError: onError,
      );
    }
  }
}

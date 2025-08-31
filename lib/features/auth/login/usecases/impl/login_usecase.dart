import 'package:ams/features/auth/login/repo/abstract/login_repo_abs.dart';
import 'package:ams/shared/packages/packages.dart';

class LoginUseCaseWithMailVerification implements LoginUseCaseAbs {
  final AuthValidatorAbs emailValidator;
  final AuthValidatorAbs passwordValidator;
  final LoginRepoAbs loginRepoAbs;

  LoginUseCaseWithMailVerification(
    this.emailValidator,
    this.passwordValidator,
    this.loginRepoAbs,
  );
  // use case
  // validate email
  // validate password
  // call repo
  // check mail verified
  // if yes go to home
  // if no go to verification
  @override
  execute(
    LoginModel loginModel,
    Function(ResultWrapper success)? onSuccess,
    Function(ResultWrapper error)? onError,
  ) {
    CustomLogger().info('login view model created');
    ResultWrapper emailValidation = emailValidator.validate(loginModel.email);
    ResultWrapper passwordValidation = passwordValidator.validate(
      loginModel.password,
    );
    if (!emailValidation.isSuccess) {
      onError?.call(emailValidation);
    } else if (!passwordValidation.isSuccess) {
      onError?.call(passwordValidation);
    } else {
      loginRepoAbs.login(
        loginModel: loginModel,
        onSuccess: onSuccess,
        onError: onError,
      );
    }
  }
}

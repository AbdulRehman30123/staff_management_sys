import 'package:ams/shared/packages/packages.dart';

// validators
final emailValidator = EmailValidator();
final passwordValidator = PasswordValidator();
final nameValidator = NameValidator();

// sources
final loginSourceImpl = LoginSourceImpl(Dio());
final signupSourceImpl = SignupSourceImpl();
final emailVerificationSourceImpl = EmailVerificationSourceImpl();
final resendCodeSourceImpl = ResendEmailCodeSourceImpl();
// repos
final loginRepoImpl = LoginRepoImpl(loginSourceImpl);
final signupRepoImpl = SignupRepoImpl(signupSourceImpl);
final emailVerificationRepoImpl = EmailVerificationRepoImpl(
  emailVerificationSourceImpl,
);
final resendCodeRepoImpl = ResendCodeRepoImpl(resendCodeSourceImpl);

// use cases
final loginUseCaseWithMailVerificationImp = LoginUseCaseWithMailVerification(
  emailValidator,
  passwordValidator,
  loginRepoImpl,
);
final signupUseCaseWithMailVerificationImp = SignupUseCaseWithMailVerification(
  nameValidator,
  emailValidator,
  passwordValidator,
  signupRepoImpl,
);

final emailVerificationUseCaseWithValidationImp =
    EmailVerificationUseCaseWithValidation(
      emailValidator,
      emailVerificationRepoImpl,
    );

// view models
final loginViewModel = LoginViewModel(loginUseCaseWithMailVerificationImp);

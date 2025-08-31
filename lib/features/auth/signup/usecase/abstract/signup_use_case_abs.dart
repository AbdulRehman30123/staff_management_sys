import 'package:ams/shared/packages/packages.dart';

abstract class SignupUseCaseAbs {
  execute(
    SignupModel signupModel,
    Function(ResultWrapper success)? onSuccess,
    Function(ResultWrapper error)? onError,
  );
}

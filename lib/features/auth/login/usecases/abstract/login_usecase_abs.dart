import 'package:ams/shared/packages/packages.dart';

abstract class LoginUseCaseAbs {
  execute(
    LoginModel LoginModel,
    Function(ResultWrapper success)? onSuccess,
    Function(ResultWrapper error)? onError,
  );
}

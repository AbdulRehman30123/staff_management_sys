import 'package:ams/shared/packages/packages.dart';

abstract class LoginSourceAbs {
  login({
    required LoginModel loginModel,
    Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  });
}

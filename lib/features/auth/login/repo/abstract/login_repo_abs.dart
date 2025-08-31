import 'package:ams/shared/packages/packages.dart';

abstract class LoginRepoAbs {
  login({
    required LoginModel loginModel,
    required Function(ResultWrapper success)? onSuccess,
    required Function(ResultWrapper error)? onError,
  });
}

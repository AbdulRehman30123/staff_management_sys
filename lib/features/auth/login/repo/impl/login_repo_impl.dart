import 'package:ams/features/auth/login/repo/abstract/login_repo_abs.dart';
import 'package:ams/shared/packages/packages.dart';

class LoginRepoImpl implements LoginRepoAbs {
  final LoginSourceAbs loginSourceAbs;

  LoginRepoImpl(this.loginSourceAbs);
  @override
  login({
    required LoginModel loginModel,
    required Function(ResultWrapper success)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    loginSourceAbs.login(
      loginModel: loginModel,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}

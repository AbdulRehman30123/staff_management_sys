import 'package:ams/shared/packages/packages.dart';

class SignupRepoImpl implements SignupRepoAbs {
  final SignupSourceAbs signupSourceAbs;

  SignupRepoImpl(this.signupSourceAbs);

  @override
  signup({
    required SignupModel signupModel,
    required Function(ResultWrapper success)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    signupSourceAbs.signup(
      signupModel: signupModel,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}

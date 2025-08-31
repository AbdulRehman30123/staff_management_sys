import 'package:ams/shared/packages/packages.dart';

abstract class SignupSourceAbs {
  signup({
    required SignupModel signupModel,
    required Function(ResultWrapper success)? onSuccess,
    required Function(ResultWrapper error)? onError,
  });
}

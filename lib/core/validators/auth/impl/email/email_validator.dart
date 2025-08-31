import 'package:ams/shared/packages/packages.dart';

class EmailValidator implements AuthValidatorAbs {
  @override
  ResultWrapper validate(String email) {
    CommonConsts().customLogger.d('email validator called');
    if (email.isEmpty) {
      return ResultWrapper.fail(message: 'Please enter your email');
    } else if (!RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    ).hasMatch(email)) {
      return ResultWrapper.fail(message: 'Please enter a valid email address');
    } else {
      return ResultWrapper.success();
    }
  }
}

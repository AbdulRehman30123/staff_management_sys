import 'package:ams/shared/packages/packages.dart';

class PasswordValidator implements AuthValidatorAbs {
  @override
  ResultWrapper validate(String pass) {
    CommonConsts().customLogger.d('pass validator called');
    if (pass.isEmpty) {
      return ResultWrapper.fail(message: 'Please enter your password');
    } else if (pass.length < 8) {
      return ResultWrapper.fail(
        message: 'Password must be at least 8 characters',
      );
    } else {
      return ResultWrapper.success();
    }
  }
}

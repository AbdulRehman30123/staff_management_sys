import 'package:ams/shared/packages/packages.dart';

class NameValidator implements AuthValidatorAbs {
  @override
  ResultWrapper validate(String name) {
    CommonConsts().customLogger.d('name validator called');
    if (name.isEmpty) {
      return ResultWrapper.fail(message: 'Please enter your name');
    } else if (name.length < 4) {
      return ResultWrapper.fail(message: 'Name must be at least 4 characters');
    } else {
      return ResultWrapper.success();
    }
  }
}

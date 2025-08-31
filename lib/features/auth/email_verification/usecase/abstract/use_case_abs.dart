import 'package:ams/shared/packages/packages.dart';

abstract class EmailVerificationUseCaseAbs {
  execute(
    EmailVerificationModel emailVerificationModel,
    Function(ResultWrapper result)? onSuccess,
    Function(ResultWrapper error)? onError,
  );
}

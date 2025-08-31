import 'package:ams/shared/packages/packages.dart';

class EmailVerificationViewModel with ChangeNotifier {
  final EmailVerificationUseCaseAbs emailVerificationUseCaseAbs;
  final ResendCodeAbs resendCodeAbs;
  // Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController verificationCodeController =
      TextEditingController();

  bool _isLoading = false;
  bool _isSendingCode = false;

  // Getters
  bool get isLoading => _isLoading;
  bool get isSendingCode => _isSendingCode;
  String get email => emailController.text;
  String get verificationCode => verificationCodeController.text;

  EmailVerificationViewModel(
    this.emailVerificationUseCaseAbs,
    this.resendCodeAbs,
  ) {
    CustomLogger().info('email verification view model created');
  }

  // Update loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Set email from previous screen
  void setEmail(String email) {
    emailController.text = email;
    notifyListeners();
  }

  // Verify email method
  void verifyEmail({
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    CustomLogger().info('verify email called');
    _setLoading(true);

    emailVerificationUseCaseAbs.execute(
      EmailVerificationModel(email: email, verificationCode: verificationCode),
      (result) {
        _setLoading(false);
        notifyListeners();
        onSuccess?.call(result);
      },
      (error) {
        _setLoading(false);
        notifyListeners();
        onError?.call(error);
      },
    );
  }

  sendEmailCode({
    required Function(ResultWrapper result)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    _isSendingCode = true;
    notifyListeners();
    resendCodeAbs.resendCode(
      email: email,
      onSuccess: (ResultWrapper res) {
        _isSendingCode = false;
        onSuccess?.call(res);
      },
      onError: (ResultWrapper err) {
        _isSendingCode = false;
        notifyListeners();
        onError?.call(err);
      },
    );
  }

  // Clear form
  void clearForm() {
    emailController.clear();
    verificationCodeController.clear();
    notifyListeners();
  }

  // Clear only verification code
  void clearVerificationCode() {
    verificationCodeController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    emailController.dispose();
    verificationCodeController.dispose();
    super.dispose();
  }
}

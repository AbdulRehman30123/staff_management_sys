import 'package:ams/appdata/constants/logger/logger.dart';
import 'package:ams/shared/packages/packages.dart';

class LoginViewModel with ChangeNotifier {
  final LoginUseCaseAbs loginUseCaseAbs;

  // Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // State variables
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  // Getters
  bool get isLoading => _isLoading;
  bool get isPasswordVisible => _isPasswordVisible;
  String get email => emailController.text;
  String get password => passwordController.text;

  LoginViewModel(this.loginUseCaseAbs) {
    CustomLogger().info('login viewmodel created');
  }
  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  // Update loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Login method
  void login({
    required Function(ResultWrapper res)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    CustomLogger().info('login called');
    _setLoading(true);
    notifyListeners();
    loginUseCaseAbs.execute(
      LoginModel(email: email, password: password),
      (ResultWrapper resWrapper) {
        _setLoading(false);
        notifyListeners();
        onSuccess?.call(resWrapper);
      },
      (ResultWrapper resWrapper) {
        _setLoading(false);
        notifyListeners();
        onError?.call(resWrapper);
      },
    );
  }

  // Clear form
  void clearForm() {
    emailController.clear();
    passwordController.clear();
    _isPasswordVisible = false;
    notifyListeners();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

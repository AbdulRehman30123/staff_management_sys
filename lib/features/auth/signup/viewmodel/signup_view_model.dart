import 'package:ams/shared/packages/packages.dart';

class SignupViewModel with ChangeNotifier {
  final SignupUseCaseAbs signupUseCaseAbs;

  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // State variables
  bool _isLoading = false;
  bool _isPasswordVisible = false;

  // Getters
  bool get isLoading => _isLoading;
  bool get isPasswordVisible => _isPasswordVisible;
  String get name => nameController.text;
  String get email => emailController.text;
  String get password => passwordController.text;

  SignupViewModel(this.signupUseCaseAbs) {
    CustomLogger().info('signup viewmodel created');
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

  // Signup method
  void signup({
    required Function(ResultWrapper success)? onSuccess,
    required Function(ResultWrapper error)? onError,
  }) {
    CustomLogger().info('signup called');
    _setLoading(true);

    signupUseCaseAbs.execute(
      SignupModel(name: name, email: email, password: password),
      (ResultWrapper success) {
        _setLoading(false);
        notifyListeners();
        onSuccess?.call(success);
      },
      (error) {
        _setLoading(false);
        notifyListeners();
        onError?.call(error);
      },
    );
  }

  // Clear form
  void clearForm() {
    nameController.clear();
    emailController.clear();
    passwordController.clear();
    _isPasswordVisible = false;
    notifyListeners();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}

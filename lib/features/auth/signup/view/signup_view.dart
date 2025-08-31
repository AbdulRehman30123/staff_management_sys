import 'package:ams/shared/packages/packages.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SignupViewModel(signupUseCaseWithMailVerificationImp),
      child: SignupViewContent(),
    );
  }
}

class SignupViewContent extends StatelessWidget {
  const SignupViewContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 60.h),
              _buildHeader(context),
              SizedBox(height: 12.h),
              _buildSignupCard(context),
              SizedBox(height: 12.h),
              _buildFooter(context),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80.w,
          height: 80.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppTheme.primaryBlue, AppTheme.lightBlue],
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                blurRadius: 20.r,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            Icons.person_add_outlined,
            size: 40.sp,
            color: Colors.white,
          ),
        ).animate().scale(
          delay: 200.ms,
          duration: 600.ms,
          curve: Curves.elasticOut,
        ),
        SizedBox(height: 10.h),
        Text(
              'Create Account',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            )
            .animate()
            .fadeIn(delay: 400.ms, duration: 600.ms)
            .slideY(begin: 0.3, end: 0),
        SizedBox(height: 8.h),
        Text(
              'Sign up to get started with your account',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
              textAlign: TextAlign.center,
            )
            .animate()
            .fadeIn(delay: 600.ms, duration: 600.ms)
            .slideY(begin: 0.3, end: 0),
      ],
    );
  }

  Widget _buildSignupCard(BuildContext context) {
    return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppTheme.cardColor,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 30.r,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(32.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildNameField(context),
                SizedBox(height: 10.h),
                _buildEmailField(context),
                SizedBox(height: 10.h),
                _buildPasswordField(context),
                SizedBox(height: 20.h),
                _buildSignupButton(context),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(delay: 800.ms, duration: 600.ms)
        .slideY(begin: 0.3, end: 0);
  }

  Widget _buildNameField(BuildContext context) {
    final viewModel = context.read<SignupViewModel>();
    return CustomTextField(
      controller: viewModel.nameController,
      label: 'Full Name',
      hint: 'Enter your full name',
      prefixIcon: Icons.person_outline,
      keyboardType: TextInputType.name,
      textCapitalization: TextCapitalization.words,
    );
  }

  Widget _buildEmailField(BuildContext context) {
    final viewModel = context.read<SignupViewModel>();
    return EmailTextField(controller: viewModel.emailController);
  }

  Widget _buildPasswordField(BuildContext context) {
    final viewModel = context.read<SignupViewModel>();
    return Consumer<SignupViewModel>(
      builder: (context, vm, _) {
        return CustomTextField(
          controller: viewModel.passwordController,
          label: 'Password',
          hint: 'Enter your password',
          prefixIcon: Icons.lock_outline,
          isPassword: true,
        );
      },
    );
  }

  Widget _buildSignupButton(BuildContext context) {
    return Selector<SignupViewModel, bool>(
      selector: (_, viewModel) => viewModel.isLoading,
      builder: (context, isLoading, _) {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : () => _handleSignup(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryBlue,
              foregroundColor: Colors.white,
              disabledBackgroundColor: AppTheme.borderColor,
              disabledForegroundColor: AppTheme.textSecondary,
              elevation: 0,
              shadowColor: Colors.transparent,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              textStyle: GoogleFonts.inter(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoading) ...[
                  SizedBox(
                    width: 20.w,
                    height: 20.h,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.w,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Text('Creating Account...'),
                ] else ...[
                  Text('Create Account'),
                  SizedBox(width: 8.w),
                  Icon(Icons.arrow_forward, size: 18.sp),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Sign In',
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                ),
              ],
            ),
          ],
        )
        .animate()
        .fadeIn(delay: 1200.ms, duration: 600.ms)
        .slideY(begin: 0.2, end: 0);
  }

  void _handleSignup(BuildContext context) {
    final viewModel = context.read<SignupViewModel>();

    viewModel.signup(
      onSuccess: (success) {
        CustomSnackBar.success(
          context: context,
          message: success.message ?? '',
        );
        CommonFunctions().navigate(
          destination: EmailVerificationView(email: viewModel.email),
          context: context,
        );
      },
      onError: (error) {
        CustomSnackBar.error(
          context: context,
          message: error.message ?? 'Signup failed. Please try again.',
        );
      },
    );
  }
}

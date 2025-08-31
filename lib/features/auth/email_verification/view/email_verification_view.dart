import 'package:ams/shared/packages/packages.dart';

class EmailVerificationView extends StatelessWidget {
  final String? email;

  const EmailVerificationView({super.key, this.email});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          EmailVerificationViewModel(
              emailVerificationUseCaseWithValidationImp,
              resendCodeRepoImpl,
            )
            ..setEmail(email ?? '')
            ..sendEmailCode(
              onSuccess: (ResultWrapper res) {
                CustomSnackBar.success(
                  context: context,
                  message: res.message ?? 'Email code sent successfully!',
                );
              },
              onError: (ResultWrapper res) {
                CustomSnackBar.error(
                  context: context,
                  message: res.message ?? 'Email code sending failed!',
                );
              },
            ),
      child: EmailVerificationViewContent(),
    );
  }
}

class EmailVerificationViewContent extends StatelessWidget {
  const EmailVerificationViewContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Verify Email'),
        backgroundColor: AppTheme.backgroundColor,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 40.h),
              _buildHeader(context),
              SizedBox(height: 32.h),
              _buildVerificationCard(context),
              SizedBox(height: 24.h),
              _buildResendSection(context),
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
            Icons.mark_email_read_outlined,
            size: 40.sp,
            color: Colors.white,
          ),
        ).animate().scale(
          delay: 200.ms,
          duration: 600.ms,
          curve: Curves.elasticOut,
        ),
        SizedBox(height: 24.h),
        Text(
              'Verify Your Email',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            )
            .animate()
            .fadeIn(delay: 400.ms, duration: 600.ms)
            .slideY(begin: 0.3, end: 0),
        SizedBox(height: 8.h),
        Consumer<EmailVerificationViewModel>(
              builder: (context, viewModel, _) {
                return Text(
                  'We sent a 6-digit code to\n${viewModel.email}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                );
              },
            )
            .animate()
            .fadeIn(delay: 600.ms, duration: 600.ms)
            .slideY(begin: 0.3, end: 0),
      ],
    );
  }

  Widget _buildVerificationCard(BuildContext context) {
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
                _buildVerificationCodeField(context),
                SizedBox(height: 32.h),
                _buildVerifyButton(context),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(delay: 800.ms, duration: 600.ms)
        .slideY(begin: 0.3, end: 0);
  }

  Widget _buildVerificationCodeField(BuildContext context) {
    final viewModel = context.read<EmailVerificationViewModel>();
    return CustomTextField(
      controller: viewModel.verificationCodeController,
      label: 'Verification Code',
      hint: 'Enter 6-digit code',
      prefixIcon: Icons.security_outlined,
      keyboardType: TextInputType.number,
      textCapitalization: TextCapitalization.none,
    );
  }

  Widget _buildVerifyButton(BuildContext context) {
    return Selector<EmailVerificationViewModel, bool>(
      selector: (_, viewModel) => viewModel.isLoading,
      builder: (context, isLoading, _) {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : () => _handleVerification(context),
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
                  Text('Verifying...'),
                ] else ...[
                  Text('Verify Email'),
                  SizedBox(width: 8.w),
                  Icon(Icons.verified_outlined, size: 18.sp),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildResendSection(BuildContext context) {
    return Column(
          children: [
            Text(
              "Didn't receive the code?",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppTheme.textSecondary),
            ),
            SizedBox(height: 8.h),
            Selector<EmailVerificationViewModel, bool>(
              builder: (_, sendingCode, _) {
                return TextButton(
                  onPressed: sendingCode
                      ? null
                      : () {
                          final viewModel = context
                              .read<EmailVerificationViewModel>();
                          viewModel.clearVerificationCode();
                          viewModel.sendEmailCode(
                            onSuccess: (ResultWrapper res) {
                              CustomSnackBar.success(
                                context: context,
                                message:
                                    res.message ??
                                    'Email code sent successfully!',
                              );
                            },
                            onError: (ResultWrapper res) {
                              CustomSnackBar.error(
                                context: context,
                                message:
                                    res.message ?? 'Email code sending failed!',
                              );
                            },
                          );
                        },
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    sendingCode ? 'Sending...' : 'Resend Code',
                    style: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                );
              },
              selector: (_, vm) => vm.isSendingCode,
            ),
          ],
        )
        .animate()
        .fadeIn(delay: 1000.ms, duration: 600.ms)
        .slideY(begin: 0.2, end: 0);
  }

  void _handleVerification(BuildContext context) {
    final viewModel = context.read<EmailVerificationViewModel>();

    viewModel.verifyEmail(
      onSuccess: (result) {
        CustomSnackBar.success(
          context: context,
          message: result.message ?? 'Email verified successfully!',
        );

        CommonFunctions().navigatePush(
          destination: HomeView(),
          context: context,
        );
      },
      onError: (error) {
        CustomSnackBar.error(
          context: context,
          message: error.message ?? 'Verification failed. Please try again.',
        );
      },
    );
  }
}

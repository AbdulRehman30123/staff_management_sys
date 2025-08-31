import 'package:ams/shared/packages/packages.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function()? onTap;
  final bool readOnly;
  final int? maxLines;
  final bool enabled;
  final String? errorText;
  final TextCapitalization textCapitalization;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.maxLines = 1,
    this.enabled = true,
    this.errorText,
    this.textCapitalization = TextCapitalization.none,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isPasswordVisible = false;
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: Text(
            widget.label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: widget.enabled
                  ? AppTheme.textPrimary
                  : AppTheme.textSecondary,
            ),
          ),
        ),

        // Text Field
        Focus(
          onFocusChange: (hasFocus) {
            setState(() {
              _isFocused = hasFocus;
            });
          },
          child: TextFormField(
            controller: widget.controller,
            obscureText: widget.isPassword
                ? !_isPasswordVisible
                : widget.obscureText,
            keyboardType: widget.keyboardType,
            validator: widget.validator,
            onChanged: widget.onChanged,
            onTap: widget.onTap,
            readOnly: widget.readOnly,
            maxLines: widget.maxLines,
            enabled: widget.enabled,
            textCapitalization: widget.textCapitalization,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: widget.enabled
                  ? AppTheme.textPrimary
                  : AppTheme.textSecondary,
            ),
            decoration: InputDecoration(
              hintText: widget.hint ?? widget.label,
              errorText: widget.errorText,

              // Prefix Icon
              prefixIcon: widget.prefixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(left: 12.w, right: 8.w),
                      child: Icon(
                        widget.prefixIcon,
                        size: 20.sp,
                        color: _isFocused
                            ? AppTheme.primaryBlue
                            : AppTheme.textSecondary,
                      ),
                    )
                  : null,

              // Suffix Icon
              suffixIcon: widget.isPassword
                  ? Padding(
                      padding: EdgeInsets.only(right: 12.w),
                      child: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          size: 20.sp,
                          color: AppTheme.textSecondary,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                    )
                  : widget.suffixIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(right: 12.w),
                      child: Icon(
                        widget.suffixIcon,
                        size: 20.sp,
                        color: _isFocused
                            ? AppTheme.primaryBlue
                            : AppTheme.textSecondary,
                      ),
                    )
                  : null,

              // Enhanced border styling
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: widget.errorText != null
                      ? AppTheme.errorColor
                      : AppTheme.borderColor,
                  width: 1.5.w,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: widget.errorText != null
                      ? AppTheme.errorColor
                      : AppTheme.borderColor,
                  width: 1.5.w,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: widget.errorText != null
                      ? AppTheme.errorColor
                      : AppTheme.primaryBlue,
                  width: 2.w,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: AppTheme.errorColor,
                  width: 1.5.w,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: AppTheme.errorColor, width: 2.w),
              ),

              // Enhanced fill color based on state
              fillColor: widget.enabled
                  ? _isFocused
                        ? AppTheme.cardColor
                        : AppTheme.cardColor
                  : AppTheme.backgroundColor,
            ),
          ),
        ),
      ],
    );
  }
}

// Specialized Email Field
class EmailTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final String? errorText;

  const EmailTextField({
    Key? key,
    required this.controller,
    this.validator,
    this.onChanged,
    this.errorText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: 'Email Address',
      hint: 'Enter your email',
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      textCapitalization: TextCapitalization.none,
      validator: validator ?? _defaultEmailValidator,
      onChanged: onChanged,
      errorText: errorText,
    );
  }

  String? _defaultEmailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  }
}

// Specialized Password Field
class PasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final String? errorText;

  const PasswordTextField({
    Key? key,
    required this.controller,
    this.label = 'Password',
    this.validator,
    this.onChanged,
    this.errorText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: controller,
      label: label,
      hint: 'Enter your password',
      prefixIcon: Icons.lock_outline,
      isPassword: true,
      validator: validator ?? _defaultPasswordValidator,
      onChanged: onChanged,
      errorText: errorText,
    );
  }

  String? _defaultPasswordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }
}

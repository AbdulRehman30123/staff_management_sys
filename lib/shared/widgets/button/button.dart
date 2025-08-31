import 'package:ams/shared/packages/packages.dart';

enum ButtonType { primary, secondary, outline, text, danger }

enum ButtonSize { small, medium, large }

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final ButtonSize size;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = true,
    this.backgroundColor,
    this.foregroundColor,
    this.borderRadius,
    this.padding,
  }) : super(key: key);

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      _animationController.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  void _handleTapCancel() {
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: _buildButton(context),
          );
        },
      ),
    );
  }

  Widget _buildButton(BuildContext context) {
    final colors = _getButtonColors();
    final sizes = _getButtonSizes();

    Widget buttonChild = Row(
      mainAxisSize: widget.isFullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.isLoading) ...[
          SizedBox(
            width: sizes.iconSize,
            height: sizes.iconSize,
            child: CircularProgressIndicator(
              strokeWidth: 2.w,
              valueColor: AlwaysStoppedAnimation<Color>(colors.foreground),
            ),
          ),
          SizedBox(width: 12.w),
        ] else if (widget.icon != null) ...[
          Icon(widget.icon, size: sizes.iconSize, color: colors.foreground),
          SizedBox(width: 12.w),
        ],
        Flexible(
          child: Text(
            widget.text,
            style: GoogleFonts.inter(
              fontSize: sizes.fontSize,
              fontWeight: FontWeight.w600,
              color: colors.foreground,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );

    if (widget.type == ButtonType.text) {
      return TextButton(
        onPressed: widget.isLoading ? null : widget.onPressed,
        style: TextButton.styleFrom(
          foregroundColor: colors.foreground,
          padding: widget.padding ?? sizes.padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12.r),
          ),
        ),
        child: buttonChild,
      );
    }

    if (widget.type == ButtonType.outline) {
      return OutlinedButton(
        onPressed: widget.isLoading ? null : widget.onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.foreground,
          side: BorderSide(
            color: colors.border ?? AppTheme.borderColor,
            width: 1.5.w,
          ),
          padding: widget.padding ?? sizes.padding,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12.r),
          ),
        ),
        child: buttonChild,
      );
    }

    return ElevatedButton(
      onPressed: widget.isLoading ? null : widget.onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: colors.background,
        foregroundColor: colors.foreground,
        disabledBackgroundColor: AppTheme.borderColor,
        disabledForegroundColor: AppTheme.textSecondary,
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: widget.padding ?? sizes.padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius ?? 12.r),
        ),
      ),
      child: buttonChild,
    );
  }

  _ButtonColors _getButtonColors() {
    switch (widget.type) {
      case ButtonType.primary:
        return _ButtonColors(
          background: widget.backgroundColor ?? AppTheme.primaryBlue,
          foreground: widget.foregroundColor ?? Colors.white,
        );
      case ButtonType.secondary:
        return _ButtonColors(
          background: widget.backgroundColor ?? AppTheme.lightBlue,
          foreground: widget.foregroundColor ?? Colors.white,
        );
      case ButtonType.outline:
        return _ButtonColors(
          background: Colors.transparent,
          foreground: widget.foregroundColor ?? AppTheme.primaryBlue,
          border: widget.backgroundColor ?? AppTheme.primaryBlue,
        );
      case ButtonType.text:
        return _ButtonColors(
          background: Colors.transparent,
          foreground: widget.foregroundColor ?? AppTheme.primaryBlue,
        );
      case ButtonType.danger:
        return _ButtonColors(
          background: widget.backgroundColor ?? AppTheme.errorColor,
          foreground: widget.foregroundColor ?? Colors.white,
        );
    }
  }

  _ButtonSizes _getButtonSizes() {
    switch (widget.size) {
      case ButtonSize.small:
        return _ButtonSizes(
          fontSize: 14.sp,
          iconSize: 16.sp,
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        );
      case ButtonSize.medium:
        return _ButtonSizes(
          fontSize: 16.sp,
          iconSize: 18.sp,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 24.w),
        );
      case ButtonSize.large:
        return _ButtonSizes(
          fontSize: 18.sp,
          iconSize: 20.sp,
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 32.w),
        );
    }
  }
}

class _ButtonColors {
  final Color background;
  final Color foreground;
  final Color? border;

  _ButtonColors({
    required this.background,
    required this.foreground,
    this.border,
  });
}

class _ButtonSizes {
  final double fontSize;
  final double iconSize;
  final EdgeInsetsGeometry padding;

  _ButtonSizes({
    required this.fontSize,
    required this.iconSize,
    required this.padding,
  });
}

// Convenience constructors for common button types
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;
  final ButtonSize size;

  const PrimaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = true,
    this.size = ButtonSize.medium,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.primary,
      icon: icon,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      size: size,
    );
  }
}

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool isFullWidth;
  final ButtonSize size;

  const SecondaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isFullWidth = true,
    this.size = ButtonSize.medium,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.outline,
      icon: icon,
      isLoading: isLoading,
      isFullWidth: isFullWidth,
      size: size,
    );
  }
}

import 'package:flutter/material.dart';
import '../../config/theme/theme.dart';

class CustomButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;

  final Color backgroundColor;
  final Color disabledColor;
  final Color borderColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const CustomButton({
    super.key,
    required this.child,
    this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.backgroundColor = AppColors.colorPrimary,
    this.disabledColor = Colors.grey,
    this.borderColor = Colors.transparent,
    this.borderRadius = 12,
    this.padding = const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
  });

  @override
  Widget build(BuildContext context) {
    final buttonColor = isEnabled ? backgroundColor : disabledColor;

    return GestureDetector(
      onTap: (isEnabled && !isLoading) ? onPressed : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          border: BoxBorder.all(color: borderColor),
          color: buttonColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: padding,
        alignment: Alignment.center,
        child: isLoading
            ? const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        )
            : child,
      ),
    );
  }
}

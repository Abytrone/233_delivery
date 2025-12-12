import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';

enum AbyButtonVariant { primary, secondary, outline, ghost }

class AbyButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AbyButtonVariant variant;
  final bool isLoading;
  final IconData? icon;
  final double? width;
  final Color? backgroundColor; // Override
  final Color? textColor; // Override

  const AbyButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.variant = AbyButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.width,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: _getStyle(),
        child: isLoading
            ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: _getLoaderColor(),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    text,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Color _getLoaderColor() {
    if (textColor != null) return textColor!;
    switch (variant) {
      case AbyButtonVariant.primary:
        return Colors.black;
      case AbyButtonVariant.secondary:
        return Get.theme.primaryColor;
      case AbyButtonVariant.outline:
        return Get.theme.primaryColor;
      case AbyButtonVariant.ghost:
        return Get.theme.primaryColor;
    }
  }

  ButtonStyle _getStyle() {
    final baseShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(
        12,
      ), // Updated to 12 as per modern look
    );
    const padding = EdgeInsets.symmetric(vertical: 16);

    Color? bg = backgroundColor;
    Color? fg = textColor;
    BorderSide? side;
    double elevation = 0;

    switch (variant) {
      case AbyButtonVariant.primary:
        bg ??= AppTheme.primaryColor;
        fg ??= Colors.black;
        break;
      case AbyButtonVariant.secondary:
        bg ??= AppTheme.primaryColor.withValues(alpha: 0.1);
        fg ??= AppTheme.primaryColor;
        break;
      case AbyButtonVariant.outline:
        bg ??= Colors.transparent;
        fg ??= AppTheme.primaryColor;
        side = BorderSide(color: AppTheme.primaryColor);
        break;
      case AbyButtonVariant.ghost:
        bg ??= Colors.transparent;
        fg ??= AppTheme.primaryColor;
        break;
    }

    return ElevatedButton.styleFrom(
      backgroundColor: bg,
      foregroundColor: fg,
      disabledBackgroundColor: bg.withValues(
        alpha: 0.5,
      ), // ?? Colors.grey.shade300,
      disabledForegroundColor: fg.withValues(
        alpha: 0.5,
      ), // ?? Colors.grey.shade600,
      elevation: elevation,
      shape: baseShape.copyWith(side: side),
      padding: padding,
    );
  }
}

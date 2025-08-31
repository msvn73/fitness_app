import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

enum ButtonType { primary, secondary, outline, text }

/// Özelleştirilebilir buton widget'ı
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final bool isLoading;
  final bool isExpanded;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final double? fontSize;
  final FontWeight? fontWeight;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.isLoading = false,
    this.isExpanded = false,
    this.icon,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    Widget buttonChild = _buildButtonChild(context);
    
    if (isExpanded) {
      buttonChild = SizedBox(
        width: double.infinity,
        child: buttonChild,
      );
    }
    
    if (width != null || height != null) {
      buttonChild = SizedBox(
        width: width,
        height: height,
        child: buttonChild,
      );
    }

    return buttonChild;
  }

  Widget _buildButtonChild(BuildContext context) {
    switch (type) {
      case ButtonType.primary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: textColor ?? AppColors.white,
            padding: padding ?? const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.radiusMedium),
            ),
            elevation: 2,
          ),
          child: _buildContent(context),
        );
        
      case ButtonType.secondary:
        return ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.secondary,
            foregroundColor: textColor ?? AppColors.white,
            padding: padding ?? const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.radiusMedium),
            ),
            elevation: 2,
          ),
          child: _buildContent(context),
        );
        
      case ButtonType.outline:
        return OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            side: BorderSide(
              color: backgroundColor ?? AppColors.primary,
              width: 1.5,
            ),
            padding: padding ?? const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.radiusMedium),
            ),
          ),
          child: _buildContent(context),
        );
        
      case ButtonType.text:
        return TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            padding: padding ?? const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.radiusMedium),
            ),
          ),
          child: _buildContent(context),
        );
    }
  }

  Widget _buildContent(BuildContext context) {
    final theme = Theme.of(context);
    
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            type == ButtonType.outline || type == ButtonType.text
                ? AppColors.primary
                : AppColors.white,
          ),
        ),
      );
    }

    final textWidget = Text(
      text,
      style: theme.textTheme.labelLarge?.copyWith(
        fontSize: fontSize ?? AppConstants.fontMedium,
        fontWeight: fontWeight ?? FontWeight.w600,
        color: _getTextColor(context),
      ),
      textAlign: TextAlign.center,
    );

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: AppConstants.iconMedium,
            color: _getTextColor(context),
          ),
          const SizedBox(width: AppConstants.paddingSmall),
          textWidget,
        ],
      );
    }

    return textWidget;
  }

  Color? _getTextColor(BuildContext context) {
    if (textColor != null) return textColor;
    
    switch (type) {
      case ButtonType.primary:
      case ButtonType.secondary:
        return AppColors.white;
      case ButtonType.outline:
      case ButtonType.text:
        return AppColors.primary;
    }
  }
}

/// Hızlı buton oluşturma metodları
extension CustomButtonExtensions on CustomButton {
  /// Primary buton factory
  static CustomButton primary({
    required String text,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool isExpanded = false,
    IconData? icon,
  }) {
    return CustomButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.primary,
      isLoading: isLoading,
      isExpanded: isExpanded,
      icon: icon,
    );
  }

  /// Secondary buton factory
  static CustomButton secondary({
    required String text,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool isExpanded = false,
    IconData? icon,
  }) {
    return CustomButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.secondary,
      isLoading: isLoading,
      isExpanded: isExpanded,
      icon: icon,
    );
  }

  /// Outline buton factory
  static CustomButton outline({
    required String text,
    required VoidCallback? onPressed,
    bool isLoading = false,
    bool isExpanded = false,
    IconData? icon,
  }) {
    return CustomButton(
      text: text,
      onPressed: onPressed,
      type: ButtonType.outline,
      isLoading: isLoading,
      isExpanded: isExpanded,
      icon: icon,
    );
  }
}

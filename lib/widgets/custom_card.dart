import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

/// Özelleştirilebilir kart widget'ı
class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final double? elevation;
  final BorderRadius? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final double? width;
  final double? height;

  const CustomCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.elevation,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.gradient,
    this.onTap,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    Widget cardContent = Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: gradient == null
            ? (backgroundColor ??
                  (isDarkMode ? AppColors.cardDark : AppColors.cardLight))
            : null,
        gradient: gradient,
        borderRadius:
            borderRadius ?? BorderRadius.circular(AppConstants.radiusMedium),
        border: border,
        boxShadow:
            boxShadow ??
            [
              BoxShadow(
                color: isDarkMode
                    ? AppColors.black.withValues(alpha: 0.3)
                    : AppColors.grey300.withValues(alpha: 0.3),
                blurRadius: elevation ?? 4,
                offset: const Offset(0, 2),
              ),
            ],
      ),
      child: child,
    );

    if (onTap != null) {
      cardContent = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius:
              borderRadius ?? BorderRadius.circular(AppConstants.radiusMedium),
          child: cardContent,
        ),
      );
    }

    return Container(margin: margin, child: cardContent);
  }
}

/// Önceden tanımlanmış kart türleri
extension CustomCardFactories on CustomCard {
  /// Dashboard kartı
  static CustomCard dashboard({
    required Widget child,
    VoidCallback? onTap,
    Color? backgroundColor,
  }) {
    return CustomCard(
      onTap: onTap,
      backgroundColor: backgroundColor,
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      margin: const EdgeInsets.all(AppConstants.paddingSmall),
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      elevation: 3,
      child: child,
    );
  }

  /// Gradient kartı
  static CustomCard gradient({
    required Widget child,
    required List<Color> gradientColors,
    VoidCallback? onTap,
  }) {
    return CustomCard(
      onTap: onTap,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: gradientColors,
      ),
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      margin: const EdgeInsets.all(AppConstants.paddingSmall),
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      elevation: 4,
      child: child,
    );
  }

  /// Listelem kartı
  static CustomCard listItem({required Widget child, VoidCallback? onTap}) {
    return CustomCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
        vertical: AppConstants.paddingSmall,
      ),
      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      elevation: 1,
      child: child,
    );
  }

  /// Kompakt kart
  static CustomCard compact({
    required Widget child,
    VoidCallback? onTap,
    Color? backgroundColor,
  }) {
    return CustomCard(
      onTap: onTap,
      backgroundColor: backgroundColor,
      padding: const EdgeInsets.all(AppConstants.paddingSmall),
      margin: const EdgeInsets.all(AppConstants.paddingSmall / 2),
      borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
      elevation: 2,
      child: child,
    );
  }
}

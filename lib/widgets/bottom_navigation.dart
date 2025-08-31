import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Ana navigasyon için bottom navigation bar
class BottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDarkMode ? AppColors.cardDark : AppColors.white,
        boxShadow: [
          BoxShadow(
            color: isDarkMode
                ? AppColors.black.withValues(alpha: 0.3)
                : AppColors.grey300.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: isDarkMode ? AppColors.grey400 : AppColors.grey500,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Ana Sayfa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center_rounded),
            activeIcon: Icon(Icons.fitness_center_rounded),
            label: 'Antrenman',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_weight_rounded),
            activeIcon: Icon(Icons.monitor_weight_rounded),
            label: 'Kilo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Vücut',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights_rounded),
            activeIcon: Icon(Icons.insights_rounded),
            label: 'Özet',
          ),
        ],
      ),
    );
  }
}

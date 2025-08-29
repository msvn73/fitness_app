import 'package:flutter/material.dart';
import '../widgets/bottom_navigation.dart';
import 'home_screen.dart';
import 'workout_screen.dart';
import 'weight_tracking_screen.dart';
import 'body_measurement_screen.dart';
import 'progress_screen.dart';

/// Ana ekran - Bottom navigation ile diğer ekranları yönetir
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(onNavigateToTab: _onTabTapped),
      const WorkoutScreen(),
      const WeightTrackingScreen(),
      const BodyMeasurementScreen(),
      const ProgressScreen(),
    ];
  }

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}

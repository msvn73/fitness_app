/// Uygulama genelinde kullanılacak sabitler
class AppConstants {
  // Uygulama bilgileri
  static const String appName = 'Fitness Tracker';
  static const String appVersion = '1.0.0';

  // Padding ve margin değerleri
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border radius değerleri
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;

  // Icon boyutları
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  // Font boyutları
  static const double fontSmall = 12.0;
  static const double fontMedium = 14.0;
  static const double fontLarge = 16.0;
  static const double fontXLarge = 18.0;
  static const double fontXXLarge = 24.0;
  static const double fontTitle = 28.0;

  // Animasyon süreleri (milisaniye)
  static const int animationFast = 200;
  static const int animationMedium = 300;
  static const int animationSlow = 500;

  // Database constants
  static const String databaseName = 'fitness_tracker.db';
  static const int databaseVersion = 1;

  // Table names
  static const String workoutTable = 'workouts';
  static const String exerciseTable = 'exercises';
  static const String weightRecordTable = 'weight_records';
  static const String bodyMeasurementTable = 'body_measurements';
  static const String workoutSessionTable = 'workout_sessions';

  // Navigation routes
  static const String homeRoute = '/home';
  static const String workoutRoute = '/workout';
  static const String weightTrackingRoute = '/weight-tracking';
  static const String bodyMeasurementRoute = '/body-measurement';
  static const String progressRoute = '/progress';
  static const String settingsRoute = '/settings';

  // SharedPreferences keys
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String firstLaunchKey = 'first_launch';
  static const String userNameKey = 'user_name';
  static const String userHeightKey = 'user_height';
  static const String userWeightKey = 'user_weight';

  // Motivational quotes
  static const String motivationalQuotesPath =
      'assets/data/motivational_quotes.json';
}

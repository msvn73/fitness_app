import 'dart:developer';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../config/supabase_config.dart';

class SupabaseService {
  static const String _supabaseUrl = SupabaseConfig.url;
  static const String _supabaseAnonKey = SupabaseConfig.anonKey;

  static SupabaseClient get client => Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: _supabaseUrl,
      anonKey: _supabaseAnonKey,
      authOptions: const FlutterAuthClientOptions(autoRefreshToken: true),
    );

    final prefs = await SharedPreferences.getInstance();
    var deviceId = prefs.getString('device_id') ?? const Uuid().v4();
    await prefs.setString('device_id', deviceId);

    final auth = Supabase.instance.client.auth;

    if (auth.currentSession == null) {
      await auth.signInAnonymously();
    }

    final user = auth.currentUser;
    if (user != null) {
      final meta = user.userMetadata ?? {};
      if (meta['device_id'] != deviceId) {
        await auth.updateUser(UserAttributes(data: {'device_id': deviceId}));
      }

      // Create or update profile
      try {
        await Supabase.instance.client
            .from(SupabaseConfig.profilesTable)
            .upsert({
              'user_id': user.id,
              'device_id': deviceId,
              'updated_at': DateTime.now().toIso8601String(),
            }, onConflict: 'user_id');
      } catch (e) {
        // Handle error - table might not exist yet
        log('Profile creation error: $e');
      }

      log('Supabase initialized user_id=${user.id} device_id=$deviceId');
    }
  }

  // Workout methods
  static Future<List<Map<String, dynamic>>> getWorkouts() async {
    try {
      final userId = client.auth.currentUser?.id;
      if (userId == null) return [];

      final response = await client
          .from(SupabaseConfig.workoutsTable)
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      log('Error getting workouts: $e');
      return [];
    }
  }

  static Future<void> saveWorkout(Map<String, dynamic> workout) async {
    try {
      await client.from(SupabaseConfig.workoutsTable).insert({
        ...workout,
        'user_id': client.auth.currentUser?.id,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      log('Error saving workout: $e');
    }
  }

  // Weight tracking methods
  static Future<List<Map<String, dynamic>>> getWeightRecords() async {
    try {
      final userId = client.auth.currentUser?.id;
      if (userId == null) return [];

      final response = await client
          .from(SupabaseConfig.weightRecordsTable)
          .select()
          .eq('user_id', userId)
          .order('date', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      log('Error getting weight records: $e');
      return [];
    }
  }

  static Future<void> saveWeightRecord(Map<String, dynamic> record) async {
    try {
      await client.from(SupabaseConfig.weightRecordsTable).insert({
        ...record,
        'user_id': client.auth.currentUser?.id,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      log('Error saving weight record: $e');
    }
  }

  // Body measurement methods
  static Future<List<Map<String, dynamic>>> getBodyMeasurements() async {
    try {
      final userId = client.auth.currentUser?.id;
      if (userId == null) return [];

      final response = await client
          .from(SupabaseConfig.bodyMeasurementsTable)
          .select()
          .eq('user_id', userId)
          .order('date', ascending: false);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      log('Error getting body measurements: $e');
      return [];
    }
  }

  static Future<void> saveBodyMeasurement(
    Map<String, dynamic> measurement,
  ) async {
    try {
      await client.from(SupabaseConfig.bodyMeasurementsTable).insert({
        ...measurement,
        'user_id': client.auth.currentUser?.id,
        'created_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      log('Error saving body measurement: $e');
    }
  }
}

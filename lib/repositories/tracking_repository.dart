import 'package:supabase_flutter/supabase_flutter.dart';

class TrackingRepository {
  static final SupabaseClient _sb = Supabase.instance.client;

  static Future<void> addWeightRecord({
    required double weightKg,
    required DateTime date,
  }) async {
    await _sb.from('weight_records').insert({
      'recorded_at': DateTime(
        date.year,
        date.month,
        date.day,
      ).toIso8601String(),
      'weight_kg': weightKg,
    });
  }

  static Future<void> addBodyMeasurement({
    required String
    bodyPart, // örn: 'Göğüs','Bel','Kol','Kalça','Bacak','Boyun','Omuz','Bilek'
    required double valueCm,
    required DateTime date,
  }) async {
    await _sb.from('body_measurements').insert({
      'body_part': bodyPart,
      'value_cm': valueCm,
      'recorded_at': DateTime(
        date.year,
        date.month,
        date.day,
      ).toIso8601String(),
    });
  }

  /// Son X günün vücut ağırlığı geçmişini getirir
  static Future<List<Map<String, dynamic>>> getBodyWeightHistory({
    int days = 60,
  }) async {
    final from = DateTime.now().subtract(Duration(days: days));
    final rows = await _sb
        .from('weight_records')
        .select('recorded_at, weight_kg')
        .gte('recorded_at', from.toIso8601String())
        .order('recorded_at');
    return List<Map<String, dynamic>>.from(rows);
  }

  /// Son X günün vücut ölçümleri geçmişini getirir
  static Future<List<Map<String, dynamic>>> getBodyMeasurementHistory({
    int days = 30,
  }) async {
    final from = DateTime.now().subtract(Duration(days: days));
    final rows = await _sb
        .from('body_measurements')
        .select('body_part, value_cm, recorded_at')
        .gte('recorded_at', from.toIso8601String())
        .order('recorded_at');
    return List<Map<String, dynamic>>.from(rows);
  }

  /// Son X günün egzersiz ağırlıkları geçmişini getirir
  static Future<List<Map<String, dynamic>>> getExerciseWeightHistory({
    int days = 30,
  }) async {
    final from = DateTime.now().subtract(Duration(days: days));
    final rows = await _sb
        .from('exercise_sets')
        .select('exercise_id, weight_kg, recorded_at')
        .gte('recorded_at', from.toIso8601String())
        .order('recorded_at');
    return List<Map<String, dynamic>>.from(rows);
  }
}

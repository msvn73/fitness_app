import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/workout.dart';
import '../models/exercise.dart';

class WorkoutRepository {
  static final SupabaseClient _sb = Supabase.instance.client;

  /// Belirli bir tarih için antrenmanları getirir
  static Future<List<Workout>> getWorkoutsByDate(DateTime date) async {
    try {
      final dateStr = DateTime(
        date.year,
        date.month,
        date.day,
      ).toIso8601String();
      final response = await _sb
          .from('workouts')
          .select('''
            id,
            name,
            description,
            date,
            workout_exercises!inner(
              id,
              exercise_id,
              sets,
              reps,
              weight_kg,
              rest_seconds,
              exercises!inner(
                id,
                name,
                category,
                description,
                target_muscles
              )
            )
          ''')
          .eq('date', dateStr)
          .order('created_at');

      List<Workout> workouts = [];
      for (var workoutData in response) {
        List<WorkoutExercise> exercises = [];
        for (var exData in workoutData['workout_exercises']) {
          final exercise = Exercise(
            id: exData['exercises']['id'],
            name: exData['exercises']['name'],
            category: exData['exercises']['category'],
            description: exData['exercises']['description'] ?? '',
            targetMuscles: (exData['exercises']['target_muscles'] as List<dynamic>?)?.cast<String>() ?? ['Genel'],
            difficulty: 'Orta',
            icon: Icons.fitness_center,
            instructions: '',
          );

          exercises.add(
            WorkoutExercise(
              exercise: exercise,
              sets: List.generate(
                exData['sets'] ?? 3,
                (index) => WorkoutSet(
                  reps: exData['reps'] ?? 10,
                  weight: (exData['weight_kg'] ?? 20.0).toDouble(),
                ),
              ),
            ),
          );
        }

        workouts.add(
          Workout(
            id: workoutData['id'],
            name: workoutData['name'],
            date: DateTime.parse(workoutData['date']),
            exercises: exercises,
          ),
        );
      }

      return workouts;
    } catch (e) {
      // Error getting workouts: $e
      return [];
    }
  }

  /// Yeni antrenman ekler
  static Future<bool> addWorkout({
    required String name,
    required String description,
    required DateTime date,
    required List<String> exerciseIds,
  }) async {
    try {
      final dateStr = DateTime(
        date.year,
        date.month,
        date.day,
      ).toIso8601String();

      // Önce workout'u oluştur
      final workoutResponse = await _sb
          .from('workouts')
          .insert({'name': name, 'description': description, 'date': dateStr})
          .select()
          .single();

      final workoutId = workoutResponse['id'];

      // Sonra egzersizleri ekle
      List<Map<String, dynamic>> workoutExercises = [];
      for (String exerciseId in exerciseIds) {
        workoutExercises.add({
          'workout_id': workoutId,
          'exercise_id': exerciseId,
          'sets': 3,
          'reps': 10,
          'weight_kg': 20.0,
          'rest_seconds': 60,
        });
      }

      if (workoutExercises.isNotEmpty) {
        await _sb.from('workout_exercises').insert(workoutExercises);
      }

      return true;
    } catch (e) {
      // Error adding workout: $e
      return false;
    }
  }

  /// Antrenmanı siler
  static Future<bool> deleteWorkout(String workoutId) async {
    try {
      // Önce workout_exercises'ı sil
      await _sb.from('workout_exercises').delete().eq('workout_id', workoutId);

      // Sonra workout'u sil
      await _sb.from('workouts').delete().eq('id', workoutId);

      return true;
    } catch (e) {
      // Error deleting workout: $e
      return false;
    }
  }

  /// Egzersizi antrenman programına ekler
  static Future<bool> addExerciseToWorkout({
    required String workoutId,
    required String exerciseId,
    int sets = 3,
    int reps = 10,
    double weightKg = 20.0,
    int restSeconds = 60,
  }) async {
    try {
      await _sb.from('workout_exercises').insert({
        'workout_id': workoutId,
        'exercise_id': exerciseId,
        'sets': sets,
        'reps': reps,
        'weight_kg': weightKg,
        'rest_seconds': restSeconds,
      });
      return true;
    } catch (e) {
      // Error adding exercise to workout: $e
      return false;
    }
  }

  /// Egzersizi antrenman programından çıkarır
  static Future<bool> removeExerciseFromWorkout({
    required String workoutId,
    required String exerciseId,
  }) async {
    try {
      await _sb
          .from('workout_exercises')
          .delete()
          .eq('workout_id', workoutId)
          .eq('exercise_id', exerciseId);
      return true;
    } catch (e) {
      // Error removing exercise from workout: $e
      return false;
    }
  }

  /// Bu haftanın antrenmanlarını getirir
  static Future<List<Workout>> getThisWeekWorkouts() async {
    try {
      final now = DateTime.now();
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));

      final response = await _sb
          .from('workouts')
          .select('''
            id,
            name,
            description,
            date,
            workout_exercises!inner(
              id,
              exercise_id,
              sets,
              reps,
              weight_kg,
              rest_seconds,
              exercises!inner(
                id,
                name,
                category,
                description,
                target_muscles
              )
            )
          ''')
          .gte('date', startOfWeek.toIso8601String())
          .lte('date', endOfWeek.toIso8601String())
          .order('date');

      List<Workout> workouts = [];
      for (var workoutData in response) {
        List<WorkoutExercise> exercises = [];
        for (var exData in workoutData['workout_exercises']) {
          final exercise = Exercise(
            id: exData['exercises']['id'],
            name: exData['exercises']['name'],
            category: exData['exercises']['category'],
            description: exData['exercises']['description'] ?? '',
            targetMuscles: (exData['exercises']['target_muscles'] as List<dynamic>?)?.cast<String>() ?? ['Genel'],
            difficulty: 'Orta',
            icon: Icons.fitness_center,
            instructions: '',
          );

          exercises.add(
            WorkoutExercise(
              exercise: exercise,
              sets: List.generate(
                exData['sets'] ?? 3,
                (index) => WorkoutSet(
                  reps: exData['reps'] ?? 10,
                  weight: (exData['weight_kg'] ?? 20.0).toDouble(),
                ),
              ),
            ),
          );
        }

        workouts.add(
          Workout(
            id: workoutData['id'],
            name: workoutData['name'],
            date: DateTime.parse(workoutData['date']),
            exercises: exercises,
          ),
        );
      }

      return workouts;
    } catch (e) {
      // Error getting week workouts: $e
      return [];
    }
  }
}

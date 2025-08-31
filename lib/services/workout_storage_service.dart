import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/workout.dart';
import '../models/exercise.dart';

class WorkoutStorageService {
  static const String _workoutsKey = 'stored_workouts';

  /// Tüm antrenmanları SharedPreferences'a kaydet
  static Future<void> saveWorkouts(List<Workout> workouts) async {
    final prefs = await SharedPreferences.getInstance();
    final workoutDataList = workouts
        .map((workout) => _workoutToMap(workout))
        .toList();
    final jsonString = jsonEncode(workoutDataList);
    await prefs.setString(_workoutsKey, jsonString);
  }

  /// Tüm antrenmanları SharedPreferences'dan yükle
  static Future<List<Workout>> loadWorkouts() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_workoutsKey);

    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> workoutDataList = jsonDecode(jsonString);
      return workoutDataList.map((data) => _mapToWorkout(data)).toList();
    } catch (e) {
      // Error loading workouts: $e
      return [];
    }
  }

  /// Belirli bir tarih için antrenmanları getir
  static Future<List<Workout>> getWorkoutsForDate(DateTime date) async {
    final allWorkouts = await loadWorkouts();
    return allWorkouts.where((workout) {
      return workout.date.year == date.year &&
          workout.date.month == date.month &&
          workout.date.day == date.day;
    }).toList();
  }

  /// Yeni antrenman ekle
  static Future<void> addWorkout(Workout workout) async {
    final allWorkouts = await loadWorkouts();
    allWorkouts.add(workout);
    await saveWorkouts(allWorkouts);
  }

  /// Antrenmanı güncelle
  static Future<void> updateWorkout(Workout updatedWorkout) async {
    final allWorkouts = await loadWorkouts();
    final index = allWorkouts.indexWhere((w) => w.id == updatedWorkout.id);
    if (index != -1) {
      allWorkouts[index] = updatedWorkout;
      await saveWorkouts(allWorkouts);
    }
  }

  /// Antrenmanı sil
  static Future<void> deleteWorkout(String workoutId) async {
    final allWorkouts = await loadWorkouts();
    allWorkouts.removeWhere((w) => w.id == workoutId);
    await saveWorkouts(allWorkouts);
  }

  /// Workout'u Map'e çevir (JSON serializasyonu için)
  static Map<String, dynamic> _workoutToMap(Workout workout) {
    return {
      'id': workout.id,
      'name': workout.name,
      'date': workout.date.toIso8601String(),
      'duration': workout.duration,
      'isCompleted': workout.isCompleted,
      'notes': workout.notes,
      'category': workout.category,
      'exercises': workout.exercises
          .map(
            (exercise) => {
              'exercise': {
                'id': exercise.exercise.id,
                'name': exercise.exercise.name,
                'category': exercise.exercise.category,
                'description': exercise.exercise.description,
                'targetMuscles': exercise.exercise.targetMuscles,
                'difficulty': exercise.exercise.difficulty,
                'instructions': exercise.exercise.instructions,
              },
              'sets': exercise.sets
                  .map(
                    (set) => {
                      'reps': set.reps,
                      'weight': set.weight,
                      'duration': set.duration,
                      'isCompleted': set.isCompleted,
                    },
                  )
                  .toList(),
              'notes': exercise.notes,
            },
          )
          .toList(),
    };
  }

  /// Map'i Workout'a çevir (JSON deserializasyonu için)
  static Workout _mapToWorkout(Map<String, dynamic> data) {
    return Workout(
      id: data['id'],
      name: data['name'],
      date: DateTime.parse(data['date']),
      duration: data['duration'] ?? 0,
      isCompleted: data['isCompleted'] ?? false,
      notes: data['notes'] ?? '',
      category: data['category'] ?? 'Genel',
      exercises: (data['exercises'] as List).map((exerciseData) {
        final exerciseInfo = exerciseData['exercise'];
        final exercise = Exercise(
          id: exerciseInfo['id'],
          name: exerciseInfo['name'],
          category: exerciseInfo['category'],
          description: exerciseInfo['description'] ?? '',
          targetMuscles: List<String>.from(exerciseInfo['targetMuscles'] ?? []),
          difficulty: exerciseInfo['difficulty'] ?? 'Orta',
          icon: Icons.fitness_center, // Default icon
          instructions: exerciseInfo['instructions'] ?? '',
        );

        final sets = (exerciseData['sets'] as List).map((setData) {
          return WorkoutSet(
            reps: setData['reps'],
            weight: setData['weight']?.toDouble() ?? 0.0,
            duration: setData['duration'] ?? 0,
            isCompleted: setData['isCompleted'] ?? false,
          );
        }).toList();

        return WorkoutExercise(
          exercise: exercise,
          sets: sets,
          notes: exerciseData['notes'] ?? '',
        );
      }).toList(),
    );
  }
}

import 'exercise.dart';

/// Antrenman seti modeli
class WorkoutSet {
  final int reps;
  final double weight;
  final int duration; // saniye
  final bool isCompleted;

  const WorkoutSet({
    required this.reps,
    required this.weight,
    this.duration = 0,
    this.isCompleted = false,
  });

  WorkoutSet copyWith({
    int? reps,
    double? weight,
    int? duration,
    bool? isCompleted,
  }) {
    return WorkoutSet(
      reps: reps ?? this.reps,
      weight: weight ?? this.weight,
      duration: duration ?? this.duration,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

/// Antrenman egzersizi modeli
class WorkoutExercise {
  final Exercise exercise;
  final List<WorkoutSet> sets;
  final String notes;

  const WorkoutExercise({
    required this.exercise,
    required this.sets,
    this.notes = '',
  });

  WorkoutExercise copyWith({
    Exercise? exercise,
    List<WorkoutSet>? sets,
    String? notes,
  }) {
    return WorkoutExercise(
      exercise: exercise ?? this.exercise,
      sets: sets ?? this.sets,
      notes: notes ?? this.notes,
    );
  }
}

/// Antrenman modeli
class Workout {
  final String id;
  final String name;
  final DateTime date;
  final List<WorkoutExercise> exercises;
  final int duration; // dakika
  final bool isCompleted;
  final String notes;
  final String category;

  const Workout({
    required this.id,
    required this.name,
    required this.date,
    required this.exercises,
    this.duration = 0,
    this.isCompleted = false,
    this.notes = '',
    this.category = 'Genel',
  });

  Workout copyWith({
    String? id,
    String? name,
    DateTime? date,
    List<WorkoutExercise>? exercises,
    int? duration,
    bool? isCompleted,
    String? notes,
    String? category,
  }) {
    return Workout(
      id: id ?? this.id,
      name: name ?? this.name,
      date: date ?? this.date,
      exercises: exercises ?? this.exercises,
      duration: duration ?? this.duration,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      category: category ?? this.category,
    );
  }

  /// Toplam set sayısı
  int get totalSets {
    return exercises.fold(0, (sum, exercise) => sum + exercise.sets.length);
  }

  /// Tamamlanan set sayısı
  int get completedSets {
    return exercises.fold(
      0,
      (sum, exercise) =>
          sum + exercise.sets.where((set) => set.isCompleted).length,
    );
  }

  /// İlerleme yüzdesi
  double get progressPercentage {
    if (totalSets == 0) return 0.0;
    return completedSets / totalSets;
  }
}

/// Antrenman planı modeli
class WorkoutPlan {
  final String id;
  final String name;
  final List<Workout> workouts;
  final String description;
  final int durationWeeks;
  final String difficulty;

  const WorkoutPlan({
    required this.id,
    required this.name,
    required this.workouts,
    this.description = '',
    this.durationWeeks = 4,
    this.difficulty = 'Orta',
  });
}

/// Örnek antrenman verileri
class WorkoutDatabase {
  static List<Workout> sampleWorkouts = [
    Workout(
      id: 'workout_1',
      name: 'Göğüs ve Triceps',
      date: DateTime.now(),
      category: 'Güç',
      exercises: [
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[0], // Push-up
          sets: [
            const WorkoutSet(reps: 12, weight: 0),
            const WorkoutSet(reps: 10, weight: 0),
            const WorkoutSet(reps: 8, weight: 0),
          ],
        ),
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[1], // Bench Press
          sets: [
            const WorkoutSet(reps: 10, weight: 60),
            const WorkoutSet(reps: 8, weight: 65),
            const WorkoutSet(reps: 6, weight: 70),
          ],
        ),
      ],
      duration: 45,
    ),
    Workout(
      id: 'workout_2',
      name: 'Sırt ve Biceps',
      date: DateTime.now().subtract(const Duration(days: 1)),
      category: 'Güç',
      exercises: [
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[5], // Pull-up
          sets: [
            const WorkoutSet(reps: 8, weight: 0),
            const WorkoutSet(reps: 6, weight: 0),
            const WorkoutSet(reps: 5, weight: 0),
          ],
        ),
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[6], // Bent Over Row
          sets: [
            const WorkoutSet(reps: 12, weight: 50),
            const WorkoutSet(reps: 10, weight: 55),
            const WorkoutSet(reps: 8, weight: 60),
          ],
        ),
      ],
      duration: 50,
    ),
    Workout(
      id: 'workout_3',
      name: 'Bacak Günü',
      date: DateTime.now().subtract(const Duration(days: 2)),
      category: 'Güç',
      exercises: [
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[20], // Squats
          sets: [
            const WorkoutSet(reps: 15, weight: 40),
            const WorkoutSet(reps: 12, weight: 45),
            const WorkoutSet(reps: 10, weight: 50),
          ],
        ),
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[21], // Lunges
          sets: [
            const WorkoutSet(reps: 12, weight: 20),
            const WorkoutSet(reps: 10, weight: 25),
            const WorkoutSet(reps: 8, weight: 30),
          ],
        ),
      ],
      duration: 60,
    ),
    Workout(
      id: 'workout_4',
      name: 'Cardio ve Core',
      date: DateTime.now().subtract(const Duration(days: 3)),
      category: 'Kardiyovasküler',
      exercises: [
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[35], // Jumping Jacks
          sets: [
            const WorkoutSet(reps: 30, weight: 0, duration: 60),
            const WorkoutSet(reps: 30, weight: 0, duration: 60),
            const WorkoutSet(reps: 30, weight: 0, duration: 60),
          ],
        ),
        WorkoutExercise(
          exercise: ExerciseDatabase.exercises[28], // Plank
          sets: [
            const WorkoutSet(reps: 1, weight: 0, duration: 30),
            const WorkoutSet(reps: 1, weight: 0, duration: 45),
            const WorkoutSet(reps: 1, weight: 0, duration: 60),
          ],
        ),
      ],
      duration: 30,
    ),
  ];

  /// Tarihe göre antrenmanları getir
  static List<Workout> getWorkoutsByDate(DateTime date) {
    return sampleWorkouts
        .where(
          (workout) =>
              workout.date.day == date.day &&
              workout.date.month == date.month &&
              workout.date.year == date.year,
        )
        .toList();
  }

  /// Bu haftaki antrenmanları getir
  static List<Workout> getThisWeekWorkouts() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return sampleWorkouts
        .where(
          (workout) =>
              workout.date.isAfter(
                startOfWeek.subtract(const Duration(days: 1)),
              ) &&
              workout.date.isBefore(endOfWeek.add(const Duration(days: 1))),
        )
        .toList();
  }

  /// Kategoriye göre antrenmanları getir
  static List<Workout> getWorkoutsByCategory(String category) {
    return sampleWorkouts
        .where((workout) => workout.category == category)
        .toList();
  }
}

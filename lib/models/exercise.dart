import 'package:flutter/material.dart';

/// Egzersiz modeli
class Exercise {
  final String id;
  final String name;
  final String category;
  final String description;
  final List<String> targetMuscles;
  final String difficulty;
  final IconData icon;
  final String instructions;

  const Exercise({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.targetMuscles,
    required this.difficulty,
    required this.icon,
    required this.instructions,
  });
}

/// Antrenman kategorileri
enum ExerciseCategory {
  chest('Göğüs'),
  back('Sırt'),
  shoulders('Omuz'),
  arms('Kol'),
  legs('Bacak'),
  core('Karın'),
  cardio('Kardiyovasküler'),
  fullBody('Tüm Vücut');

  const ExerciseCategory(this.displayName);
  final String displayName;
}

/// Zorluk seviyeleri
enum DifficultyLevel {
  beginner('Başlangıç'),
  intermediate('Orta'),
  advanced('İleri');

  const DifficultyLevel(this.displayName);
  final String displayName;
}

/// 50+ temel fitness hareketleri
class ExerciseDatabase {
  static const List<Exercise> exercises = [
    // Göğüs Egzersizleri
    Exercise(
      id: 'chest_01',
      name: 'Push-up',
      category: 'Göğüs',
      description: 'Klasik şınav hareketi',
      targetMuscles: ['Göğüs', 'Triceps', 'Omuz'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions:
          'Yerde plank pozisyonunda başlayın. Vücudunuzu düz tutarak aşağı yukarı hareket edin.',
    ),
    Exercise(
      id: 'chest_02',
      name: 'Bench Press',
      category: 'Göğüs',
      description: 'Barbell ile göğüs presi',
      targetMuscles: ['Göğüs', 'Triceps', 'Omuz'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions:
          'Sırt üstü yatarak barbelli göğsün üzerinden kaldırın ve indirin.',
    ),
    Exercise(
      id: 'chest_03',
      name: 'Dumbbell Flyes',
      category: 'Göğüs',
      description: 'Dumbbell ile göğüs açma',
      targetMuscles: ['Göğüs', 'Omuz'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Sırt üstü yatarak dumbbelleri yan taraftan açıp kapatın.',
    ),
    Exercise(
      id: 'chest_04',
      name: 'Incline Push-up',
      category: 'Göğüs',
      description: 'Eğimli şınav',
      targetMuscles: ['Göğüs', 'Triceps'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Ayaklarınızı yüksek bir yere koyarak şınav çekin.',
    ),
    Exercise(
      id: 'chest_05',
      name: 'Decline Push-up',
      category: 'Göğüs',
      description: 'Ters eğimli şınav',
      targetMuscles: ['Göğüs', 'Triceps'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Ellerinizi yüksek bir yere koyarak şınav çekin.',
    ),

    // Sırt Egzersizleri
    Exercise(
      id: 'back_01',
      name: 'Pull-up',
      category: 'Sırt',
      description: 'Barfiks hareketi',
      targetMuscles: ['Sırt', 'Biceps'],
      difficulty: 'İleri',
      icon: Icons.fitness_center,
      instructions: 'Bardan asılarak vücudunuzu yukarı çekin.',
    ),
    Exercise(
      id: 'back_02',
      name: 'Bent Over Row',
      category: 'Sırt',
      description: 'Eğilerek çekiş',
      targetMuscles: ['Sırt', 'Biceps'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Öne eğilerek barbelli göğsünüze doğru çekin.',
    ),
    Exercise(
      id: 'back_03',
      name: 'Deadlift',
      category: 'Sırt',
      description: 'Ölü kaldırma',
      targetMuscles: ['Sırt', 'Bacak', 'Glutes'],
      difficulty: 'İleri',
      icon: Icons.fitness_center,
      instructions: 'Barbelli yerden kaldırarak ayağa kalkın.',
    ),
    Exercise(
      id: 'back_04',
      name: 'Lat Pulldown',
      category: 'Sırt',
      description: 'Lat çekiş makinesi',
      targetMuscles: ['Sırt', 'Biceps'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Makine ile başın arkasına doğru çekin.',
    ),
    Exercise(
      id: 'back_05',
      name: 'Superman',
      category: 'Sırt',
      description: 'Superman hareketi',
      targetMuscles: ['Sırt', 'Glutes'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Yüz üstü yatarak kollar ve bacakları kaldırın.',
    ),

    // Omuz Egzersizleri
    Exercise(
      id: 'shoulders_01',
      name: 'Shoulder Press',
      category: 'Omuz',
      description: 'Omuz presi',
      targetMuscles: ['Omuz', 'Triceps'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Dumbbelleri omuz hizasından başın üzerine kaldırın.',
    ),
    Exercise(
      id: 'shoulders_02',
      name: 'Lateral Raises',
      category: 'Omuz',
      description: 'Yanal kaldırma',
      targetMuscles: ['Omuz'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Dumbbelleri yan taraftan omuz hizasına kaldırın.',
    ),
    Exercise(
      id: 'shoulders_03',
      name: 'Front Raises',
      category: 'Omuz',
      description: 'Ön kaldırma',
      targetMuscles: ['Omuz'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Dumbbelleri ön taraftan omuz hizasına kaldırın.',
    ),
    Exercise(
      id: 'shoulders_04',
      name: 'Rear Delt Flyes',
      category: 'Omuz',
      description: 'Arka omuz açma',
      targetMuscles: ['Omuz'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Öne eğilerek dumbbelleri yan taraftan açın.',
    ),
    Exercise(
      id: 'shoulders_05',
      name: 'Pike Push-up',
      category: 'Omuz',
      description: 'Pike şınav',
      targetMuscles: ['Omuz', 'Triceps'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'V pozisyonunda şınav çekin.',
    ),

    // Kol Egzersizleri
    Exercise(
      id: 'arms_01',
      name: 'Bicep Curls',
      category: 'Kol',
      description: 'Biceps kasları için kıvırma',
      targetMuscles: ['Biceps'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Dumbbelleri omuz hizasına kadar kıvırın.',
    ),
    Exercise(
      id: 'arms_02',
      name: 'Tricep Dips',
      category: 'Kol',
      description: 'Triceps için dip hareketi',
      targetMuscles: ['Triceps'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Sandalye kenarında triceps dip hareketi yapın.',
    ),
    Exercise(
      id: 'arms_03',
      name: 'Hammer Curls',
      category: 'Kol',
      description: 'Çekiç kıvırma',
      targetMuscles: ['Biceps', 'Forearms'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Dumbbelleri çekiç tutuşuyla kıvırın.',
    ),
    Exercise(
      id: 'arms_04',
      name: 'Tricep Extensions',
      category: 'Kol',
      description: 'Triceps uzatma',
      targetMuscles: ['Triceps'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Dumbbell ile başın arkasından triceps uzatma yapın.',
    ),
    Exercise(
      id: 'arms_05',
      name: 'Close-Grip Push-up',
      category: 'Kol',
      description: 'Dar tutuşlu şınav',
      targetMuscles: ['Triceps', 'Göğüs'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Eller birbirine yakın şekilde şınav çekin.',
    ),

    // Bacak Egzersizleri
    Exercise(
      id: 'legs_01',
      name: 'Squats',
      category: 'Bacak',
      description: 'Çömelme hareketi',
      targetMuscles: ['Quadriceps', 'Glutes', 'Hamstrings'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Ayaklar omuz genişliğinde çömelerek kalkın.',
    ),
    Exercise(
      id: 'legs_02',
      name: 'Lunges',
      category: 'Bacak',
      description: 'Hamle hareketi',
      targetMuscles: ['Quadriceps', 'Glutes'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Bir ayak öne atarak çömelme hareketi yapın.',
    ),
    Exercise(
      id: 'legs_03',
      name: 'Leg Press',
      category: 'Bacak',
      description: 'Bacak presi makinesi',
      targetMuscles: ['Quadriceps', 'Glutes'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Makine ile bacakları iterek uzatın.',
    ),
    Exercise(
      id: 'legs_04',
      name: 'Calf Raises',
      category: 'Bacak',
      description: 'Baldır kaldırma',
      targetMuscles: ['Calves'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Ayak parmaklarının ucunda yükselip alçalın.',
    ),
    Exercise(
      id: 'legs_05',
      name: 'Romanian Deadlift',
      category: 'Bacak',
      description: 'Romanya ölü kaldırma',
      targetMuscles: ['Hamstrings', 'Glutes'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Bacaklar düz şekilde öne eğilerek kaldırın.',
    ),
    Exercise(
      id: 'legs_06',
      name: 'Bulgarian Split Squats',
      category: 'Bacak',
      description: 'Bulgar split çömelmesi',
      targetMuscles: ['Quadriceps', 'Glutes'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Arka ayak yüksekte tek bacak çömelmesi yapın.',
    ),
    Exercise(
      id: 'legs_07',
      name: 'Wall Sit',
      category: 'Bacak',
      description: 'Duvar oturması',
      targetMuscles: ['Quadriceps', 'Glutes'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Sırt duvarğa dayayarak çömelme pozisyonunda bekleyin.',
    ),

    // Karın Egzersizleri
    Exercise(
      id: 'core_01',
      name: 'Plank',
      category: 'Karın',
      description: 'Plank pozisyonu',
      targetMuscles: ['Core', 'Shoulders'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Ön kol üzerinde vücudu düz tutarak bekleyin.',
    ),
    Exercise(
      id: 'core_02',
      name: 'Crunches',
      category: 'Karın',
      description: 'Karın kası sıkma',
      targetMuscles: ['Abs'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Sırt üstü yatarak göğsü dizlere doğru kaldırın.',
    ),
    Exercise(
      id: 'core_03',
      name: 'Russian Twists',
      category: 'Karın',
      description: 'Rus bükümleri',
      targetMuscles: ['Obliques', 'Core'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Oturur pozisyonda gövdeyi sağa sola çevirin.',
    ),
    Exercise(
      id: 'core_04',
      name: 'Mountain Climbers',
      category: 'Karın',
      description: 'Dağcı hareketi',
      targetMuscles: ['Core', 'Shoulders'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Plank pozisyonunda dizleri göğse doğru çekin.',
    ),
    Exercise(
      id: 'core_05',
      name: 'Bicycle Crunches',
      category: 'Karın',
      description: 'Bisiklet karın hareketi',
      targetMuscles: ['Abs', 'Obliques'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Sırt üstü yatarak karşılıklı dirsek-diz birleştirin.',
    ),
    Exercise(
      id: 'core_06',
      name: 'Dead Bug',
      category: 'Karın',
      description: 'Ölü böcek hareketi',
      targetMuscles: ['Core'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Sırt üstü karşılıklı kol ve bacağı uzatın.',
    ),
    Exercise(
      id: 'core_07',
      name: 'Leg Raises',
      category: 'Karın',
      description: 'Bacak kaldırma',
      targetMuscles: ['Lower Abs'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Sırt üstü yatarak bacakları kaldırıp indirin.',
    ),

    // Kardiyovasküler Egzersizler
    Exercise(
      id: 'cardio_01',
      name: 'Jumping Jacks',
      category: 'Kardiyovasküler',
      description: 'Zıplama hareketi',
      targetMuscles: ['Full Body'],
      difficulty: 'Başlangıç',
      icon: Icons.directions_run,
      instructions: 'Ayakları açıp kapatarak kolları yukarı aşağı sallayın.',
    ),
    Exercise(
      id: 'cardio_02',
      name: 'Burpees',
      category: 'Kardiyovasküler',
      description: 'Burpee hareketi',
      targetMuscles: ['Full Body'],
      difficulty: 'İleri',
      icon: Icons.directions_run,
      instructions: 'Çömel-şınav-zıpla hareketini art arda yapın.',
    ),
    Exercise(
      id: 'cardio_03',
      name: 'High Knees',
      category: 'Kardiyovasküler',
      description: 'Diz kaldırma',
      targetMuscles: ['Legs', 'Core'],
      difficulty: 'Başlangıç',
      icon: Icons.directions_run,
      instructions: 'Yerinde koşarken dizleri yüksek kaldırın.',
    ),
    Exercise(
      id: 'cardio_04',
      name: 'Butt Kickers',
      category: 'Kardiyovasküler',
      description: 'Topuk tekme',
      targetMuscles: ['Hamstrings'],
      difficulty: 'Başlangıç',
      icon: Icons.directions_run,
      instructions: 'Yerinde koşarken topukları kalçaya değdirin.',
    ),
    Exercise(
      id: 'cardio_05',
      name: 'Running',
      category: 'Kardiyovasküler',
      description: 'Koşu',
      targetMuscles: ['Legs', 'Core'],
      difficulty: 'Orta',
      icon: Icons.directions_run,
      instructions: 'Sabit tempoda koşu yapın.',
    ),

    // Tüm Vücut Egzersizleri
    Exercise(
      id: 'fullbody_01',
      name: 'Turkish Get-up',
      category: 'Tüm Vücut',
      description: 'Türk kalkışı',
      targetMuscles: ['Full Body'],
      difficulty: 'İleri',
      icon: Icons.fitness_center,
      instructions: 'Yatar pozisyondan ağırlıkla ayağa kalkın.',
    ),
    Exercise(
      id: 'fullbody_02',
      name: 'Thrusters',
      category: 'Tüm Vücut',
      description: 'İtici hareket',
      targetMuscles: ['Legs', 'Shoulders'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Çömelerek kalkıp dumbbell üst presi yapın.',
    ),
    Exercise(
      id: 'fullbody_03',
      name: 'Man Makers',
      category: 'Tüm Vücut',
      description: 'Adam yapıcı',
      targetMuscles: ['Full Body'],
      difficulty: 'İleri',
      icon: Icons.fitness_center,
      instructions: 'Burpee + push-up + row hareketini birleştirin.',
    ),
    Exercise(
      id: 'fullbody_04',
      name: 'Bear Crawl',
      category: 'Tüm Vücut',
      description: 'Ayı yürüyüşü',
      targetMuscles: ['Full Body'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Dört ayak üzerinde ileriye doğru yürüyün.',
    ),
    Exercise(
      id: 'fullbody_05',
      name: 'Inchworms',
      category: 'Tüm Vücut',
      description: 'Tırtıl hareketi',
      targetMuscles: ['Full Body'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions:
          'Ayakta başlayıp elleri öne atarak plank pozisyonuna geçin.',
    ),

    // Ek Egzersizler (50+ için)
    Exercise(
      id: 'extra_01',
      name: 'Side Plank',
      category: 'Karın',
      description: 'Yan plank',
      targetMuscles: ['Obliques', 'Core'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Yan yatarak vücudu düz tutun.',
    ),
    Exercise(
      id: 'extra_02',
      name: 'Reverse Lunges',
      category: 'Bacak',
      description: 'Ters hamle',
      targetMuscles: ['Quadriceps', 'Glutes'],
      difficulty: 'Başlangıç',
      icon: Icons.fitness_center,
      instructions: 'Bir ayağı geriye atarak çömelme yapın.',
    ),
    Exercise(
      id: 'extra_03',
      name: 'Diamond Push-ups',
      category: 'Kol',
      description: 'Elmas şınav',
      targetMuscles: ['Triceps', 'Göğüs'],
      difficulty: 'İleri',
      icon: Icons.fitness_center,
      instructions: 'Eller elmas şeklinde şınav çekin.',
    ),
    Exercise(
      id: 'extra_04',
      name: 'Jump Squats',
      category: 'Bacak',
      description: 'Zıplamalı çömelme',
      targetMuscles: ['Quadriceps', 'Glutes'],
      difficulty: 'Orta',
      icon: Icons.fitness_center,
      instructions: 'Çömeleden zıplayarak kalkın.',
    ),
    Exercise(
      id: 'extra_05',
      name: 'Box Jumps',
      category: 'Kardiyovasküler',
      description: 'Kutu zıplaması',
      targetMuscles: ['Legs'],
      difficulty: 'Orta',
      icon: Icons.directions_run,
      instructions: 'Yüksek bir kutuya zıplayın.',
    ),
  ];

  /// Kategoriye göre egzersizleri filtrele
  static List<Exercise> getExercisesByCategory(String category) {
    return exercises
        .where((exercise) => exercise.category == category)
        .toList();
  }

  /// Zorluk seviyesine göre egzersizleri filtrele
  static List<Exercise> getExercisesByDifficulty(String difficulty) {
    return exercises
        .where((exercise) => exercise.difficulty == difficulty)
        .toList();
  }

  /// ID'ye göre egzersiz bul
  static Exercise? getExerciseById(String id) {
    try {
      return exercises.firstWhere((exercise) => exercise.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Tüm kategorileri getir
  static List<String> getAllCategories() {
    return exercises.map((e) => e.category).toSet().toList();
  }

  /// Rastgele egzersizler getir
  static List<Exercise> getRandomExercises(int count) {
    final shuffled = List<Exercise>.from(exercises)..shuffle();
    return shuffled.take(count).toList();
  }
}

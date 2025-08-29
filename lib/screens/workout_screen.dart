import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:async';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../models/workout.dart';
import '../models/exercise.dart';

import '../services/workout_storage_service.dart';
import '../widgets/custom_card.dart';

/// Antrenman programları ekranı
class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  List<Workout> _selectedWorkouts = [];

  // Timer durumları
  Timer? _workoutTimer;
  Timer? _restTimer;
  int _workoutSeconds = 0;
  int _restSeconds = 30; // Varsayılan dinlenme süresi
  bool _isWorkoutActive = false;
  bool _isRestActive = false;
  bool _isPaused = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadWorkouts();
  }

  void _loadWorkouts() async {
    // Kalıcı depolamadan antrenmanları yükle
    final storedWorkouts = await WorkoutStorageService.getWorkoutsForDate(
      _selectedDay,
    );

    // Eğer depolanmış antrenman yoksa, dummy data kullan (sadece ilk kullanım için)
    final workouts = storedWorkouts.isEmpty
        ? WorkoutDatabase.getWorkoutsByDate(_selectedDay)
        : storedWorkouts;

    if (mounted) {
      setState(() {
        _selectedWorkouts = workouts;
      });
    }
  }

  @override
  void dispose() {
    _workoutTimer?.cancel();
    _restTimer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Antrenman Programları'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Takvim', icon: Icon(Icons.calendar_today)),
            Tab(text: 'Egzersizler', icon: Icon(Icons.fitness_center)),
            Tab(text: 'Programlar', icon: Icon(Icons.list)),
            Tab(text: 'Timer', icon: Icon(Icons.timer)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildCalendarView(),
          _buildExercisesView(),
          _buildProgramsView(),
          _buildTimerView(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: "workout_fab",
        onPressed: () {
          _showAddWorkoutDialog(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCalendarView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildWeeklyCalendar(),
        Expanded(
          child: _selectedWorkouts.isEmpty
              ? _buildEmptyWorkoutDay()
              : _buildWorkoutList(),
        ),
      ],
    );
  }

  Widget _buildWeeklyCalendar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Text(
            'Bu Hafta',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        // Week Grid - Günler doğrudan tüm sayfayı kaplar
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingMedium,
          ),
          child: Row(
            children: List.generate(7, (index) {
              final weekday = DateTime.monday + index;
              final isSelected = _selectedDay.weekday == weekday;
              final isToday = DateTime.now().weekday == weekday;

              // Check for workout existence
              final today = DateTime.now();
              final daysFromMonday = weekday - DateTime.monday;
              final dayDate = today
                  .subtract(Duration(days: today.weekday - DateTime.monday))
                  .add(Duration(days: daysFromMonday));
              final hasWorkout = WorkoutDatabase.getWorkoutsByDate(
                dayDate,
              ).isNotEmpty;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    // Set selected day to current week's corresponding day
                    final today = DateTime.now();
                    final daysFromMonday = weekday - DateTime.monday;
                    final selectedDate = today
                        .subtract(
                          Duration(days: today.weekday - DateTime.monday),
                        )
                        .add(Duration(days: daysFromMonday));

                    setState(() {
                      _selectedDay = selectedDate;
                    });
                    _loadWorkouts();
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    height: 120,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : isToday
                          ? AppColors.primary.withValues(alpha: 0.3)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: hasWorkout
                            ? AppColors.accent
                            : AppColors.grey300,
                        width: hasWorkout ? 3 : 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _getDayName(weekday),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: isSelected
                                ? AppColors.white
                                : AppColors.grey700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (hasWorkout)
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: AppColors.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildMonthlyCalendar() {
    return TableCalendar<Workout>(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      eventLoader: (day) => WorkoutDatabase.getWorkoutsByDate(day),
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
        _loadWorkouts();
      },
      calendarStyle: CalendarStyle(
        todayDecoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.7),
          shape: BoxShape.circle,
        ),
        selectedDecoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        markerDecoration: const BoxDecoration(
          color: AppColors.accent,
          shape: BoxShape.circle,
        ),
        outsideDaysVisible: false,
      ),
      headerStyle: const HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
      ),
    );
  }

  String _getDayName(int weekday) {
    switch (weekday) {
      case 1:
        return 'Pzt';
      case 2:
        return 'Sal';
      case 3:
        return 'Çar';
      case 4:
        return 'Per';
      case 5:
        return 'Cum';
      case 6:
        return 'Cmt';
      case 7:
        return 'Paz';
      default:
        return '';
    }
  }

  Widget _buildEmptyWorkoutDay() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_available, size: 64, color: AppColors.grey400),
          const SizedBox(height: AppConstants.paddingMedium),
          Text(
            'Bu gün için antrenman yok',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.grey600,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          ElevatedButton.icon(
            onPressed: () => _showAddWorkoutDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Antrenman Ekle'),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutList() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      itemCount: _selectedWorkouts.length,
      itemBuilder: (context, index) {
        final workout = _selectedWorkouts[index];
        return _buildWorkoutCard(workout);
      },
    );
  }

  Widget _buildWorkoutCard(Workout workout) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.fitness_center,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AppConstants.paddingMedium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        workout.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${workout.duration} dakika • ${workout.exercises.length} egzersiz',
                        style: TextStyle(
                          color: AppColors.grey600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // Düzenleme ve Silme Butonları
                PopupMenuButton<String>(
                  onSelected: (value) async {
                    if (value == 'edit') {
                      _showEditWorkoutDialog(workout);
                    } else if (value == 'delete') {
                      _showDeleteConfirmDialog(workout);
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: AppColors.primary),
                          SizedBox(width: 8),
                          Text('Düzenle'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: AppColors.error),
                          SizedBox(width: 8),
                          Text('Sil'),
                        ],
                      ),
                    ),
                  ],
                  child: Icon(Icons.more_vert, color: AppColors.grey600),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: workout.isCompleted
                        ? AppColors.success
                        : AppColors.warning,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    workout.isCompleted ? 'Tamamlandı' : 'Bekliyor',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            ...workout.exercises.map(
              (exercise) => _buildExerciseItem(exercise),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseItem(WorkoutExercise workoutExercise) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            workoutExercise.exercise.icon,
            size: 20,
            color: AppColors.grey600,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              workoutExercise.exercise.name,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Text(
            '${workoutExercise.sets.length} set',
            style: TextStyle(fontSize: 12, color: AppColors.grey600),
          ),
        ],
      ),
    );
  }

  Widget _buildExercisesView() {
    final categories = ExerciseDatabase.getAllCategories();

    return DefaultTabController(
      length: categories.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            tabs: categories.map((category) => Tab(text: category)).toList(),
          ),
          Expanded(
            child: TabBarView(
              children: categories.map((category) {
                final exercises = ExerciseDatabase.getExercisesByCategory(
                  category,
                );
                return ListView.builder(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  itemCount: exercises.length,
                  itemBuilder: (context, index) {
                    final exercise = exercises[index];
                    return _buildExerciseCard(exercise);
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(Exercise exercise) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(exercise.icon, color: AppColors.primary),
        ),
        title: Text(
          exercise.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exercise.description),
            const SizedBox(height: 4),
            Wrap(
              spacing: 4,
              children: exercise.targetMuscles
                  .map(
                    (muscle) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        muscle,
                        style: TextStyle(fontSize: 10, color: AppColors.accent),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: _getDifficultyColor(exercise.difficulty),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            exercise.difficulty,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        onTap: () => _showExerciseDetails(exercise),
      ),
    );
  }

  Widget _buildProgramsView() {
    final thisWeekWorkouts = WorkoutDatabase.getThisWeekWorkouts();

    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      children: [
        Text(
          'Bu Haftaki Antrenmanlar',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.grey900,
          ),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        ...thisWeekWorkouts.map((workout) => _buildWeeklyWorkoutCard(workout)),
        const SizedBox(height: AppConstants.paddingLarge),
        Text(
          'Antrenman İstatistikleri',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.grey900,
          ),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        _buildStatsCards(),
      ],
    );
  }

  Widget _buildWeeklyWorkoutCard(Workout workout) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
          child: Icon(Icons.fitness_center, color: AppColors.primary),
        ),
        title: Text(workout.name),
        subtitle: Text('${workout.duration} dakika'),
        trailing: Icon(
          workout.isCompleted ? Icons.check_circle : Icons.schedule,
          color: workout.isCompleted ? AppColors.success : AppColors.warning,
        ),
      ),
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                children: [
                  Icon(
                    Icons.local_fire_department,
                    color: AppColors.error,
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '1,245',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Toplam Kalori',
                    style: TextStyle(color: AppColors.grey600, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: AppConstants.paddingMedium),
        Expanded(
          child: CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                children: [
                  Icon(Icons.timer, color: AppColors.primary, size: 32),
                  const SizedBox(height: 8),
                  const Text(
                    '185',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Dakika',
                    style: TextStyle(color: AppColors.grey600, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Başlangıç':
        return AppColors.success;
      case 'Orta':
        return AppColors.warning;
      case 'İleri':
        return AppColors.error;
      default:
        return AppColors.grey500;
    }
  }

  void _showExerciseDetails(Exercise exercise) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(exercise.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exercise.description),
            const SizedBox(height: 16),
            Text(
              'Hedeflenen Kaslar:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(exercise.targetMuscles.join(', ')),
            const SizedBox(height: 16),
            Text('Talimatlar:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(exercise.instructions),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        children: [
          // Antrenman Timer Kartı
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.fitness_center,
                        color: AppColors.primary,
                        size: 32,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Antrenman Timer',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Timer Display
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _isWorkoutActive
                            ? AppColors.oceanGradient
                            : [AppColors.grey300, AppColors.grey400],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withValues(alpha: 0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        _formatDuration(_workoutSeconds),
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Kontrol Butonları
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildTimerButton(
                        icon: _isWorkoutActive
                            ? (_isPaused ? Icons.play_arrow : Icons.pause)
                            : Icons.play_arrow,
                        label: _isWorkoutActive
                            ? (_isPaused ? 'Devam' : 'Duraklat')
                            : 'Başlat',
                        onPressed: _toggleWorkoutTimer,
                        color: AppColors.primary,
                      ),
                      _buildTimerButton(
                        icon: Icons.stop,
                        label: 'Durdur',
                        onPressed: _stopWorkoutTimer,
                        color: AppColors.error,
                      ),
                      _buildTimerButton(
                        icon: Icons.refresh,
                        label: 'Sıfırla',
                        onPressed: _resetWorkoutTimer,
                        color: AppColors.warning,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.paddingMedium),

          // Dinlenme Timer Kartı
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.timer, color: AppColors.secondary, size: 32),
                      const SizedBox(width: 8),
                      Text(
                        'Dinlenme Timer',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Rest Timer Display
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: _isRestActive
                            ? AppColors.warmGradient
                            : [AppColors.grey300, AppColors.grey400],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.black.withValues(alpha: 0.2),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '$_restSeconds',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Dinlenme Süre Ayarları
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildRestTimeButton('30s', 30),
                      const SizedBox(width: 8),
                      _buildRestTimeButton('60s', 60),
                      const SizedBox(width: 8),
                      _buildRestTimeButton('90s', 90),
                      const SizedBox(width: 8),
                      _buildRestTimeButton('120s', 120),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Su hatırlatıcı
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.local_drink, color: AppColors.info),
                      const SizedBox(width: 8),
                      Text(
                        'Dinlenirken su içmeyi unutma! 💧',
                        style: TextStyle(
                          color: AppColors.grey700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Rest Timer Kontrolleri
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildTimerButton(
                        icon: _isRestActive ? Icons.pause : Icons.play_arrow,
                        label: _isRestActive ? 'Duraklat' : 'Başlat',
                        onPressed: _toggleRestTimer,
                        color: AppColors.secondary,
                      ),
                      _buildTimerButton(
                        icon: Icons.stop,
                        label: 'Durdur',
                        onPressed: _stopRestTimer,
                        color: AppColors.error,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: AppColors.white,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(16),
          ),
          child: Icon(icon, size: 24),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildRestTimeButton(String label, int seconds) {
    final isSelected = _restSeconds == seconds;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _restSeconds = seconds;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? AppColors.secondary : AppColors.grey300,
        foregroundColor: isSelected ? AppColors.white : AppColors.grey700,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;

    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  // Timer Fonksiyonları
  void _toggleWorkoutTimer() {
    setState(() {
      if (_isWorkoutActive && !_isPaused) {
        // Duraklat
        _isPaused = true;
        _workoutTimer?.cancel();
      } else if (_isWorkoutActive && _isPaused) {
        // Devam ettir
        _isPaused = false;
        _startWorkoutTimer();
      } else {
        // Başlat
        _isWorkoutActive = true;
        _isPaused = false;
        _startWorkoutTimer();
      }
    });
  }

  void _startWorkoutTimer() {
    // Aynı anda birden fazla timer çalışmasın
    _workoutTimer?.cancel();
    _workoutTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || !_isWorkoutActive || _isPaused) return;
      setState(() {
        _workoutSeconds++;
      });
    });
  }

  void _stopWorkoutTimer() {
    setState(() {
      _isWorkoutActive = false;
      _isPaused = false;
      _workoutTimer?.cancel();
    });
  }

  void _resetWorkoutTimer() {
    setState(() {
      _workoutSeconds = 0;
      _isWorkoutActive = false;
      _isPaused = false;
      _workoutTimer?.cancel();
    });
  }

  void _toggleRestTimer() {
    setState(() {
      if (_isRestActive) {
        _stopRestTimer();
      } else {
        _startRestTimer();
      }
    });
  }

  void _startRestTimer() {
    setState(() {
      _isRestActive = true;
    });

    // Çakışan timer olmasın
    _restTimer?.cancel();
    _restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || !_isRestActive) return;
      setState(() {
        if (_restSeconds > 0) {
          _restSeconds--;
        } else {
          _stopRestTimer();
          // Dinlenme süresi bitince bildirim göster
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Dinlenme süresi bitti! 💪'),
              duration: Duration(seconds: 3),
              backgroundColor: AppColors.success,
            ),
          );
        }
      });
    });
  }

  void _stopRestTimer() {
    setState(() {
      _isRestActive = false;
      _restTimer?.cancel();
    });
  }

  void _showAddWorkoutDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return _WorkoutSelectionDialog(
              selectedDay: _selectedDay,
              onWorkoutAdded: (workout) {
                setState(() {
                  _selectedWorkouts.add(workout);
                });
              },
            );
          },
        );
      },
    );
  }

  /// Antrenman düzenleme dialog'u
  void _showEditWorkoutDialog(Workout workout) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final nameController = TextEditingController(text: workout.name);
        final List<String> selectedExercises = workout.exercises
            .map((e) => e.exercise.id)
            .toList();

        return AlertDialog(
          title: const Text('Antrenman Düzenle'),
          content: SizedBox(
            width: double.maxFinite,
            height: 300,
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Antrenman Adı',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Egzersizler:'),
                Expanded(
                  child: ListView.builder(
                    itemCount: ExerciseDatabase.exercises.length,
                    itemBuilder: (context, index) {
                      final exercise = ExerciseDatabase.exercises[index];
                      final isSelected = selectedExercises.contains(
                        exercise.id,
                      );

                      return ListTile(
                        title: Text(exercise.name),
                        subtitle: Text(exercise.category),
                        trailing: IconButton(
                          icon: Icon(
                            isSelected ? Icons.remove_circle : Icons.add_circle,
                            color: isSelected
                                ? AppColors.error
                                : AppColors.primary,
                          ),
                          onPressed: () {
                            if (isSelected) {
                              selectedExercises.remove(exercise.id);
                            } else {
                              selectedExercises.add(exercise.id);
                            }
                            // Rebuild the dialog
                            (context as Element).markNeedsBuild();
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty &&
                    selectedExercises.isNotEmpty) {
                  final selectedExerciseObjects = ExerciseDatabase.exercises
                      .where((e) => selectedExercises.contains(e.id))
                      .toList();

                  final updatedWorkout = workout.copyWith(
                    name: nameController.text,
                    exercises: selectedExerciseObjects
                        .map(
                          (exercise) => WorkoutExercise(
                            exercise: exercise,
                            sets: [
                              WorkoutSet(reps: 10, weight: 20.0),
                              WorkoutSet(reps: 10, weight: 20.0),
                              WorkoutSet(reps: 10, weight: 20.0),
                            ],
                          ),
                        )
                        .toList(),
                  );

                  await WorkoutStorageService.updateWorkout(updatedWorkout);
                  _loadWorkouts(); // Reload workouts

                  if (context.mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${nameController.text} antrenmanı güncellendi!',
                        ),
                        backgroundColor: AppColors.success,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                }
              },
              child: const Text('Güncelle'),
            ),
          ],
        );
      },
    );
  }

  /// Antrenman silme onay dialog'u
  void _showDeleteConfirmDialog(Workout workout) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Antrenmanı Sil'),
          content: Text(
            '${workout.name} antrenmanını silmek istediğinizden emin misiniz?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () async {
                await WorkoutStorageService.deleteWorkout(workout.id);
                _loadWorkouts(); // Reload workouts

                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${workout.name} antrenmanı silindi!'),
                      backgroundColor: AppColors.error,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
              ),
              child: const Text('Sil'),
            ),
          ],
        );
      },
    );
  }
}

class _WorkoutSelectionDialog extends StatefulWidget {
  final DateTime selectedDay;
  final Function(Workout) onWorkoutAdded;

  const _WorkoutSelectionDialog({
    required this.selectedDay,
    required this.onWorkoutAdded,
  });

  @override
  State<_WorkoutSelectionDialog> createState() =>
      _WorkoutSelectionDialogState();
}

class _WorkoutSelectionDialogState extends State<_WorkoutSelectionDialog> {
  final selectedExercises = <String>{};
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Yeni Antrenman Ekle',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Antrenman Adı',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.fitness_center),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Egzersizleri seçin:',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: ExerciseDatabase.exercises.length,
              itemBuilder: (context, index) {
                final exercise = ExerciseDatabase.exercises[index];
                final isSelected = selectedExercises.contains(exercise.id);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        selectedExercises.remove(exercise.id);
                      } else {
                        selectedExercises.add(exercise.id);
                      }
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.grey100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.grey300,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.white
                                : AppColors.grey200,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(
                            exercise.icon,
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.grey600,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                exercise.name,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppColors.white
                                      : AppColors.grey800,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                exercise.category,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: isSelected
                                      ? AppColors.white.withValues(alpha: 0.8)
                                      : AppColors.grey600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isSelected
                              ? Icons.check_circle
                              : Icons.add_circle_outline,
                          color: isSelected
                              ? AppColors.white
                              : AppColors.grey600,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('İptal'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed:
                      selectedExercises.isEmpty || nameController.text.isEmpty
                      ? null
                      : () async {
                          Navigator.pop(context);

                          // Şimdilik dummy data ile local listeye ekle (Supabase olmadan çalışması için)
                          final selectedExerciseObjects = ExerciseDatabase
                              .exercises
                              .where((e) => selectedExercises.contains(e.id))
                              .toList();

                          final newWorkout = Workout(
                            id: DateTime.now().millisecondsSinceEpoch
                                .toString(),
                            name: nameController.text,
                            date: widget.selectedDay,
                            exercises: selectedExerciseObjects
                                .map(
                                  (exercise) => WorkoutExercise(
                                    exercise: exercise,
                                    sets: [
                                      WorkoutSet(reps: 10, weight: 20.0),
                                      WorkoutSet(reps: 10, weight: 20.0),
                                      WorkoutSet(reps: 10, weight: 20.0),
                                    ],
                                  ),
                                )
                                .toList(),
                          );

                          widget.onWorkoutAdded(newWorkout);

                          // Kalıcı depolamaya kaydet
                          await WorkoutStorageService.addWorkout(newWorkout);

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${nameController.text} antrenmanı eklendi!',
                                ),
                                backgroundColor: AppColors.success,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                  child: const Text('Kaydet'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

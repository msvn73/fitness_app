import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../widgets/custom_card.dart';
import '../repositories/tracking_repository.dart';

/// Kombine ağırlık ve vücut takibi ekranı
class WeightTrackingScreen extends StatefulWidget {
  const WeightTrackingScreen({super.key});

  @override
  State<WeightTrackingScreen> createState() => _WeightTrackingScreenState();
}

class _WeightTrackingScreenState extends State<WeightTrackingScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  // Favori egzersizler listesi
  final List<String> _favoriteExercises = [];

  // Egzersiz ağırlıkları örnek verisi
  final List<WeightRecord> weightRecords = [
    WeightRecord(
      'Bench Press',
      70,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    WeightRecord(
      'Bench Press',
      72.5,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    WeightRecord(
      'Bench Press',
      75,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    WeightRecord(
      'Bench Press',
      77.5,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    WeightRecord(
      'Bench Press',
      80,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    WeightRecord(
      'Squat',
      90,
      DateTime.now().subtract(const Duration(days: 28)),
    ),
    WeightRecord(
      'Squat',
      95,
      DateTime.now().subtract(const Duration(days: 21)),
    ),
    WeightRecord(
      'Squat',
      100,
      DateTime.now().subtract(const Duration(days: 14)),
    ),
    WeightRecord(
      'Squat',
      105,
      DateTime.now().subtract(const Duration(days: 7)),
    ),
    WeightRecord('Squat', 110, DateTime.now()),

    WeightRecord(
      'Deadlift',
      100,
      DateTime.now().subtract(const Duration(days: 25)),
    ),
    WeightRecord(
      'Deadlift',
      105,
      DateTime.now().subtract(const Duration(days: 18)),
    ),
    WeightRecord(
      'Deadlift',
      110,
      DateTime.now().subtract(const Duration(days: 11)),
    ),
    WeightRecord(
      'Deadlift',
      115,
      DateTime.now().subtract(const Duration(days: 4)),
    ),

    // Ek temel hareketler
    WeightRecord(
      'Overhead Press',
      40,
      DateTime.now().subtract(const Duration(days: 28)),
    ),
    WeightRecord(
      'Overhead Press',
      42.5,
      DateTime.now().subtract(const Duration(days: 21)),
    ),
    WeightRecord(
      'Overhead Press',
      45,
      DateTime.now().subtract(const Duration(days: 14)),
    ),
    WeightRecord(
      'Overhead Press',
      47.5,
      DateTime.now().subtract(const Duration(days: 7)),
    ),
    WeightRecord('Overhead Press', 50, DateTime.now()),

    WeightRecord(
      'Barbell Row',
      60,
      DateTime.now().subtract(const Duration(days: 24)),
    ),
    WeightRecord(
      'Barbell Row',
      62.5,
      DateTime.now().subtract(const Duration(days: 17)),
    ),
    WeightRecord(
      'Barbell Row',
      65,
      DateTime.now().subtract(const Duration(days: 10)),
    ),
    WeightRecord(
      'Barbell Row',
      67.5,
      DateTime.now().subtract(const Duration(days: 3)),
    ),

    WeightRecord(
      'Incline Bench Press',
      60,
      DateTime.now().subtract(const Duration(days: 26)),
    ),
    WeightRecord(
      'Incline Bench Press',
      62.5,
      DateTime.now().subtract(const Duration(days: 19)),
    ),
    WeightRecord(
      'Incline Bench Press',
      65,
      DateTime.now().subtract(const Duration(days: 12)),
    ),
    WeightRecord(
      'Incline Bench Press',
      67.5,
      DateTime.now().subtract(const Duration(days: 5)),
    ),

    WeightRecord(
      'Romanian Deadlift',
      80,
      DateTime.now().subtract(const Duration(days: 22)),
    ),
    WeightRecord(
      'Romanian Deadlift',
      85,
      DateTime.now().subtract(const Duration(days: 15)),
    ),
    WeightRecord(
      'Romanian Deadlift',
      90,
      DateTime.now().subtract(const Duration(days: 8)),
    ),
    WeightRecord(
      'Romanian Deadlift',
      95,
      DateTime.now().subtract(const Duration(days: 1)),
    ),

    WeightRecord(
      'Hip Thrust',
      70,
      DateTime.now().subtract(const Duration(days: 21)),
    ),
    WeightRecord(
      'Hip Thrust',
      80,
      DateTime.now().subtract(const Duration(days: 14)),
    ),
    WeightRecord(
      'Hip Thrust',
      90,
      DateTime.now().subtract(const Duration(days: 7)),
    ),
    WeightRecord('Hip Thrust', 100, DateTime.now()),

    WeightRecord(
      'Leg Press',
      140,
      DateTime.now().subtract(const Duration(days: 20)),
    ),
    WeightRecord(
      'Leg Press',
      160,
      DateTime.now().subtract(const Duration(days: 13)),
    ),
    WeightRecord(
      'Leg Press',
      180,
      DateTime.now().subtract(const Duration(days: 6)),
    ),
    WeightRecord('Leg Press', 200, DateTime.now()),

    WeightRecord(
      'Weighted Pull-up',
      5,
      DateTime.now().subtract(const Duration(days: 18)),
    ),
    WeightRecord(
      'Weighted Pull-up',
      7.5,
      DateTime.now().subtract(const Duration(days: 11)),
    ),
    WeightRecord(
      'Weighted Pull-up',
      10,
      DateTime.now().subtract(const Duration(days: 4)),
    ),
  ];

  // Vücut ağırlığı örnek verisi
  final List<BodyWeight> bodyWeights = [
    BodyWeight(73.5, DateTime.now().subtract(const Duration(days: 42))),
    BodyWeight(74.2, DateTime.now().subtract(const Duration(days: 35))),
    BodyWeight(74.8, DateTime.now().subtract(const Duration(days: 28))),
    BodyWeight(75.1, DateTime.now().subtract(const Duration(days: 21))),
    BodyWeight(75.5, DateTime.now().subtract(const Duration(days: 14))),
    BodyWeight(75.0, DateTime.now().subtract(const Duration(days: 7))),
    BodyWeight(74.8, DateTime.now()),
  ];

  // Boy verisi
  final List<BodyHeight> bodyHeights = [
    BodyHeight(175.0, DateTime.now().subtract(const Duration(days: 365))),
    BodyHeight(175.5, DateTime.now().subtract(const Duration(days: 180))),
    BodyHeight(176.0, DateTime.now()),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this); // 4 tab olacak
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Ağırlık ve Vücut Takibi'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: const [
            Tab(text: 'Egzersiz Ağırlıkları', icon: Icon(Icons.fitness_center)),
            Tab(text: 'Vücut Ağırlığı', icon: Icon(Icons.monitor_weight)),
            Tab(text: 'Boy Takibi', icon: Icon(Icons.height)),
            Tab(text: 'İstatistik', icon: Icon(Icons.analytics)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildExerciseWeightView(),
          _buildBodyWeightView(),
          _buildBodyHeightView(),
          _buildStatsView(),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton(
          heroTag: "weight_fab",
          onPressed: () {
            _showAddOptionsDialog(context);
          },
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          child: const Icon(Icons.add_rounded, size: 28),
        ),
      ),
    );
  }

  Widget _buildExerciseWeightView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildExerciseChart('Bench Press'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Squat'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Deadlift'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Overhead Press'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Barbell Row'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Incline Bench Press'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Romanian Deadlift'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Hip Thrust'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Leg Press'),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildExerciseChart('Weighted Pull-up'),
        ],
      ),
    );
  }

  Widget _buildBodyWeightView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        children: [
          // Vücut Ağırlığı Grafiği
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.monitor_weight,
                        color: AppColors.primary,
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Vücut Ağırlığı Grafiği',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 300,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: true,
                          horizontalInterval: 1,
                          verticalInterval: 7,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(
                              color: AppColors.grey300,
                              strokeWidth: 1,
                            );
                          },
                          getDrawingVerticalLine: (value) {
                            return FlLine(
                              color: AppColors.grey300,
                              strokeWidth: 1,
                            );
                          },
                        ),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                              interval: 7,
                              getTitlesWidget: (value, meta) {
                                final days = value.toInt();
                                final date = DateTime.now().subtract(
                                  Duration(days: 42 - days),
                                );
                                return Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Text(
                                    '${date.day}/${date.month}',
                                    style: TextStyle(
                                      color: AppColors.grey600,
                                      fontSize: 12,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 50,
                              interval: 0.5,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  '${value.toStringAsFixed(1)} kg',
                                  style: TextStyle(
                                    color: AppColors.grey600,
                                    fontSize: 12,
                                  ),
                                );
                              },
                            ),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border: Border.all(color: AppColors.grey300),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            spots: bodyWeights.asMap().entries.map((entry) {
                              return FlSpot(
                                entry.key.toDouble() * 7,
                                entry.value.weight,
                              );
                            }).toList(),
                            isCurved: true,
                            gradient: LinearGradient(
                              colors: AppColors.oceanGradient,
                            ),
                            barWidth: 3,
                            isStrokeCapRound: true,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 6,
                                  color: AppColors.primary,
                                  strokeWidth: 2,
                                  strokeColor: AppColors.white,
                                );
                              },
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                colors: AppColors.oceanGradient
                                    .map(
                                      (color) => color.withValues(alpha: 0.3),
                                    )
                                    .toList(),
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ],
                        minX: 0,
                        maxX: 42,
                        minY:
                            bodyWeights
                                .map((e) => e.weight)
                                .reduce((a, b) => a < b ? a : b) -
                            1,
                        maxY:
                            bodyWeights
                                .map((e) => e.weight)
                                .reduce((a, b) => a > b ? a : b) +
                            1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.paddingLarge),

          // Vücut Ağırlığı Kayıtları
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Son Kayıtlar',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...bodyWeights.reversed
                      .take(5)
                      .map((record) => _buildBodyWeightItem(record)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBodyHeightView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        children: [
          // Boy Grafiği
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.height, color: AppColors.secondary, size: 24),
                      const SizedBox(width: 8),
                      Text(
                        'Boy Takibi',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 300,
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: true,
                          horizontalInterval: 0.5,
                          verticalInterval: 180,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(
                              color: AppColors.grey300,
                              strokeWidth: 1,
                            );
                          },
                          getDrawingVerticalLine: (value) {
                            return FlLine(
                              color: AppColors.grey300,
                              strokeWidth: 1,
                            );
                          },
                        ),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                              interval: 180,
                              getTitlesWidget: (value, meta) {
                                final days = value.toInt();
                                final date = DateTime.now().subtract(
                                  Duration(days: 365 - days),
                                );
                                return Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: Text(
                                    '${date.month}/${date.year}',
                                    style: TextStyle(
                                      color: AppColors.grey600,
                                      fontSize: 12,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 60,
                              interval: 0.5,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  '${value.toStringAsFixed(1)} cm',
                                  style: TextStyle(
                                    color: AppColors.grey600,
                                    fontSize: 12,
                                  ),
                                );
                              },
                            ),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(
                          show: true,
                          border: Border.all(color: AppColors.grey300),
                        ),
                        lineBarsData: [
                          LineChartBarData(
                            spots: bodyHeights.asMap().entries.map((entry) {
                              int daysDiff = 0;
                              if (entry.key == 0) {
                                daysDiff = 365;
                              } else if (entry.key == 1) {
                                daysDiff = 180;
                              } else {
                                daysDiff = 0;
                              }
                              return FlSpot(
                                365 - daysDiff.toDouble(),
                                entry.value.height,
                              );
                            }).toList(),
                            isCurved: true,
                            gradient: LinearGradient(
                              colors: AppColors.warmGradient,
                            ),
                            barWidth: 3,
                            isStrokeCapRound: true,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) {
                                return FlDotCirclePainter(
                                  radius: 6,
                                  color: AppColors.secondary,
                                  strokeWidth: 2,
                                  strokeColor: AppColors.white,
                                );
                              },
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                colors: AppColors.warmGradient
                                    .map(
                                      (color) => color.withValues(alpha: 0.3),
                                    )
                                    .toList(),
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ],
                        minX: 0,
                        maxX: 365,
                        minY:
                            bodyHeights
                                .map((e) => e.height)
                                .reduce((a, b) => a < b ? a : b) -
                            1,
                        maxY:
                            bodyHeights
                                .map((e) => e.height)
                                .reduce((a, b) => a > b ? a : b) +
                            1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.paddingLarge),

          // Boy Kayıtları
          CustomCard(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Boy Kayıtları',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...bodyHeights.reversed.map(
                    (record) => _buildBodyHeightItem(record),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseChart(String exercise) {
    final exerciseData =
        weightRecords
            .where((record) => record.exerciseName == exercise)
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));

    if (exerciseData.isEmpty) return const SizedBox.shrink();

    return GestureDetector(
      onTap: () {
        _showEditExerciseWeightDialog(exercise);
      },
      child: CustomCard(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.fitness_center,
                    color: AppColors.primary,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    exercise,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '+${exerciseData.last.weight - exerciseData.first.weight}kg',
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
              SizedBox(
                height: 200,
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(show: true),
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40,
                          getTitlesWidget: (value, meta) {
                            return Text(
                              '${value.toInt()}kg',
                              style: TextStyle(
                                color: AppColors.grey600,
                                fontSize: 10,
                              ),
                            );
                          },
                        ),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 30,
                          getTitlesWidget: (value, meta) {
                            final index = value.toInt();
                            if (index >= 0 && index < exerciseData.length) {
                              final date = exerciseData[index].date;
                              return Text(
                                '${date.day}/${date.month}',
                                style: TextStyle(
                                  color: AppColors.grey600,
                                  fontSize: 10,
                                ),
                              );
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: Border.all(color: AppColors.grey300),
                    ),
                    lineBarsData: [
                      LineChartBarData(
                        spots: exerciseData
                            .asMap()
                            .entries
                            .map(
                              (entry) => FlSpot(
                                entry.key.toDouble(),
                                entry.value.weight,
                              ),
                            )
                            .toList(),
                        isCurved: true,
                        color: AppColors.primary,
                        barWidth: 3,
                        isStrokeCapRound: true,
                        dotData: FlDotData(
                          show: true,
                          getDotPainter: (spot, percent, barData, index) =>
                              FlDotCirclePainter(
                                radius: 4,
                                color: AppColors.primary,
                                strokeWidth: 2,
                                strokeColor: Colors.white,
                              ),
                        ),
                        belowBarData: BarAreaData(
                          show: true,
                          color: AppColors.primary.withValues(alpha: 0.1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsView() {
    final exerciseStats = <String, ExerciseStats>{};

    for (var record in weightRecords) {
      if (!exerciseStats.containsKey(record.exerciseName)) {
        exerciseStats[record.exerciseName] = ExerciseStats(record.exerciseName);
      }
      exerciseStats[record.exerciseName]!.addRecord(record);
    }

    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      children: [
        Text(
          'Egzersiz İstatistikleri',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.grey900,
          ),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        ...exerciseStats.values.map((stats) => _buildStatsCard(stats)),
        const SizedBox(height: AppConstants.paddingLarge),
        _buildOverallStats(exerciseStats.values.toList()),
      ],
    );
  }

  Widget _buildStatsCard(ExerciseStats stats) {
    return CustomCard(
      margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              stats.exerciseName,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    'En Yüksek',
                    '${stats.maxWeight}kg',
                    Icons.trending_up,
                    AppColors.success,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Ortalama',
                    '${stats.averageWeight.toStringAsFixed(1)}kg',
                    Icons.analytics,
                    AppColors.primary,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'İlerleme',
                    '${stats.progressPercentage.toStringAsFixed(1)}%',
                    Icons.timeline,
                    AppColors.accent,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label, style: TextStyle(fontSize: 12, color: AppColors.grey600)),
      ],
    );
  }

  Widget _buildOverallStats(List<ExerciseStats> allStats) {
    final totalRecords = allStats.fold(
      0,
      (sum, stats) => sum + stats.recordCount,
    );
    final avgProgress =
        allStats.fold(0.0, (sum, stats) => sum + stats.progressPercentage) /
        allStats.length;

    return CustomCard(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Genel İstatistikler',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppConstants.paddingMedium),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    'Toplam Kayıt',
                    '$totalRecords',
                    Icons.list,
                    AppColors.primary,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Egzersiz Sayısı',
                    '${allStats.length}',
                    Icons.fitness_center,
                    AppColors.accent,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    'Ortalama İlerleme',
                    '${avgProgress.toStringAsFixed(1)}%',
                    Icons.trending_up,
                    AppColors.success,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBodyWeightItem(BodyWeight record) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.grey300),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              Icons.monitor_weight,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${record.weight.toStringAsFixed(1)} kg',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${record.date.day}/${record.date.month}/${record.date.year}',
                  style: TextStyle(fontSize: 12, color: AppColors.grey600),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete, color: AppColors.error, size: 20),
            onPressed: () => _deleteBodyWeight(record),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildBodyHeightItem(BodyHeight record) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.grey300),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(Icons.height, color: AppColors.secondary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${record.height.toStringAsFixed(1)} cm',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${record.date.day}/${record.date.month}/${record.date.year}',
                  style: TextStyle(fontSize: 12, color: AppColors.grey600),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete, color: AppColors.error, size: 20),
            onPressed: () => _deleteBodyHeight(record),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  void _deleteBodyWeight(BodyWeight record) {
    setState(() {
      bodyWeights.remove(record);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Vücut ağırlığı kaydı silindi'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _deleteBodyHeight(BodyHeight record) {
    setState(() {
      bodyHeights.remove(record);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Boy kaydı silindi'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showAddOptionsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Kayıt Ekle'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.fitness_center, color: AppColors.primary),
                title: const Text('Egzersiz Ağırlığı'),
                subtitle: const Text('Kaldırdığınız ağırlığı kaydedin'),
                onTap: () {
                  Navigator.pop(context);
                  _showAddExerciseWeightDialog(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.monitor_weight, color: AppColors.secondary),
                title: const Text('Vücut Ağırlığı'),
                subtitle: const Text('Kilonuzu kaydedin'),
                onTap: () {
                  Navigator.pop(context);
                  _showAddBodyWeightDialog(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.height, color: AppColors.accent),
                title: const Text('Boy'),
                subtitle: const Text('Boyunuzu kaydedin'),
                onTap: () {
                  Navigator.pop(context);
                  _showAddHeightDialog(context);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('İptal'),
            ),
          ],
        );
      },
    );
  }

  void _showAddExerciseWeightDialog(BuildContext context) {
    final TextEditingController exerciseController = TextEditingController();
    final TextEditingController weightController = TextEditingController();
    final TextEditingController customExerciseController =
        TextEditingController();
    String? selectedExercise;
    bool isCustomExercise = false;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: const Text('Egzersiz Ağırlığı Ekle'),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Egzersiz seçimi
                    if (!isCustomExercise) ...[
                      Row(
                        children: [
                          Text(
                            'Egzersiz Seçin:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.grey700,
                            ),
                          ),
                          const Spacer(),
                          if (_favoriteExercises.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.accent.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.accent),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.favorite,
                                    color: AppColors.accent,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${_favoriteExercises.length} Favori',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.accent,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Container(
                        height: 200,
                        width: double.maxFinite,
                        child: ListView.builder(
                          itemCount: _getAvailableExercises().length,
                          itemBuilder: (context, index) {
                            final exercise = _getAvailableExercises()[index];
                            final isSelected = selectedExercise == exercise;
                            final isFavorite = _favoriteExercises.contains(
                              exercise,
                            );

                            return ListTile(
                              leading: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary.withValues(alpha: 0.1)
                                      : isFavorite
                                      ? AppColors.accent.withValues(alpha: 0.1)
                                      : AppColors.grey100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.fitness_center,
                                  color: isSelected
                                      ? AppColors.primary
                                      : isFavorite
                                      ? AppColors.accent
                                      : AppColors.grey600,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                exercise,
                                style: TextStyle(
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.grey800,
                                ),
                              ),
                              subtitle: isFavorite
                                  ? Text(
                                      'Favori',
                                      style: TextStyle(
                                        color: AppColors.accent,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    )
                                  : null,
                              trailing: isSelected
                                  ? Icon(
                                      Icons.check_circle,
                                      color: AppColors.primary,
                                    )
                                  : null,
                              onTap: () {
                                setModalState(() {
                                  selectedExercise = exercise;
                                  exerciseController.text = exercise;
                                });
                              },
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                setModalState(() {
                                  isCustomExercise = true;
                                  selectedExercise = null;
                                  exerciseController.clear();
                                });
                              },
                              icon: const Icon(Icons.add),
                              label: const Text('Özel Egzersiz Ekle'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.accent,
                                side: BorderSide(color: AppColors.accent),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                Navigator.of(context).pop();
                                _showFavoriteExercisesDialog(context);
                              },
                              icon: const Icon(Icons.favorite),
                              label: const Text('Favoriler'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.primary,
                                side: BorderSide(color: AppColors.primary),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ] else ...[
                      // Özel egzersiz ekleme
                      Text(
                        'Özel Egzersiz Ekle:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.grey700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: customExerciseController,
                        decoration: const InputDecoration(
                          labelText: 'Egzersiz Adı',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.fitness_center),
                          hintText: 'Örn: Dumbbell Curl, Leg Press',
                        ),
                        autofocus: true,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                setModalState(() {
                                  isCustomExercise = false;
                                  customExerciseController.clear();
                                });
                              },
                              icon: const Icon(Icons.arrow_back),
                              label: const Text('Geri Dön'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.grey600,
                                side: BorderSide(color: AppColors.grey600),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 16),
                    // Ağırlık girişi
                    TextField(
                      controller: weightController,
                      decoration: const InputDecoration(
                        labelText: 'Ağırlık (kg)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.monitor_weight),
                        hintText: 'Örn: 50.0',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      autofocus: isCustomExercise,
                    ),
                    const SizedBox(height: 16),
                    // Reps ve sets bilgisi
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(
                              labelText: 'Set Sayısı',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.repeat),
                              hintText: 'Örn: 3',
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(
                              labelText: 'Rep Sayısı',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.fitness_center),
                              hintText: 'Örn: 10',
                            ),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Notlar
                    TextField(
                      decoration: const InputDecoration(
                        labelText: 'Notlar (Opsiyonel)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.note),
                        hintText: 'Örn: İyi hissettim, zorlandım',
                      ),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('İptal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final exerciseName = isCustomExercise
                        ? customExerciseController.text
                        : selectedExercise;
                    final weight = double.tryParse(weightController.text);

                    if (exerciseName != null &&
                        exerciseName.isNotEmpty &&
                        weight != null &&
                        weight > 0) {
                      setState(() {
                        weightRecords.add(
                          WeightRecord(exerciseName, weight, DateTime.now()),
                        );
                      });
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '$exerciseName egzersizi için $weight kg ağırlık eklendi!',
                          ),
                          duration: const Duration(seconds: 2),
                          backgroundColor: AppColors.success,
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Lütfen tüm gerekli alanları doldurun!',
                          ),
                          duration: Duration(seconds: 2),
                          backgroundColor: AppColors.error,
                        ),
                      );
                    }
                  },
                  child: const Text('Ekle'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Mevcut egzersizler listesi
  List<String> _getAvailableExercises() {
    final allExercises = [
      'Bench Press',
      'Squat',
      'Deadlift',
      'Overhead Press',
      'Barbell Row',
      'Incline Bench Press',
      'Romanian Deadlift',
      'Pull-up',
      'Push-up',
      'Dumbbell Curl',
      'Tricep Dips',
      'Leg Press',
      'Lunges',
      'Shoulder Press',
      'Lat Pulldown',
      'Chest Flyes',
      'Leg Extension',
      'Leg Curl',
      'Calf Raises',
      'Plank',
      'Russian Twist',
      'Bicycle Crunches',
      'Mountain Climbers',
      'Burpees',
      'Jumping Jacks',
    ];

    // Favori egzersizleri önce göster
    final sortedExercises = <String>[];
    sortedExercises.addAll(_favoriteExercises);
    sortedExercises.addAll(
      allExercises.where((e) => !_favoriteExercises.contains(e)),
    );

    return sortedExercises;
  }

  // Favori egzersiz yönetimi
  void _showFavoriteExercisesDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return AlertDialog(
              title: Row(
                children: [
                  Icon(Icons.favorite, color: AppColors.accent),
                  const SizedBox(width: 8),
                  const Text('Favori Egzersizler'),
                ],
              ),
              content: SizedBox(
                width: double.maxFinite,
                height: 300,
                child: Column(
                  children: [
                    Text(
                      'Favori egzersizlerinizi seçin:',
                      style: TextStyle(fontSize: 14, color: AppColors.grey600),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _getAvailableExercises().length,
                        itemBuilder: (context, index) {
                          final exercise = _getAvailableExercises()[index];
                          final isFavorite = _favoriteExercises.contains(
                            exercise,
                          );

                          return ListTile(
                            leading: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite
                                  ? AppColors.accent
                                  : AppColors.grey400,
                            ),
                            title: Text(exercise),
                            trailing: IconButton(
                              icon: Icon(
                                isFavorite
                                    ? Icons.remove_circle
                                    : Icons.add_circle,
                                color: isFavorite
                                    ? AppColors.error
                                    : AppColors.success,
                              ),
                              onPressed: () {
                                setModalState(() {
                                  if (isFavorite) {
                                    _favoriteExercises.remove(exercise);
                                  } else {
                                    _favoriteExercises.add(exercise);
                                  }
                                });
                              },
                            ),
                            onTap: () {
                              setModalState(() {
                                if (isFavorite) {
                                  _favoriteExercises.remove(exercise);
                                } else {
                                  _favoriteExercises.add(exercise);
                                }
                              });
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Kapat'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showAddBodyWeightDialog(BuildContext context) {
    final TextEditingController weightController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Vücut Ağırlığı Ekle'),
          content: TextField(
            controller: weightController,
            decoration: const InputDecoration(
              labelText: 'Ağırlık (kg)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.monitor_weight),
            ),
            keyboardType: TextInputType.number,
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (weightController.text.isNotEmpty) {
                  setState(() {
                    bodyWeights.add(
                      BodyWeight(
                        double.tryParse(weightController.text) ?? 0,
                        DateTime.now(),
                      ),
                    );
                  });
                  // Supabase kayıt
                  await TrackingRepository.addWeightRecord(
                    weightKg: double.tryParse(weightController.text) ?? 0,
                    date: DateTime.now(),
                  );

                  if (context.mounted) {
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Vücut ağırlığı eklendi!'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                }
              },
              child: const Text('Ekle'),
            ),
          ],
        );
      },
    );
  }

  void _showAddHeightDialog(BuildContext context) {
    final TextEditingController heightController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Boy Ekle'),
          content: TextField(
            controller: heightController,
            decoration: const InputDecoration(
              labelText: 'Boy (cm)',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.height),
            ),
            keyboardType: TextInputType.number,
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (heightController.text.isNotEmpty) {
                  setState(() {
                    bodyHeights.add(
                      BodyHeight(
                        double.tryParse(heightController.text) ?? 0,
                        DateTime.now(),
                      ),
                    );
                  });
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Boy kaydı eklendi!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: const Text('Ekle'),
            ),
          ],
        );
      },
    );
  }

  void _showEditExerciseWeightDialog(String exerciseName) {
    final TextEditingController exerciseController = TextEditingController(
      text: exerciseName,
    );
    final TextEditingController weightController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Egzersiz Ağırlığı Düzenle'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: exerciseController,
                decoration: const InputDecoration(
                  labelText: 'Egzersiz Adı',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: weightController,
                decoration: const InputDecoration(
                  labelText: 'Ağırlık (kg)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (exerciseController.text.isNotEmpty &&
                    weightController.text.isNotEmpty) {
                  setState(() {
                    final index = weightRecords.indexWhere(
                      (record) => record.exerciseName == exerciseName,
                    );
                    if (index != -1) {
                      weightRecords[index] = WeightRecord(
                        exerciseController.text,
                        double.tryParse(weightController.text) ?? 0,
                        DateTime.now(),
                      );
                    }
                  });
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Egzersiz ağırlığı güncellendi!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
              child: const Text('Güncelle'),
            ),
          ],
        );
      },
    );
  }
}

/// Ağırlık kaydı modeli
class WeightRecord {
  final String exerciseName;
  final double weight;
  final DateTime date;

  WeightRecord(this.exerciseName, this.weight, this.date);
}

/// Vücut ağırlığı modeli
class BodyWeight {
  final double weight;
  final DateTime date;

  BodyWeight(this.weight, this.date);
}

/// Boy modeli
class BodyHeight {
  final double height;
  final DateTime date;

  BodyHeight(this.height, this.date);
}

/// Egzersiz istatistikleri
class ExerciseStats {
  final String exerciseName;
  final List<WeightRecord> records = [];

  ExerciseStats(this.exerciseName);

  void addRecord(WeightRecord record) {
    records.add(record);
  }

  double get maxWeight => records.isNotEmpty
      ? records.map((r) => r.weight).reduce((a, b) => a > b ? a : b)
      : 0;
  double get minWeight => records.isNotEmpty
      ? records.map((r) => r.weight).reduce((a, b) => a < b ? a : b)
      : 0;
  double get averageWeight => records.isNotEmpty
      ? records.map((r) => r.weight).reduce((a, b) => a + b) / records.length
      : 0;
  int get recordCount => records.length;

  double get progressPercentage {
    if (records.length < 2) return 0;
    final sorted = List<WeightRecord>.from(records)
      ..sort((a, b) => a.date.compareTo(b.date));
    final first = sorted.first.weight;
    final last = sorted.last.weight;
    return first > 0 ? ((last - first) / first * 100) : 0;
  }
}

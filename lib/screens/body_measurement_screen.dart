import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../widgets/custom_card.dart';

/// Vücut ölçümleri ekranı
class BodyMeasurementScreen extends StatefulWidget {
  const BodyMeasurementScreen({super.key});

  @override
  State<BodyMeasurementScreen> createState() => _BodyMeasurementScreenState();
}

class _BodyMeasurementScreenState extends State<BodyMeasurementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  // Vücut ölçümleri örnek verisi
  final List<BodyMeasurement> _measurements = [
    BodyMeasurement(
      'Göğüs',
      95.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Göğüs',
      96.5,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Göğüs',
      97.0,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Göğüs',
      98.0,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Göğüs',
      98.5,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    BodyMeasurement(
      'Bel',
      85.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Bel',
      84.5,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Bel',
      84.0,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Bel',
      83.5,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Bel',
      83.0,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    BodyMeasurement(
      'Kol',
      35.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Kol',
      35.5,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Kol',
      36.0,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Kol',
      36.5,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Kol',
      37.0,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    // Kalça ölçümleri
    BodyMeasurement(
      'Kalça',
      102.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Kalça',
      101.5,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Kalça',
      101.0,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Kalça',
      100.5,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Kalça',
      100.0,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    // Bacak ölçümleri
    BodyMeasurement(
      'Bacak',
      58.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Bacak',
      58.5,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Bacak',
      59.0,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Bacak',
      59.5,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Bacak',
      60.0,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    // Boyun ölçümleri
    BodyMeasurement(
      'Boyun',
      38.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Boyun',
      38.2,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Boyun',
      38.5,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Boyun',
      38.7,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Boyun',
      39.0,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    // Omuz ölçümleri
    BodyMeasurement(
      'Omuz',
      115.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Omuz',
      115.5,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Omuz',
      116.0,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Omuz',
      116.5,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Omuz',
      117.0,
      DateTime.now().subtract(const Duration(days: 2)),
    ),

    // Bilek ölçümleri
    BodyMeasurement(
      'Bilek',
      18.0,
      DateTime.now().subtract(const Duration(days: 30)),
    ),
    BodyMeasurement(
      'Bilek',
      18.1,
      DateTime.now().subtract(const Duration(days: 23)),
    ),
    BodyMeasurement(
      'Bilek',
      18.2,
      DateTime.now().subtract(const Duration(days: 16)),
    ),
    BodyMeasurement(
      'Bilek',
      18.3,
      DateTime.now().subtract(const Duration(days: 9)),
    ),
    BodyMeasurement(
      'Bilek',
      18.5,
      DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
        title: const Text('Vücut Ölçümleri'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Grafikler', icon: Icon(Icons.bar_chart)),
            Tab(text: 'Kayıtlar', icon: Icon(Icons.list)),
            Tab(text: 'Özet', icon: Icon(Icons.assessment)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildChartsView(),
          _buildRecordsView(),
          _buildSummaryView(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: "body_fab",
        onPressed: () => _showAddMeasurementDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildChartsView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMeasurementChart('Göğüs', AppColors.primary),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildMeasurementChart('Bel', AppColors.secondary),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildMeasurementChart('Kol', AppColors.accent),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildMeasurementChart('Kalça', AppColors.success),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildMeasurementChart('Bacak', AppColors.warning),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildMeasurementChart('Boyun', AppColors.info),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildMeasurementChart('Omuz', const Color(0xFF8E24AA)),
          const SizedBox(height: AppConstants.paddingLarge),
          _buildMeasurementChart('Bilek', const Color(0xFF00ACC1)),
        ],
      ),
    );
  }

  Widget _buildMeasurementChart(String bodyPart, Color color) {
    final data = _measurements.where((m) => m.bodyPart == bodyPart).toList()
      ..sort((a, b) => a.date.compareTo(b.date));

    return CustomCard(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_getBodyPartIcon(bodyPart), color: color, size: 24),
                const SizedBox(width: 8),
                Text(
                  '$bodyPart Ölçümleri',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 250,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: true,
                    horizontalInterval: 1,
                    verticalInterval: 7,
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: 7,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index >= 0 && index < data.length) {
                            final date = data[index].date;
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
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 50,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${value.toStringAsFixed(0)} cm',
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
                      spots: data.asMap().entries.map((entry) {
                        return FlSpot(
                          entry.key.toDouble(),
                          entry.value.measurement,
                        );
                      }).toList(),
                      isCurved: true,
                      color: color,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          return FlDotCirclePainter(
                            radius: 6,
                            color: color,
                            strokeWidth: 2,
                            strokeColor: AppColors.white,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: color.withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecordsView() {
    final groupedMeasurements = <String, List<BodyMeasurement>>{};
    for (var measurement in _measurements) {
      if (!groupedMeasurements.containsKey(measurement.bodyPart)) {
        groupedMeasurements[measurement.bodyPart] = [];
      }
      groupedMeasurements[measurement.bodyPart]!.add(measurement);
    }

    return ListView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      children: groupedMeasurements.entries.map((entry) {
        final bodyPart = entry.key;
        final measurements = entry.value
          ..sort((a, b) => b.date.compareTo(a.date));

        return CustomCard(
          margin: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
          child: ExpansionTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getBodyPartColor(bodyPart).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _getBodyPartIcon(bodyPart),
                color: _getBodyPartColor(bodyPart),
              ),
            ),
            title: Text(
              bodyPart,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('${measurements.length} kayıt'),
            children: measurements.map((measurement) {
              return ListTile(
                title: Text('${measurement.measurement.toStringAsFixed(1)} cm'),
                subtitle: Text(
                  '${measurement.date.day}/${measurement.date.month}/${measurement.date.year}',
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: AppColors.error),
                  onPressed: () => _deleteMeasurement(measurement),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSummaryView() {
    final latestMeasurements = <String, BodyMeasurement>{};
    for (var measurement in _measurements) {
      if (!latestMeasurements.containsKey(measurement.bodyPart) ||
          measurement.date.isAfter(
            latestMeasurements[measurement.bodyPart]!.date,
          )) {
        latestMeasurements[measurement.bodyPart] = measurement;
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Güncel Ölçümler',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.grey900,
            ),
          ),
          const SizedBox(height: AppConstants.paddingMedium),

          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: AppConstants.paddingMedium,
            mainAxisSpacing: AppConstants.paddingMedium,
            childAspectRatio: 0.95,
            children: latestMeasurements.entries.map((entry) {
              final bodyPart = entry.key;
              final measurement = entry.value;
              final color = _getBodyPartColor(bodyPart);

              return CustomCard(
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(_getBodyPartIcon(bodyPart), color: color, size: 32),
                      const SizedBox(height: 8),
                      Text(
                        bodyPart,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${measurement.measurement.toStringAsFixed(1)} cm',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${measurement.date.day}/${measurement.date.month}',
                        style: TextStyle(
                          color: AppColors.grey600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  IconData _getBodyPartIcon(String bodyPart) {
    switch (bodyPart) {
      case 'Göğüs':
        return Icons.favorite;
      case 'Bel':
        return Icons.straighten;
      case 'Kol':
        return Icons.fitness_center; // Better icon for arms
      case 'Kalça':
        return Icons.accessibility_new; // Better icon for hips
      case 'Bacak':
        return Icons.directions_run; // Better icon for legs
      case 'Boyun':
        return Icons.account_circle;
      case 'Omuz':
        return Icons.accessibility;
      case 'Bilek':
        return Icons.touch_app; // Better icon for wrists
      default:
        return Icons.straighten;
    }
  }

  Color _getBodyPartColor(String bodyPart) {
    switch (bodyPart) {
      case 'Göğüs':
        return AppColors.primary;
      case 'Bel':
        return AppColors.secondary;
      case 'Kol':
        return AppColors.accent;
      case 'Kalça':
        return AppColors.success;
      case 'Bacak':
        return AppColors.warning;
      case 'Boyun':
        return AppColors.info;
      case 'Omuz':
        return const Color(0xFF8E24AA);
      case 'Bilek':
        return const Color(0xFF00ACC1);
      default:
        return AppColors.grey500;
    }
  }

  void _deleteMeasurement(BodyMeasurement measurement) {
    setState(() {
      _measurements.remove(measurement);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ölçüm silindi'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _showAddMeasurementDialog() {
    final TextEditingController measurementController = TextEditingController();
    String selectedBodyPart = 'Göğüs';
    final List<String> bodyParts = [
      'Göğüs',
      'Bel',
      'Kol',
      'Kalça',
      'Bacak',
      'Boyun',
      'Omuz',
      'Bilek',
    ];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Yeni Ölçüm Ekle'),
              content: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: selectedBodyPart,
                      decoration: const InputDecoration(
                        labelText: 'Vücut Bölgesi',
                        border: OutlineInputBorder(),
                      ),
                      items: bodyParts.map((String bodyPart) {
                        return DropdownMenuItem<String>(
                          value: bodyPart,
                          child: Text(bodyPart),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setDialogState(() {
                          selectedBodyPart = newValue!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: measurementController,
                      decoration: const InputDecoration(
                        labelText: 'Ölçüm (cm)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.straighten),
                      ),
                      keyboardType: TextInputType.number,
                      autofocus: true,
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
                    if (measurementController.text.isNotEmpty) {
                      setState(() {
                        _measurements.add(
                          BodyMeasurement(
                            selectedBodyPart,
                            double.tryParse(measurementController.text) ?? 0,
                            DateTime.now(),
                          ),
                        );
                      });
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Yeni ölçüm eklendi!'),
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
      },
    );
  }
}

/// Vücut ölçümü modeli
class BodyMeasurement {
  final String bodyPart;
  final double measurement;
  final DateTime date;

  BodyMeasurement(this.bodyPart, this.measurement, this.date);
}

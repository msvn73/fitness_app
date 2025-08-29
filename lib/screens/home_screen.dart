import 'package:flutter/material.dart';

import 'dart:math';
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';
import '../widgets/custom_card.dart';
import '../widgets/dashboard_card.dart';
import '../widgets/motivational_card.dart';
import 'workout_screen.dart';
import 'weight_tracking_screen.dart';

/// Ana sayfa - Dashboard ekranı
class HomeScreen extends StatefulWidget {
  final Function(int)? onNavigateToTab;

  const HomeScreen({super.key, this.onNavigateToTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _motivationalQuote =
      "Güçlü olmak sadece vücudunla ilgili değil, zihnin de güçlü olması gerekir.";
  final List<String> _quotes = [
    "Güçlü olmak sadece vücudunla ilgili değil, zihnin de güçlü olması gerekir.",
    "Her gün daha iyi bir versiyona dönüşüyorsun.",
    "Başarı, küçük çabaların günlük tekrarıdır.",
    "Vücudun yapabileceğinden çok daha fazlasını yapabilir, sınırın aklın.",
    "Bugün kendini zorla, yarın kendini gururlandır.",
    "Antrenman yapmak istediğin zaman git, yapmak istemediğin zaman daha da git!",
    "Acı geçicidir, ama pes etmek sonsuzdur.",
    "En güçlü insan, kendini yenebilen insandır.",
    "Hedefin net değilse, sonucun da net olmaz.",
    "Spor yapmak sadece vücut geliştirmek değil, karakter geliştirmektir.",
    "Zorluklarla karşılaştığında hatırla: elmas da basınç altında oluşur.",
    "Başarılı insanlar, başarısız insanların yapmak istemediği şeyleri yapar.",
    "Dün bahane, bugün neden, yarın da başarı!",
    "Kendine inanmazsan, kim inanacak?",
    "Kaliteli yaşamın anahtarı, kaliteli alışkanlıklardır.",
    "Sen durduğun yerde, rakiplerin devam ediyor.",
    "İmpossible yazıyor ama ben I'm possible okuyorum!",
    "Hedefine giden yolda yorulabilirsin ama asla durma.",
    "Antrenman hayatın bir parçası değil, hayatın kendisidir.",
    "Güçlü olmak bir seçim, güçsüz olmak da bir seçim.",
    "Başarı, konfor alanının dışında yaşar.",
    "Her tekrar seni daha güçlü yapar.",
    "Mükemmel plan yoktur, sadece mükemmel çaba vardır.",
    "Bugünkü antrenmanın, yarının gücüdür.",
    "Kendine söz ver ve o sözü tut.",
    "Ağırlık kaldırmak sadece kasları değil, ruhu da güçlendirir.",
    "Sınırların sadece kafandadır.",
    "Her yeni gün, yeni bir başlangıçtır.",
    "Güçlenmek istiyorsan, zayıflığınla yüzleş.",
    "Antrenman yapmak için mükemmel zaman yoktur, sadece şimdi vardır.",
    "Kasların değil, karakterin seni taşır.",
    "Bugün yapamadığın, yarın daha zor olacak.",
    "Her düşen ağırlık, bir adım daha güçlü olmak demektir.",
    "Motivasyon seni başlatır, alışkanlık devam ettirir.",
    "Sen kendi kahramanın olmayı seç.",
    "Zor olan doğru olandır.",
    "Vücut, zihnin teslim olmasından sonra teslim olur.",
    "Progres, mükemmellik değil tutarlılıktır.",
    "Bugün, dünden daha iyi ol.",
    "Ağırları kaldır, ruhunu yükselt.",
    "Her antrenman, daha iyi bir sen için bir yatırımdır.",
    "Zorluklara karşı durmak, güç demektir.",
    "Hedefin yoksa, hedefsizlik hedefin demektir.",
    "Fitness bir hedef değil, yaşam tarzıdır.",
    "Sen ne kadar güçlü olduğunu henüz bilmiyorsun.",
    "Pes etme, belki de en büyük zaferinin eşiğindesin.",
    "Antrenman acısı, pişmanlık acısından iyidir.",
    "Kendini sev, kendini geliştir.",
    "Her gün biraz daha güçlü, biraz daha sağlıklı.",
    "Mükemmel vücut yoktur, sadece sürekli gelişen vücut vardır.",
  ];

  @override
  void initState() {
    super.initState();
    _loadRandomQuote();
  }

  void _loadRandomQuote() {
    final random = Random();
    setState(() {
      _motivationalQuote = _quotes[random.nextInt(_quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(context),
              const SizedBox(height: AppConstants.paddingLarge),



              // Motivational Quote
              MotivationalCard(
                quote: _motivationalQuote,
                onRefresh: _loadRandomQuote,
              ),
              const SizedBox(height: AppConstants.paddingLarge),

              // Quick Stats Grid
              _buildQuickStats(context),
              const SizedBox(height: AppConstants.paddingLarge),

              // Today's Workout Section
              _buildTodaysWorkout(context),
              const SizedBox(height: AppConstants.paddingLarge),

              // Recent Activities
              _buildRecentActivities(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();
    final greeting = _getGreeting(now.hour);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              greeting,
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppColors.grey600,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'Fitness Yolculuğun',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.grey900,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingSmall),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          ),
          child: const Icon(
            Icons.notifications_rounded,
            color: AppColors.primary,
            size: AppConstants.iconLarge,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickStats(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bugünkü Özet',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.grey800,
          ),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: AppConstants.paddingMedium,
          mainAxisSpacing: AppConstants.paddingMedium,
          childAspectRatio: 3.0,
          children: [
            DashboardCard(
              title: 'Bugünkü Antrenman',
              value: 'Göğüs',
              subtitle: '45 dk',
              icon: Icons.fitness_center_rounded,
              iconColor: AppColors.white,
              gradientColors: AppColors.oceanGradient,
              onTap: () {
                if (widget.onNavigateToTab != null) {
                  widget.onNavigateToTab!(1); // Antrenman tab'ına git
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WorkoutScreen()),
                  );
                }
              },
            ),
            DashboardCard(
              title: 'Güncel Kilo',
              value: '75.5 kg',
              subtitle: '-0.5 kg',
              icon: Icons.monitor_weight_rounded,
              iconColor: AppColors.white,
              gradientColors: AppColors.warmGradient,
              onTap: () {
                if (widget.onNavigateToTab != null) {
                  widget.onNavigateToTab!(2); // Ağırlık tab'ına git
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WeightTrackingScreen(),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTodaysWorkout(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Yarınki Program',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                if (widget.onNavigateToTab != null) {
                  widget.onNavigateToTab!(1); // Antrenman tab'ına git
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WorkoutScreen()),
                  );
                }
              },
              child: const Text('Tümünü Gör'),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        // Bugünkü Program Kartı
        GestureDetector(
          onTap: () {
            if (widget.onNavigateToTab != null) {
              widget.onNavigateToTab!(1); // Antrenman tab'ına git
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => WorkoutScreen()),
              );
            }
          },
          child: Container(
            margin: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppColors.oceanGradient,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.fitness_center,
                    color: AppColors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Yarın',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.8),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Omuz & Triceps',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '6 egzersiz • 45 dakika',
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.9),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.white.withValues(alpha: 0.8),
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivities(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Son Aktiviteler',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        CustomCard(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          margin: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingMedium,
            vertical: AppConstants.paddingSmall,
          ),
          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
          elevation: 1,
          child: Column(
            children: [
              DashboardSummaryCard(
                title: 'Dün - Bacak Antrenmanı',
                value: 'Tamamlandı',
                icon: Icons.check_circle_rounded,
                iconColor: AppColors.secondary,
                onTap: () {
                  // Show workout details
                },
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              DashboardSummaryCard(
                title: 'Kilo Kaydı',
                value: '76.0 kg',
                icon: Icons.trending_down_rounded,
                iconColor: AppColors.accent,
                onTap: () {
                  // Navigate to weight tracking
                },
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              DashboardSummaryCard(
                title: 'Bu Hafta',
                value: '3/5 Antrenman',
                icon: Icons.calendar_today_rounded,
                iconColor: AppColors.primary,
                onTap: () {
                  // Navigate to progress
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getGreeting(int hour) {
    if (hour < 12) {
      return 'Günaydın! 🌅';
    } else if (hour < 17) {
      return 'İyi günler! ☀️';
    } else {
      return 'İyi akşamlar! 🌆';
    }
  }
}

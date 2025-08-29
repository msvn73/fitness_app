import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math'; // For Random
import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

import '../widgets/custom_card.dart';

/// İlerleme ve istatistikler ekranı
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  // Daily rotating content
  late String _dailyMotivation;
  late String _dailyAdvice;
  late List<String> _dailyTips;

  // Over 50 motivational quotes
  final List<String> _motivationalQuotes = [
    'Bugün küçük bir adım, yarın büyük bir fark! 💪',
    'Düzenli uyku ve su tüketimi performansı artırır. 🌙💧',
    'Ağırlıkları az da olsa artırmaya devam et, tutarlılık kazandırır. 🏋️',
    'Isınmayı atlama, sakatlanma riskini azaltır. 🔥',
    'Her antrenman seni daha güçlü yapıyor! 🚀',
    'Hedeflerine odaklan, sonuçlar kendiliğinden gelecek. 🎯',
    'Vücudun yapabileceğinden çok daha fazlasını yapabilir, sınırın aklın. 🧠',
    'Bugün kendini zorla, yarın kendini gururlandır. ✨',
    'Güçlü olmak sadece vücudunla ilgili değil, zihnin de güçlü olması gerekir. 💭',
    'Her gün daha iyi bir versiyona dönüşüyorsun. 🔄',
    'Başarı, küçük çabaların günlük tekrarıdır. 📈',
    'Antrenman yapmak istediğin zaman git, yapmak istemediğin zaman daha da git! 🏃',
    'Acı geçicidir, ama pes etmek sonsuzdur. ⏰',
    'En güçlü insan, kendini yenebilen insandır. 🥇',
    'Hedefin net değilse, sonucun da net olmaz. 🎯',
    'Spor yapmak sadece vücut geliştirmek değil, karakter geliştirmektir. 🏆',
    'Zorluklarla karşılaştığında hatırla: elmas da basınç altında oluşur. 💎',
    'Başarılı insanlar, başarısız insanların yapmak istemediği şeyleri yapar. 🚀',
    'Dün bahane, bugün neden, yarın da başarı! 📅',
    'Kendine inanmazsan, kim inanacak? 🤝',
    'Kaliteli yaşamın anahtarı, kaliteli alışkanlıklardır. 🔑',
    'Sen durduğun yerde, rakiplerin devam ediyor. 🏁',
    'İmpossible yazıyor ama ben I\'m possible okuyorum! 📖',
    'Hedefine giden yolda yorulabilirsin ama asla asla durma. 🛤️',
    'Antrenman hayatın bir parçası değil, hayatın kendisidir. 🌟',
    'Güçlü olmak bir seçim, güçsüz olmak da bir seçim. ⚖️',
    'Başarı, konfor alanının dışında yaşar. 🏠',
    'Her tekrar seni daha güçlü yapar. 🔄',
    'Mükemmel plan yoktur, sadece mükemmel çaba vardır. 📋',
    'Bugünkü antrenmanın, yarının gücüdür. 💪',
    'Kendine söz ver ve o sözü tut. 🤝',
    'Ağırlık kaldırmak sadece kasları değil, ruhu da güçlendirir. 🏋️',
    'Sınırların sadece kafandadır. 🧠',
    'Her yeni gün, yeni bir başlangıçtır. 🌅',
    'Güçlenmek istiyorsan, zayıflığınla yüzleş. 👊',
    'Antrenman yapmak için mükemmel zaman yoktur, sadece şimdi vardır. ⏰',
    'Kasların değil, karakterin seni taşır. 🚶',
    'Bugün yapamadığın, yarın daha zor olacak. 📈',
    'Her düşen ağırlık, bir adım daha güçlü olmak demektir. 🏋️',
    'Motivasyon seni başlatır, alışkanlık devam ettirir. 🔄',
    'Sen kendi kahramanın olmayı seç. 🦸',
    'Zor olan doğru olandır. ✅',
    'Vücut, zihnin teslim olmasından sonra teslim olur. 💪',
    'Progres, mükemmellik değil tutarlılıktır. 📊',
    'Bugün, dünden daha iyi ol. 📈',
    'Ağırları kaldır, ruhunu yükselt. 🚀',
    'Her antrenman, daha iyi bir sen için bir yatırımdır. 💰',
    'Zorluklara karşı durmak, güç demektir. 🛡️',
    'Hedefin yoksa, hedefsizlik hedefin demektir. 🎯',
    'Fitness bir hedef değil, yaşam tarzıdır. 🏃',
    'Sen ne kadar güçlü olduğunu henüz bilmiyorsun. 💪',
    'Pes etme, belki de en büyük zaferinin eşiğindesin. 🏆',
    'Antrenman acısı, pişmanlık acısından iyidir. 😌',
    'Kendini sev, kendini geliştir. ❤️',
    'Her gün biraz daha güçlü, biraz daha sağlıklı. 🌱',
    'Mükemmel vücut yoktur, sadece sürekli gelişen vücut vardır. 🔄',
  ];

  // Over 50 advice sentences
  final List<String> _adviceSentences = [
    'Haftada 3-4 gün ağırlık çalışması yap. Her kas grubunu haftada 2 kez çalıştır.',
    'Haftada 150 dakika orta yoğunlukta kardiyo yap. HIIT ile yağ yakımını hızlandır.',
    'Her antrenman sonrası 10-15 dakika stretching yap. Yoga ile esnekliğini artır.',
    'Vücut ağırlığının 1.6-2.2 katı kadar gram protein tüket. Kas gelişimi için kritik.',
    'Günde en az 2.5-3 litre su iç. Antrenman sırasında her 15 dakikada 200ml.',
    '7-9 saat kaliteli uyku al. 22:00-06:00 arası uyku hormonları en aktif.',
    'Antrenman öncesi 2-3 saat, sonrası 30 dakika içinde protein + karbonhidrat tüket.',
    'Isınma hareketleri ile kasları hazırla, sakatlanma riskini azalt.',
    'Progresif aşırı yüklenme prensibini uygula, ağırlıkları kademeli olarak artır.',
    'Compound hareketlere öncelik ver: squat, deadlift, bench press, pull-up.',
    'Her kas grubu için 8-12 tekrar aralığında 3-4 set yap.',
    'Antrenman sonrası soğuma hareketleri ile kalp atış hızını yavaşlat.',
    'Haftada en az 2 gün dinlenme yap, kasların kendini yenilemesine izin ver.',
    'Form ve teknik ağırlıktan daha önemlidir, doğru yapmaya odaklan.',
    'Kardiyo antrenmanlarında kalp atış hızını maksimum %85\'te tut.',
    'Esneklik antrenmanlarını haftada 3-4 kez yap, her pozisyonda 30 saniye tut.',
    'Antrenman öncesi 5-10 dakika hafif kardiyo ile vücudu ısıt.',
    'Ağırlık antrenmanlarında nefes kontrolüne dikkat et, güçlü hareketlerde nefes ver.',
    'Hedeflerini 3 aylık periyotlarda değerlendir ve gerekirse güncelle.',
    'Antrenman günlüğü tut, ilerlemeyi takip et ve motivasyonunu koru.',
    'Farklı antrenman türlerini dene: pilates, yoga, dans, yüzme.',
    'Antrenman yoğunluğunu haftalık olarak değiştir, monotony\'den kaçın.',
    'Kas gruplarını alternatif günlerde çalıştır, yeterli dinlenme sağla.',
    'Antrenman öncesi 2-3 saat aç karnına çalışma, enerji seviyeni koru.',
    'Antrenman sonrası 30 dakika içinde protein shake iç, kas onarımını hızlandır.',
    'Haftada en az 1 gün tam dinlenme yap, vücudunun toparlanmasına izin ver.',
    'Antrenman sırasında müzik dinle, performansını %15-20 artır.',
    'Antrenman öncesi 10-15 dakika meditasyon yap, zihinsel odaklanmayı artır.',
    'Farklı antrenman saatlerini dene, vücudunun en iyi performans gösterdiği zamanı bul.',
    'Antrenman sonrası soğuk duş al, kas ağrılarını azalt ve iyileşmeyi hızlandır.',
    'Haftada 2-3 gün HIIT antrenmanı yap, yağ yakımını maksimize et.',
    'Antrenman öncesi 5-10 dakika dinamik stretching yap, hareket aralığını artır.',
    'Antrenman sırasında su tüketimini takip et, dehidrasyondan kaçın.',
    'Antrenman sonrası 15-20 dakika hafif yürüyüş yap, laktik asidi temizle.',
    'Haftada 1 gün sadece esneklik antrenmanı yap, kas dengesini koru.',
    'Antrenman öncesi 2-3 saat kafein tüket, performansını artır.',
    'Antrenman sonrası 1-2 saat içinde kompleks karbonhidrat tüket, glikojen depolarını doldur.',
    'Farklı antrenman ekipmanları kullan: TRX, kettlebell, resistance band.',
    'Antrenman öncesi 10-15 dakika foam rolling yap, kas gerginliğini azalt.',
    'Haftada 1 gün sadece kardiyo yap, kalp sağlığını destekle.',
    'Antrenman sırasında nefes ritmini koru, oksijen alımını optimize et.',
    'Antrenman sonrası 30 dakika içinde BCAA tüket, kas yıkımını önle.',
    'Farklı antrenman yoğunluklarını dene: düşük, orta, yüksek.',
    'Antrenman öncesi 5-10 dakika hafif ağırlık ile kasları aktive et.',
    'Haftada 2-3 gün sadece üst vücut, 2-3 gün sadece alt vücut çalıştır.',
    'Antrenman sırasında set aralarında 60-90 saniye dinlen, ATP\'yi yenile.',
    'Antrenman sonrası 1-2 saat içinde omega-3 tüket, inflamasyonu azalt.',
    'Farklı antrenman hızlarını dene: yavaş, orta, hızlı kontraksiyon.',
    'Antrenman öncesi 10-15 dakika hafif jogging yap, vücut ısısını artır.',
    'Haftada 1 gün sadece denge antrenmanı yap, propriosepsiyonu geliştir.',
    'Antrenman sırasında kasları sık, mind-muscle connection kur.',
    'Antrenman sonrası 30 dakika içinde kreatin tüket, güç artışını destekle.',
    'Farklı antrenman pozisyonlarını dene: ayakta, oturarak, yatarak.',
    'Antrenman öncesi 5-10 dakika hafif ağırlık ile kasları ısıt.',
    'Haftada 2-3 gün sadece çekme, 2-3 gün sadece itme hareketleri yap.',
    'Antrenman sırasında set aralarında 30-60 saniye aktif dinlenme yap.',
    'Antrenman sonrası 1-2 saat içinde vitamin C tüket, bağışıklığı güçlendir.',
    'Farklı antrenman açılarını dene: farklı açılarda aynı hareketi yap.',
    'Antrenman öncesi 10-15 dakika hafif cycling yap, bacak kaslarını aktive et.',
    'Haftada 1 gün sadece core antrenmanı yap, merkez gücünü geliştir.',
    'Antrenman sırasında kasları kontrollü hareket ettir, momentum kullanma.',
    'Antrenman sonrası 30 dakika içinde glutamin tüket, bağırsak sağlığını destekle.',
  ];

  @override
  void initState() {
    super.initState();

    // Set daily rotating content based on current date
    _setDailyContent();
  }

  void _setDailyContent() {
    final today = DateTime.now();
    final dayOfYear = today.difference(DateTime(today.year, 1, 1)).inDays;

    // Daily motivation - changes each day
    _dailyMotivation =
        _motivationalQuotes[dayOfYear % _motivationalQuotes.length];

    // Daily advice - changes each day
    _dailyAdvice = _adviceSentences[dayOfYear % _adviceSentences.length];

    // Daily tips - 3 random tips each day
    final random = Random(dayOfYear); // Same seed for same day = same tips
    _dailyTips = List.from(_adviceSentences);
    _dailyTips.shuffle(random);
    _dailyTips = _dailyTips.take(3).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Özet'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        children: [
          // Hydration Reminder
          _buildHydrationReminder(),
          const SizedBox(height: AppConstants.paddingLarge),

          _buildMotivationCard(),
          const SizedBox(height: AppConstants.paddingMedium),
          const SizedBox(height: AppConstants.paddingMedium),
          _buildGeneralProgressChart(),
          const SizedBox(height: AppConstants.paddingMedium),
          _buildAdviceSection(),
          const SizedBox(height: AppConstants.paddingMedium),
          _buildNutritionSleepTips(),
        ],
      ),
    );
  }

  Widget _buildMotivationCard() {
    final tips = [
      'Bugün küçük bir adım, yarın büyük bir fark! 💪',
      'Düzenli uyku ve su tüketimi performansı artırır. 🌙💧',
      'Ağırlıkları az da olsa artırmaya devam et, tutarlılık kazandırır. 🏋️',
      'Isınmayı atlama, sakatlanma riskini azaltır. 🔥',
      'Her antrenman seni daha güçlü yapıyor! 🚀',
      'Hedeflerine odaklan, sonuçlar kendiliğinden gelecek. 🎯',
      'Vücudun yapabileceğinden çok daha fazlasını yapabilir, sınırın aklın. 🧠',
      'Bugün kendini zorla, yarın kendini gururlandır. ✨',
    ];
    tips.shuffle();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: AppColors.oceanGradient),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.emoji_emotions,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Günün Motivasyonu',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _dailyMotivation,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHydrationReminder() {
    final today = DateTime.now();
    final dayOfYear = today.difference(DateTime(today.year, 1, 1)).inDays;
    final random = Random(dayOfYear);

    final hydrationTips = [
      'Günde en az 2.5-3 litre su içmelisin. Vücudunun %60\'ı sudan oluşuyor! 💧',
      'Antrenman sırasında her 15-20 dakikada 150-200ml su iç. Performansını artır! 🏃‍♂️',
      'Sabah kalktığında 1-2 bardak su iç. Gecelik dehidratasyonu telafi et! ☀️',
      'Su içmeyi unutuyorsan saatlik hatırlatıcılar kur. Düzenli hidrasyon önemli! ⏰',
      'Terli antrenmanlardan sonra kaybettiğin sıvının %150\'ini geri al. Hızlı iyileşme! 💪',
      'Soguk su vücut ısısını düşürür, sıcak hava da performansını korur. Dengeli iç! 🌡️',
      'Kafein ve alkol sıvı kaybına neden olur. Bunları içtikten sonra extra su iç! ☕',
      'Meyve ve sebzeler de su kaynağıdır. Günlük ihtiyacının %20\'sini buradan karşıla! 🍎',
    ];

    final selectedTip = hydrationTips[random.nextInt(hydrationTips.length)];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.info.withValues(alpha: 0.8), AppColors.info],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: AppColors.info.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.water_drop, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Su İçme Hatırlatıcısı',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  selectedTip,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGeneralProgressChart() {
    return CustomCard(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.trending_up, color: AppColors.success),
                const SizedBox(width: 8),
                const Text(
                  'Genel İlerleme',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  titlesData: FlTitlesData(
                    bottomTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 44,
                        getTitlesWidget: (v, m) => Text(
                          '${v.toStringAsFixed(1)} kg',
                          style: TextStyle(
                            color: AppColors.grey600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(show: true),
                  borderData: FlBorderData(
                    show: true,
                    border: Border.all(color: AppColors.grey300),
                  ),
                  minX: 0,
                  maxX: 10.toDouble(), // Placeholder for maxX
                  minY: 0,
                  maxY: 100.toDouble(), // Placeholder for maxY
                  lineBarsData: [
                    LineChartBarData(
                      spots: [FlSpot(0.0, 70.0), FlSpot(10.0, 80.0)],
                      isCurved: true,
                      gradient: LinearGradient(colors: AppColors.oceanGradient),
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: AppColors.success.withValues(alpha: 0.12),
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

  Widget _buildAdviceSection() {
    return CustomCard(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.psychology, color: AppColors.primary),
                const SizedBox(width: 8),
                const Text(
                  'Kişisel Antrenman Tavsiyeleri',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildAdviceItem(
              'Güç Antrenmanı',
              _dailyAdvice,
              Icons.fitness_center,
              AppColors.primary,
            ),
            const SizedBox(height: 12),
            _buildAdviceItem(
              'Kardiyo',
              _dailyTips.first,
              Icons.directions_run,
              AppColors.secondary,
            ),
            const SizedBox(height: 12),
            _buildAdviceItem(
              'Esneklik',
              _dailyTips.last,
              Icons.accessibility_new,
              AppColors.accent,
            ),
            const SizedBox(height: 12),
            _buildAdviceItem(
              'Beslenme Zamanlaması',
              'Antrenman öncesi 2-3 saat, sonrası 30 dakika içinde uygun besinleri tüket.',
              Icons.schedule,
              AppColors.warning,
            ),
            const SizedBox(height: 12),
            _buildAdviceItem(
              'Dinlenme & İyileşme',
              'Kas grupları arasında 48-72 saat dinlenme ver. Aktif dinlenme günleri ekle.',
              Icons.spa,
              AppColors.info,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionSleepTips() {
    return CustomCard(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.restaurant, color: AppColors.success),
                const SizedBox(width: 8),
                const Text(
                  'Beslenme & Uyku Tavsiyeleri',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTipItem(
              'Protein Alımı',
              'Vücut ağırlığının 1.6-2.2 katı kadar gram protein tüket. Kas gelişimi için kritik.',
              Icons.egg_alt,
              AppColors.success,
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Karbonhidrat Zamanlaması',
              'Antrenman öncesi kompleks, sonrası basit karbonhidrat tüket. Enerji ve iyileşme.',
              Icons.grain,
              AppColors.primary,
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Sağlıklı Yağlar',
              'Günlük kalorinin %20-30\'u sağlıklı yağlardan gelsin. Omega-3 ekle.',
              Icons.eco,
              AppColors.accent,
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Uyku Kalitesi',
              '7-9 saat uyku, oda sıcaklığı 18-20°C, karanlık ortam. Telefonu uzak tut.',
              Icons.bedtime,
              AppColors.warning,
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Uyku Öncesi Rutin',
              'Yatmadan 2 saat önce elektronik cihazları kapat. Kitap oku, meditasyon yap.',
              Icons.auto_stories,
              AppColors.info,
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Vitamin & Mineral',
              'D3, B12, Magnezyum, Çinko seviyelerini kontrol ettir. Eksikleri gider.',
              Icons.medication,
              AppColors.secondary,
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Öğün Sıklığı',
              'Günde 4-6 küçük öğün ye. Metabolizmayı hızlandırır, kan şekerini dengeler.',
              Icons.restaurant_menu,
              AppColors.success,
            ),
            const SizedBox(height: 12),
            _buildTipItem(
              'Stres Yönetimi',
              'Günlük 10-15 dakika meditasyon. Stres kortizol seviyesini artırır.',
              Icons.self_improvement,
              AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdviceItem(
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(fontSize: 14, color: AppColors.grey700),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTipItem(
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(fontSize: 14, color: AppColors.grey700),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

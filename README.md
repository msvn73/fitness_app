# Fitness Tracker App 🏋️‍♂️

Modern, kullanıcı dostu ve estetik bir fitness mobil uygulaması. Flutter ile geliştirilmiş, hem Android hem de iOS için optimize edilmiştir.

## 📱 Özellikler

### ✅ Tamamlanan Özellikler

1. **Modern Dashboard**
   - Bugünün antrenman özeti
   - Güncel kilo bilgisi
   - Motivasyon sözleri
   - Son aktiviteler görüntüleme

2. **Navigation Sistemi**
   - 5 ana sekme (Ana Sayfa, Antrenman, Ağırlık, Vücut, İlerleme)
   - Modern bottom navigation bar
   - Smooth geçişler

3. **Reusable Components**
   - CustomButton (4 farklı tarz)
   - CustomCard (Dashboard, Gradient, List, Compact)
   - DashboardCard ve DashboardSummaryCard
   - MotivationalCard

4. **Modern Tema Sistemi**
   - Light ve Dark mode desteği
   - Material 3 tasarım
   - Google Fonts (Poppins)
   - Pastel renk paleti

### 🚧 Planlanan Özellikler

1. **Antrenman Yönetimi**
   - Özel antrenman programları oluşturma
   - Egzersiz ekleme/düzenleme/silme
   - Antrenman geçmişi

2. **Ağırlık Takibi**
   - Kaldırılan ağırlıkları kaydetme
   - Tarih bazlı görüntüleme
   - İlerleme grafikleri

3. **Vücut Ölçümleri**
   - Kilo ve boy takibi
   - BMI hesaplama
   - Değişim grafikleri

4. **İlerleme & İstatistikler**
   - Grafik görüntüleme (fl_chart)
   - Antrenman sıklığı analizi
   - Hedef belirleme

5. **Veri Yönetimi**
   - SQLite yerel veritabanı
   - Firebase entegrasyonu hazırlığı
   - Offline çalışma

## 🛠️ Teknik Detaylar

### Kullanılan Teknolojiler
- **Framework**: Flutter 3.x
- **State Management**: Provider (hazırlık yapıldı)
- **Database**: SQLite (sqflite) - planlanan
- **Charts**: fl_chart - planlanan
- **Fonts**: Google Fonts (Poppins)
- **Icons**: Material Icons + Flutter SVG

### Proje Yapısı
```
lib/
├── constants/          # Sabitler
│   ├── app_colors.dart    # Renk paleti
│   ├── app_constants.dart # Genel sabitler
│   └── app_theme.dart     # Tema yapılandırması
├── widgets/            # Reusable bileşenler
│   ├── custom_button.dart
│   ├── custom_card.dart
│   ├── dashboard_card.dart
│   ├── motivational_card.dart
│   └── bottom_navigation.dart
├── screens/            # Ekranlar
│   ├── main_screen.dart
│   ├── home_screen.dart
│   ├── workout_screen.dart
│   ├── weight_tracking_screen.dart
│   ├── body_measurement_screen.dart
│   └── progress_screen.dart
├── models/             # Veri modelleri (planlanan)
├── providers/          # State management (planlanan)
└── utils/              # Yardımcı fonksiyonlar (planlanan)

assets/
├── data/               # JSON verileri
│   └── motivational_quotes.json
├── images/             # Resimler
└── icons/              # Özel ikonlar
```

## 🚀 Kurulum

1. **Flutter SDK'yı yükleyin** (3.0.0 veya üzeri)
2. **Proje bağımlılıklarını yükleyin:**
   ```bash
   flutter pub get
   ```
3. **Uygulamayı çalıştırın:**
   ```bash
   flutter run
   ```

## 📦 Bağımlılıklar

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1          # State management
  sqflite: ^2.3.0           # Local database
  fl_chart: ^0.65.0         # Charts
  google_fonts: ^6.1.0     # Custom fonts
  intl: ^0.19.0             # Internationalization
  flutter_svg: ^2.0.9      # SVG support
```

## 🎨 Tasarım Sistemi

### Renk Paleti
- **Primary**: #6366F1 (Modern mavi)
- **Secondary**: #10B981 (Yeşil)
- **Accent**: #F59E0B (Turuncu)
- **Neutral**: Gri tonları (50-900)

### Typography
- **Font Family**: Poppins
- **Sizes**: 12px - 32px
- **Weights**: Regular, Medium, SemiBold, Bold

### Spacing System
- **Small**: 8px
- **Medium**: 16px
- **Large**: 24px
- **XLarge**: 32px

## 🔮 Gelecek Planları

1. **Provider ile state management**
2. **SQLite veritabanı entegrasyonu**
3. **Firebase authentication ve sync**
4. **Grafik ve istatistikler**
5. **Çoklu dil desteği**
6. **Push notifications**
7. **Apple Health / Google Fit entegrasyonu**

## 📱 Screenshots

*Ana Dashboard ekranı modern kart tasarımı ile hazır durumda.*

## 👨‍💻 Geliştirici Notları

Bu proje fitness uygulaması geliştirmek isteyenler için mükemmel bir başlangıç noktasıdır. Modüler yapısı sayesinde kolayca genişletilebilir ve özelleştirilebilir.

### Önemli Dosyalar:
- `lib/main.dart` - Uygulama giriş noktası
- `lib/screens/home_screen.dart` - Ana dashboard
- `lib/constants/app_theme.dart` - Tema yapılandırması
- `lib/widgets/` - Tüm reusable bileşenler

---

**🎯 Hedef**: Komple, modern ve kullanıcı dostu bir fitness tracking uygulaması oluşturmak.
# Mini Katalog

Flutter ile geliştirilmiş basit bir mobil ürün kataloğu uygulaması.
Ana sayfa (arama, kategori filtresi, ürün ızgarası), ürün detayı ve sepet
(adet artırma/azaltma, toplam, checkout simülasyonu) ekranlarından oluşur.
Ürün verisi `assets/data/products.json` dosyasından okunur (JSON simülasyonu).

## Kullanılan Flutter Sürümü

- Flutter 3.47.4 (stable)
- Dart 3.13.3

## Çalıştırma Adımları

1. Flutter SDK'yı kurun: https://docs.flutter.dev/get-started/install
2. Repoyu klonlayın:
   ```bash
   git clone https://github.com/edanurkil/mini_katalog.git
   cd mini_katalog
   ```
3. Paketleri indirin:
   ```bash
   flutter pub get
   ```
4. Android emülatörünü başlatın ya da cihaz bağlayın, sonra:
   ```bash
   flutter run
   ```

## Özellikler

- StatelessWidget / StatefulWidget kullanımı
- Named Routes, `MaterialPageRoute`, Route Arguments
- JSON model sınıfı (`fromJson` / `toJson`)
- `GridView.builder` ve `ListView` ile listeleme
- `Image.asset` ve `Image.network`
- Arama ve kategori filtreleme
- Sepet için basit state yönetimi (`ChangeNotifier`)
- Uygulamada Flutter SDK dışında ek paket kullanılmamıştır

## Ekran Görüntüleri

| Ana Sayfa | Arama | Detay |
| :---: | :---: | :---: |
| ![Ana Sayfa](screenshots/home.png) | ![Arama](screenshots/search.png) | ![Detay](screenshots/detail.png) |

| Sepet | Boş Sepet |
| :---: | :---: |
| ![Sepet](screenshots/cart.png) | ![Boş Sepet](screenshots/empty_cart.png) |

## Klasör Yapısı

```
lib/
├── data/      veri okuma (repository)
├── models/    veri modeli
├── routes/    sayfa isimleri
├── screens/   ekranlar
├── state/     sepet
├── theme/     renk ve stiller
├── utils/     yardımcı fonksiyonlar
└── widgets/   tekrar kullanılan parçalar
```

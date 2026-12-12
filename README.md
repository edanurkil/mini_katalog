# Mini Katalog

Flutter ile geliştirilmiş basit bir mobil ürün kataloğu uygulaması.
Ana sayfa (arama, kategori filtresi, ürün ızgarası), ürün detayı ve sepet
(adet artırma/azaltma, toplam, checkout simülasyonu) ekranlarından oluşur.
Ürün verisi `assets/data/products.json` dosyasından okunur (JSON simülasyonu).

## Kullanılan Flutter Sürümü

- Flutter X.XX.X (stable)
- Dart X.X.X

## Çalıştırma Adımları

1. Flutter SDK'yı kurun: https://docs.flutter.dev/get-started/install
2. Repoyu klonlayın:
   ```bash
   git clone https://github.com/<kullanici-adi>/mini_katalog.git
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
- Ekstra paket kullanılmamıştır

## Ekran Görüntüleri

| Ana Sayfa | Arama | Detay |
| :---: | :---: | :---: |
| <img src="home.png" width="220" alt="Ana Sayfa"> | <img src="search.png" width="220" alt="Arama"> | <img src="detail.png" width="220" alt="Detay"> |

| Sepet | Boş Sepet |
| :---: | :---: |
| <img src="cart.png" width="220" alt="Sepet"> | <img src="empty%20cart.png" width="220" alt="Boş Sepet"> |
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

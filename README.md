# Mini Katalog Uygulaması (Flutter)

Minimalist, temiz mimariye ve modüler klasör yapısına sahip, harici paket bağımlılığı olmadan yalnızca Flutter (`material.dart`) ve Dart standart kütüphaneleri (`dart:convert`) kullanılarak geliştirilmiş Apple ekosistemi ürün katalogu ve sepet uygulaması.

## Özellikler

- **Discover (Ana Sayfa):**
  - Dinamik sepet rozeti ile toplam ürün adedi takibi
  - Gerçek zamanlı ürün arama ve yatay kategori filtre chip'leri (`All`, `Audio`, `iPhone`, `Mac`, `iPad`, `Watch`)
  - Tıklanabilir **GIFT STORE** banner kartı ve `Gift Store Picks` alt penceresi
  - 2 sütunlu `GridView.builder` ürün vitrini ve `Navigator.pushNamed` ile rota geçişi
- **Product Detail (Ürün Detay Sayfası):**
  - `ModalRoute.of(context)?.settings.arguments` ile güvenli tip kontrolü ve veri alma
  - Ürün görsel alanı, açıklama (`Description`) ve teknik özellikler
  - Sepete ekleme aksiyonu ve `SnackBar` bildirimi
- **Cart (Sepet Sayfası):**
  - Boş sepet ve dolu sepet durumları için ayrı arayüzler
  - `+` / `-` adet kontrolleri, sepet öğesine dokunarak ürün detayına geçiş ve silmede `SnackBar` üzerinden `Undo` (Geri Al) desteği
  - `PriceFormatter` ile tutarlı toplam hesaplama ve sepet boşken pasif (`null`) `Checkout` butonu
- **Veri ve Yardımcı Katman:**
  - `assets/data/products.json` dosyasını `rootBundle` ile asenkron okuma ve hata durumunda güvenli yedek (`fallback`) veri desteği
  - Ortak `PriceFormatter` ve `CartItem` modelleri

## Kullanılan Flutter Sürümü ve Teknik Detaylar

- **Flutter SDK:** `3.50.3`
- **Android Hedef / API:** Android API `37` (`NDK 28.2.13676358`)
- **Paket Bağımlılıkları:** Ekstra üçüncü parti paket kullanılmamıştır (`package:flutter/material.dart` ve Dart standart kütüphaneleri).
- **State Yönetimi:** `StatefulWidget` ve `setState`

## Klasör Yapısı

```text
├── assets/
│   └── data/
│       └── products.json
├── lib/
│   ├── data/
│   │   └── mock_data.dart
│   ├── models/
│   │   ├── cart_item.dart
│   │   └── product_model.dart
│   ├── screens/
│   │   ├── cart_screen.dart
│   │   ├── home_screen.dart
│   │   └── product_detail_screen.dart
│   ├── utils/
│   │   └── price_formatter.dart
│   ├── widgets/
│   │   └── product_card.dart
│   └── main.dart
├── screenshots/
│   ├── discover.png
│   ├── product_detail.png
│   ├── cart_filled.png
│   └── cart_empty.png
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

## Kurulum ve Çalıştırma Adımları

1. **Repoyu ASCII karakter içermeyen bir dizine klonlayın (ör. `C:\dev\mini_katalog_flutter`):**
   ```bash
   git clone <GITHUB_REPO_URL>
   cd mini_katalog_flutter
   ```

2. **Bağımlılıkları yükleyin ve analiz/test komutlarını çalıştırın:**
   ```bash
   flutter pub get
   flutter analyze
   flutter test
   ```

3. **Emülatör veya fiziksel cihazı kontrol edin:**
   ```bash
   flutter devices
   ```

4. **Uygulamayı çalıştırın:**
   ```bash
   flutter run
   ```

## Ekran Görüntüleri

| Discover (Ana Sayfa) | Ürün Detayı (Product Detail) | Sepet - Dolu (Cart) | Sepet - Boş (Empty Cart) |
| :---: | :---: | :---: | :---: |
| ![Discover](screenshots/discover.png) | ![Product Detail](screenshots/product_detail.png) | ![Cart Filled](screenshots/cart_filled.png) | ![Cart Empty](screenshots/cart_empty.png) |
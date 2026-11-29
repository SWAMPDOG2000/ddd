# Imanly

Türkçe, hafif ve akıcı bir İslami yaşam uygulaması (Flutter).

## İlk sürümde neler var

- **Günün hadisi:** Buhârî ve Müslim'den seçilmiş Türkçe sahih hadisler. Her gün bir hadis, internet olmadan da görünür. sunnah.com API anahtarı verilirse hadisin Arapça aslı günde bir kez indirilir ve önbelleğe alınır.
- **Sıradaki namaz vakti:** Konuma göre cihazda hesaplanır (Diyanet'e yakın "Turkey" yöntemi), saniyelik geri sayım. Konum izni yoksa son konum veya İstanbul kullanılır.
- **Zikir ve dualar:** Arapça metin, Türkçe okunuş ve Türkçe anlam. İmsaktan ikindiye kadar sabah, ikindiden sonra akşam zikirleri otomatik açılır. Ekranın altında sabit, titreşimli ve sesli zikir tuşu. İlerleme gün bazında kaydedilir.
- **Kutlama:** Zikir hedef sayıya ulaşınca kısa konfeti animasyonu ve ses.

## Çalıştırma

```bash
flutter pub get
flutter run                                         # API anahtarı olmadan
flutter run --dart-define=SUNNAH_API_KEY=anahtar    # Arapça asılla birlikte
flutter build apk --release --dart-define=SUNNAH_API_KEY=anahtar
```

## Paketler

| Paket | Kullanım |
| --- | --- |
| adhan | Namaz vakitlerini cihazda hesaplama |
| geolocator | Konum (düşük doğruluk, pil dostu) |
| just_audio | Zikir ve kutlama sesleri |
| hive_ce / hive_ce_flutter | Hadis ve zikir ilerlemesi önbelleği |
| http | sunnah.com API |
| intl | Türkçe tarih ve saat biçimi |

Kutlama animasyonu Lottie yerine CustomPainter ile çizilir: ek paket ve dosya gerektirmez, uygulama küçük kalır.

## Yapı

```
lib/
  core/        tema, depolama, ses ve titreşim
  features/
    hadith/    model, Türkçe hadis listesi, sunnah.com deposu, kart
    prayer/    vakit hesabı, konum, geri sayım kartı
    dhikr/     zikir verisi, sayaç, kutlama, ekran
  home/        alt gezinmeli ana iskelet
```

## Test

```bash
flutter analyze
flutter test
```

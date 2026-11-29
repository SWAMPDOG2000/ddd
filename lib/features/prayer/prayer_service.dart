import 'package:adhan/adhan.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/storage.dart';

/// Konum bilgisi; izin yoksa son bilinen veya varsayılan (İstanbul) konum.
class PrayerLocation {
  const PrayerLocation(this.latitude, this.longitude, {this.isDefault = false});
  final double latitude;
  final double longitude;
  final bool isDefault;

  static const istanbul = PrayerLocation(41.0082, 28.9784, isDefault: true);
}

/// Tek bir vakit: Türkçe adı ve saati.
class PrayerSlot {
  const PrayerSlot(this.prayer, this.name, this.time);
  final Prayer prayer;
  final String name;
  final DateTime time;
}

/// Namaz vakitlerini tamamen cihazda hesaplar (internet gerekmez).
/// Hesaplama yöntemi Diyanet'e yakın sonuç veren "Turkey" yöntemidir.
class PrayerService {
  static const _locKey = 'prayer.location';

  static const names = {
    Prayer.fajr: 'İmsak',
    Prayer.sunrise: 'Güneş',
    Prayer.dhuhr: 'Öğle',
    Prayer.asr: 'İkindi',
    Prayer.maghrib: 'Akşam',
    Prayer.isha: 'Yatsı',
  };

  static CalculationParameters get _params =>
      CalculationMethod.turkey.getParameters()..madhab = Madhab.shafi;

  /// Önbellekteki konum; ilk karede anında vakit göstermek için senkron.
  PrayerLocation cachedLocation() {
    final m = AppStorage.get<Map>(_locKey);
    if (m == null) return PrayerLocation.istanbul;
    return PrayerLocation((m['lat'] as num).toDouble(), (m['lng'] as num).toDouble());
  }

  /// Konumu günceller. İzin reddedilirse önbellekteki konum döner.
  Future<PrayerLocation> refreshLocation() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return cachedLocation();
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
        return cachedLocation();
      }
      // Vakit hesabı için kaba konum yeterli; düşük doğruluk pil dostudur.
      final pos = await Geolocator.getLastKnownPosition() ??
          await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.low,
              timeLimit: Duration(seconds: 10),
            ),
          );
      await AppStorage.put(_locKey, {'lat': pos.latitude, 'lng': pos.longitude});
      return PrayerLocation(pos.latitude, pos.longitude);
    } catch (_) {
      return cachedLocation();
    }
  }

  /// Verilen günün beş vakti ve güneş doğuşu.
  static List<PrayerSlot> dayTimes(PrayerLocation loc, DateTime day) {
    final pt = PrayerTimes(
      Coordinates(loc.latitude, loc.longitude),
      DateComponents(day.year, day.month, day.day),
      _params,
    );
    return [
      PrayerSlot(Prayer.fajr, names[Prayer.fajr]!, pt.fajr),
      PrayerSlot(Prayer.sunrise, names[Prayer.sunrise]!, pt.sunrise),
      PrayerSlot(Prayer.dhuhr, names[Prayer.dhuhr]!, pt.dhuhr),
      PrayerSlot(Prayer.asr, names[Prayer.asr]!, pt.asr),
      PrayerSlot(Prayer.maghrib, names[Prayer.maghrib]!, pt.maghrib),
      PrayerSlot(Prayer.isha, names[Prayer.isha]!, pt.isha),
    ];
  }

  /// Şu andan sonraki ilk vakit; yatsıdan sonra yarının imsakı.
  static PrayerSlot nextPrayer(PrayerLocation loc, DateTime now) {
    for (final slot in dayTimes(loc, now)) {
      if (slot.time.isAfter(now)) return slot;
    }
    return dayTimes(loc, now.add(const Duration(days: 1))).first;
  }

  /// Sabah zikirleri imsaktan ikindiye kadar, akşam zikirleri ikindiden
  /// ertesi imsaka kadar gösterilir.
  static bool isMorning(PrayerLocation loc, DateTime now) {
    final t = dayTimes(loc, now);
    final fajr = t.first.time;
    final asr = t.firstWhere((s) => s.prayer == Prayer.asr).time;
    return !now.isBefore(fajr) && now.isBefore(asr);
  }
}

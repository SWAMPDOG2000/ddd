import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imanly/features/prayer/prayer_service.dart';

void main() {
  const loc = PrayerLocation.istanbul;

  test('vakitler sıralı', () {
    final t = PrayerService.dayTimes(loc, DateTime(2026, 11, 29));
    for (var i = 1; i < t.length; i++) {
      expect(t[i].time.isAfter(t[i - 1].time), isTrue);
    }
  });

  test('yatsıdan sonra sıradaki vakit yarının imsakı', () {
    final day = DateTime(2026, 11, 29);
    final isha = PrayerService.dayTimes(loc, day).last.time;
    final next = PrayerService.nextPrayer(loc, isha.add(const Duration(minutes: 1)));
    expect(next.prayer, Prayer.fajr);
    expect(next.time.day, 30);
  });

  test('öğleden önce sıradaki vakit öğle', () {
    final t = PrayerService.dayTimes(loc, DateTime(2026, 11, 29));
    final dhuhr = t.firstWhere((s) => s.prayer == Prayer.dhuhr).time;
    final next = PrayerService.nextPrayer(loc, dhuhr.subtract(const Duration(minutes: 5)));
    expect(next.prayer, Prayer.dhuhr);
  });

  test('sabah/akşam ayrımı imsak ve ikindiye göre', () {
    final t = PrayerService.dayTimes(loc, DateTime(2026, 11, 29));
    final fajr = t.first.time;
    final asr = t.firstWhere((s) => s.prayer == Prayer.asr).time;
    expect(PrayerService.isMorning(loc, fajr.add(const Duration(minutes: 1))), isTrue);
    expect(PrayerService.isMorning(loc, asr.add(const Duration(minutes: 1))), isFalse);
    expect(PrayerService.isMorning(loc, fajr.subtract(const Duration(minutes: 1))), isFalse);
  });
}

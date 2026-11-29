import 'package:flutter_test/flutter_test.dart';
import 'package:imanly/features/dhikr/adhkar.dart';
import 'package:imanly/features/dhikr/dhikr_controller.dart';

import 'test_helpers.dart';

void main() {
  setUp(setUpStorage);

  test('her zikrin Arapça metni, okunuşu ve Türkçe anlamı var', () {
    for (final d in [...morningAdhkar, ...eveningAdhkar]) {
      expect(d.arabic, isNotEmpty, reason: d.id);
      expect(d.reading, isNotEmpty, reason: d.id);
      expect(d.meaning, isNotEmpty, reason: d.id);
      expect(d.count, greaterThan(0));
    }
  });

  test('hedefe ulaşınca bir kez true döner ve fazla sayılmaz', () {
    final c = DhikrController(period: DhikrPeriod.morning);
    final target = c.current.count;
    final results = [for (var i = 0; i < target + 2; i++) c.increment()];
    expect(results.where((r) => r).length, 1);
    expect(results[target - 1], isTrue);
    expect(c.count.value, target);
  });

  test('ilerleme kaydedilir ve yeniden açılınca sıradaki zikirden başlar', () {
    final c = DhikrController(period: DhikrPeriod.evening);
    final first = c.current;
    for (var i = 0; i < first.count; i++) {
      c.increment();
    }
    final reopened = DhikrController(period: DhikrPeriod.evening);
    expect(reopened.isDone(first), isTrue);
    expect(reopened.current.id, isNot(first.id));
  });

  test('advance sıradaki tamamlanmamış zikre geçer', () {
    final c = DhikrController(period: DhikrPeriod.morning);
    for (var i = 0; i < c.current.count; i++) {
      c.increment();
    }
    c.advance();
    expect(c.index, 1);
    expect(c.count.value, 0);
  });
}

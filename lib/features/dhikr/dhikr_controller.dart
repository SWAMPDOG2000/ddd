import 'package:flutter/foundation.dart';

import '../../core/storage.dart';
import '../hadith/hadith_repository.dart';
import 'adhkar.dart';

enum DhikrPeriod { morning, evening }

/// Zikir sayaçlarını tutar; ilerleme gün ve vakit (sabah/akşam) bazında
/// cihazda saklanır, böylece uygulama kapansa da kaldığı yerden devam eder.
class DhikrController extends ChangeNotifier {
  DhikrController({required DhikrPeriod period, DateTime Function()? clock})
      : _period = period, // ignore: prefer_initializing_formals
        _clock = clock ?? DateTime.now {
    _load();
  }

  final DateTime Function() _clock;
  DhikrPeriod _period;
  int _index = 0;
  final Map<String, int> _counts = {};

  /// Sadece sayaç değerini dinlemek isteyen tuş için; tüm ekranı yeniden
  /// çizmeden günceller.
  final ValueNotifier<int> count = ValueNotifier(0);

  DhikrPeriod get period => _period;
  int get index => _index;
  List<Dhikr> get items => _period == DhikrPeriod.morning ? morningAdhkar : eveningAdhkar;
  Dhikr get current => items[_index];
  int countOf(Dhikr d) => _counts[d.id] ?? 0;
  bool isDone(Dhikr d) => countOf(d) >= d.count;
  bool get allDone => items.every(isDone);
  int get doneCount => items.where(isDone).length;

  String get _storageKey =>
      'dhikr.${HadithRepository.dayKey(_clock())}.${_period.name}';

  void _load() {
    _counts
      ..clear()
      ..addAll((AppStorage.get<Map>(_storageKey) ?? const {})
          .map((k, v) => MapEntry(k as String, v as int)));
    final firstOpen = items.indexWhere((d) => !isDone(d));
    _index = firstOpen < 0 ? 0 : firstOpen;
    count.value = countOf(current);
  }

  void _save() => AppStorage.put(_storageKey, Map<String, int>.from(_counts));

  void setPeriod(DhikrPeriod p) {
    if (p == _period) return;
    _period = p;
    _load();
    notifyListeners();
  }

  void select(int i) {
    if (i == _index || i < 0 || i >= items.length) return;
    _index = i;
    count.value = countOf(current);
    notifyListeners();
  }

  /// Sayacı bir artırır. Hedefe tam o anda ulaşıldıysa `true` döner.
  bool increment() {
    final d = current;
    final c = countOf(d);
    if (c >= d.count) return false;
    _counts[d.id] = c + 1;
    count.value = c + 1;
    _save();
    final reached = c + 1 == d.count;
    if (reached) notifyListeners();
    return reached;
  }

  /// Tamamlanan zikirden sonra sıradaki tamamlanmamış zikre geçer.
  void advance() {
    for (var step = 1; step <= items.length; step++) {
      final i = (_index + step) % items.length;
      if (!isDone(items[i])) {
        select(i);
        return;
      }
    }
  }

  void resetCurrent() {
    _counts.remove(current.id);
    count.value = 0;
    _save();
    notifyListeners();
  }

  @override
  void dispose() {
    count.dispose();
    super.dispose();
  }
}

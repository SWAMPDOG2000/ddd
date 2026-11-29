import 'package:hive_ce_flutter/hive_ce_flutter.dart';

/// Basit anahtar/değer önbelleği. Kod üretimi gerektirmemesi için
/// değerler JSON uyumlu Map/List/primitive olarak saklanır.
abstract final class AppStorage {
  static const _boxName = 'imanly';
  static late Box<dynamic> _box;

  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox<dynamic>(_boxName);
  }

  static T? get<T>(String key) {
    final value = _box.get(key);
    return value is T ? value : null;
  }

  static Future<void> put(String key, Object? value) => _box.put(key, value);

  /// Testlerde gerçek Hive yerine bellek içi kutu kullanmak için.
  static void useBox(Box<dynamic> box) => _box = box;
}

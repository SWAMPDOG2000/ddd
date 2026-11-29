import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/storage.dart';
import 'hadith.dart';
import 'turkish_hadiths.dart';

/// Günün hadisini seçer. Metin her zaman Türkçedir ve cihazda gömülü
/// listeden gelir, bu yüzden internet olmadan da anında görünür.
///
/// sunnah.com Türkçe çeviri sunmadığı için API yalnızca hadisin Arapça
/// aslını getirmek için kullanılır. Bu istek günde en fazla bir kez yapılır
/// ve sonucu önbelleğe alınır. Anahtar derleme sırasında verilir:
/// `flutter run --dart-define=SUNNAH_API_KEY=anahtar`
class HadithRepository {
  HadithRepository({http.Client? client, String? apiKey, DateTime Function()? clock})
      : _client = client ?? http.Client(),
        _apiKey = apiKey ?? const String.fromEnvironment('SUNNAH_API_KEY'),
        _clock = clock ?? DateTime.now;

  final http.Client _client;
  final String _apiKey;
  final DateTime Function() _clock;

  static const _cacheKey = 'hadith.arabic';
  static const _baseUrl = 'https://api.sunnah.com/v1';

  bool get hasApiKey => _apiKey.isNotEmpty;

  static String dayKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Tarihe göre sabit seçim: aynı gün hep aynı hadis, her gün farklı.
  static Hadith forDate(DateTime date) {
    final dayOfYear = date.difference(DateTime(date.year)).inDays;
    return turkishHadiths[(date.year * 366 + dayOfYear) % turkishHadiths.length];
  }

  /// İlk karede gösterilecek hadis (önbellekte Arapça aslı varsa onunla).
  Hadith todayCached() {
    final h = forDate(_clock());
    return h.withArabic(_cachedArabic(h.ref));
  }

  String? _cachedArabic(String ref) {
    final c = AppStorage.get<Map>(_cacheKey);
    return c != null && c['ref'] == ref ? c['arabic'] as String? : null;
  }

  /// Günün hadisini, mümkünse Arapça aslıyla döner. Hata kullanıcıya
  /// yansıtılmaz; Türkçe metin her durumda gösterilir.
  Future<Hadith> today() async {
    final h = forDate(_clock());
    final cached = _cachedArabic(h.ref);
    if (cached != null || !hasApiKey) return h.withArabic(cached);
    try {
      final arabic = await _fetchArabic(h.ref);
      await AppStorage.put(_cacheKey, {'ref': h.ref, 'arabic': arabic});
      return h.withArabic(arabic);
    } catch (_) {
      return h;
    }
  }

  Future<String> _fetchArabic(String ref) async {
    final [collection, number] = ref.split(':');
    final uri = Uri.parse('$_baseUrl/collections/$collection/hadiths/$number');
    final res = await _client
        .get(uri, headers: {'X-API-Key': _apiKey})
        .timeout(const Duration(seconds: 8));
    if (res.statusCode != 200) throw http.ClientException('HTTP ${res.statusCode}', uri);
    final body = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
    final arabic = parseArabic(body);
    if (arabic == null || arabic.isEmpty) throw const FormatException('Arapça metin yok');
    return arabic;
  }

  /// sunnah.com hadis yanıtından Arapça metni çıkarır.
  static String? parseArabic(Map<String, dynamic> body) {
    final langs = (body['hadith'] as List?)?.cast<Map<String, dynamic>>() ?? const [];
    final ar = langs.where((h) => h['lang'] == 'ar').firstOrNull;
    final raw = ar?['body'] as String?;
    if (raw == null) return null;
    return raw
        .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
        .replaceAll(RegExp(r'<[^>]+>'), '')
        .replaceAll('&quot;', '"')
        .replaceAll('&amp;', '&')
        .replaceAll(RegExp(r'[ \t]+'), ' ')
        .trim();
  }
}

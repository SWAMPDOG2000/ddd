/// Günün hadisi: Türkçe metin, kaynak ve sunnah.com referansı.
class Hadith {
  const Hadith({
    required this.text,
    required this.source,
    required this.ref,
    this.narrator,
    this.arabic,
  });

  /// Türkçe metin.
  final String text;

  /// Türkçe kaynak gösterimi, örn. "Buhârî, Îmân 4".
  final String source;

  /// sunnah.com referansı, örn. "bukhari:10".
  final String ref;
  final String? narrator;

  /// Arapça aslı; API anahtarı varsa sunnah.com'dan çekilir.
  final String? arabic;

  String get url => 'https://sunnah.com/$ref';

  Hadith withArabic(String? value) => Hadith(
        text: text,
        source: source,
        ref: ref,
        narrator: narrator,
        arabic: value,
      );
}

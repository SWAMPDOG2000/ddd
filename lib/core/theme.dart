import 'package:material_ui/material_ui.dart';

/// Uygulama genelinde kullanılan renkler ve tema.
abstract final class ImanlyTheme {
  static const Color emerald = Color(0xFF0F6E56);
  static const Color gold = Color(0xFFC9A227);

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: emerald,
      brightness: brightness,
      secondary: gold,
    );
    return ThemeData(
      colorScheme: scheme,
      brightness: brightness,
      scaffoldBackgroundColor: scheme.surface,
      cardTheme: CardThemeData(
        elevation: 0,
        color: scheme.surfaceContainerHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: EdgeInsets.zero,
      ),
      // Sayfa geçişlerinde hafif ve akıcı animasyon.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}

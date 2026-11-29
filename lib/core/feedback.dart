import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

/// Zikir tuşu için titreşim ve ses geri bildirimi.
///
/// Sesler uygulama açılışını yavaşlatmamak için ilk kullanımda yüklenir ve
/// sonra bellekte tutulur. Hızlı ardışık dokunuşlarda gecikme olmaması için
/// her dokunuşta yeniden yükleme yerine başa sarılıp çalınır.
class FeedbackService {
  FeedbackService._();
  static final FeedbackService instance = FeedbackService._();

  AudioPlayer? _tap;
  AudioPlayer? _celebrate;
  bool soundEnabled = true;
  bool hapticsEnabled = true;

  Future<AudioPlayer> _load(String asset) async {
    final player = AudioPlayer(handleInterruptions: false);
    await player.setAsset(asset);
    return player;
  }

  Future<void> warmUp() async {
    try {
      _tap ??= await _load('assets/sounds/tap.wav');
      _celebrate ??= await _load('assets/sounds/celebrate.wav');
    } catch (_) {
      // Ses yüklenemezse uygulama sessiz çalışmaya devam eder.
    }
  }

  void tap() {
    if (hapticsEnabled) HapticFeedback.lightImpact();
    if (soundEnabled) _replay(_tap);
  }

  void celebrate() {
    if (hapticsEnabled) HapticFeedback.heavyImpact();
    if (soundEnabled) _replay(_celebrate);
  }

  void _replay(AudioPlayer? player) {
    if (player == null) {
      warmUp();
      return;
    }
    player.seek(Duration.zero).then((_) => player.play()).catchError((_) {});
  }

  Future<void> dispose() async {
    await _tap?.dispose();
    await _celebrate?.dispose();
    _tap = null;
    _celebrate = null;
  }
}

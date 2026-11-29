import 'dart:async';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'prayer_service.dart';

/// Sıradaki namaz vakti, geri sayım ve günün vakitleri.
///
/// Saniyelik güncelleme yalnızca geri sayım metnini yeniden çizer;
/// vakit listesi sadece vakit değiştiğinde yeniden hesaplanır.
class NextPrayerCard extends StatefulWidget {
  const NextPrayerCard({super.key, required this.location});
  final PrayerLocation location;

  @override
  State<NextPrayerCard> createState() => _NextPrayerCardState();
}

class _NextPrayerCardState extends State<NextPrayerCard> {
  late PrayerSlot _next;
  late List<PrayerSlot> _today;
  final _remaining = ValueNotifier<Duration>(Duration.zero);
  Timer? _timer;
  static final _hm = DateFormat.Hm('tr_TR');

  @override
  void initState() {
    super.initState();
    _recompute();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void didUpdateWidget(NextPrayerCard old) {
    super.didUpdateWidget(old);
    if (old.location != widget.location) _recompute();
  }

  void _recompute() {
    final now = DateTime.now();
    _today = PrayerService.dayTimes(widget.location, now);
    _next = PrayerService.nextPrayer(widget.location, now);
    _remaining.value = _next.time.difference(now);
  }

  void _tick() {
    final left = _next.time.difference(DateTime.now());
    if (left.isNegative) {
      setState(_recompute);
    } else {
      _remaining.value = left;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _remaining.dispose();
    super.dispose();
  }

  static String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Card(
      color: scheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.access_time_filled, color: scheme.onPrimary),
                const SizedBox(width: 8),
                Text('Sıradaki vakit',
                    style: theme.textTheme.titleMedium?.copyWith(color: scheme.onPrimary)),
                const Spacer(),
                if (widget.location.isDefault)
                  Text('Konum: İstanbul',
                      style: theme.textTheme.labelSmall
                          ?.copyWith(color: scheme.onPrimary.withValues(alpha: 0.8))),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(_next.name,
                    style: theme.textTheme.headlineMedium?.copyWith(
                        color: scheme.onPrimary, fontWeight: FontWeight.w700)),
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(_hm.format(_next.time),
                      style: theme.textTheme.titleMedium?.copyWith(color: scheme.onPrimary)),
                ),
                const Spacer(),
                RepaintBoundary(
                  child: ValueListenableBuilder<Duration>(
                    valueListenable: _remaining,
                    builder: (context, d, _) => Text(
                      _fmt(d),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: scheme.onPrimary,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final s in _today)
                  _TimeChip(
                    name: s.name,
                    time: _hm.format(s.time),
                    active: s.prayer == _next.prayer && s.time == _next.time,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  const _TimeChip({required this.name, required this.time, required this.active});
  final String name;
  final String time;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = active ? scheme.onSecondary : scheme.onPrimary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      decoration: BoxDecoration(
        color: active ? scheme.secondary : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Text(name, style: TextStyle(fontSize: 11, color: fg.withValues(alpha: 0.85))),
          const SizedBox(height: 2),
          Text(time, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: fg)),
        ],
      ),
    );
  }
}

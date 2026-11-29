import 'package:material_ui/material_ui.dart';

import '../../core/feedback.dart';
import '../prayer/prayer_service.dart';
import 'adhkar.dart';
import 'celebration.dart';
import 'counter_button.dart';
import 'dhikr_controller.dart';

/// Zikir ve dua ekranı. Saate göre sabah veya akşam zikirleri açılır;
/// sayaç tuşu ekranın altında sabittir, metin üstte kaydırılır.
class DhikrScreen extends StatefulWidget {
  const DhikrScreen({super.key, required this.location});

  final PrayerLocation location;

  @override
  State<DhikrScreen> createState() => _DhikrScreenState();
}

class _DhikrScreenState extends State<DhikrScreen> {
  late final DhikrController _ctrl = DhikrController(period: _periodNow());
  final _celebration = GlobalKey<CelebrationLayerState>();
  final _feedback = FeedbackService.instance;
  bool _celebrating = false;

  DhikrPeriod _periodNow() => PrayerService.isMorning(widget.location, DateTime.now())
      ? DhikrPeriod.morning
      : DhikrPeriod.evening;

  @override
  void initState() {
    super.initState();
    _feedback.warmUp();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _onTap() async {
    if (_celebrating) return;
    if (_ctrl.isDone(_ctrl.current)) {
      _ctrl.advance();
      return;
    }
    final reached = _ctrl.increment();
    if (!reached) {
      _feedback.tap();
      return;
    }
    _feedback.celebrate();
    _celebrating = true;
    final msg = _ctrl.allDone
        ? '${_ctrl.period == DhikrPeriod.morning ? 'Sabah' : 'Akşam'} zikirleri tamam!\nAllah kabul etsin'
        : 'Maşallah!\n${_ctrl.current.title} tamamlandı';
    await _celebration.currentState?.play(msg);
    _celebrating = false;
    if (mounted && !_ctrl.allDone) _ctrl.advance();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      children: [
        ListenableBuilder(
          listenable: _ctrl,
          builder: (context, _) {
            final d = _ctrl.current;
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: SegmentedButton<DhikrPeriod>(
                    segments: const [
                      ButtonSegment(
                        value: DhikrPeriod.morning,
                        label: Text('Sabah'),
                        icon: Icon(Icons.wb_sunny_outlined),
                      ),
                      ButtonSegment(
                        value: DhikrPeriod.evening,
                        label: Text('Akşam'),
                        icon: Icon(Icons.nights_stay_outlined),
                      ),
                    ],
                    selected: {_ctrl.period},
                    onSelectionChanged: (s) => _ctrl.setPeriod(s.first),
                  ),
                ),
                _DhikrStrip(controller: _ctrl),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOut,
                    child: _DhikrText(key: ValueKey('${_ctrl.period}-${d.id}'), dhikr: d),
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    border: Border(top: BorderSide(color: scheme.outlineVariant)),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 72,
                        child: Text(
                          '${_ctrl.doneCount}/${_ctrl.items.length}\ntamam',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: CounterButton(
                            key: ValueKey(d.id),
                            count: _ctrl.count,
                            target: d.count,
                            onTap: _onTap,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 72,
                        child: IconButton(
                          tooltip: 'Sıfırla',
                          onPressed: _ctrl.resetCurrent,
                          icon: const Icon(Icons.restart_alt),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        Positioned.fill(child: CelebrationLayer(key: _celebration)),
      ],
    );
  }
}

/// Üstte yatay zikir listesi; tamamlananlar işaretlenir.
class _DhikrStrip extends StatelessWidget {
  const _DhikrStrip({required this.controller});
  final DhikrController controller;

  @override
  Widget build(BuildContext context) {
    final items = controller.items;
    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final d = items[i];
          return ChoiceChip(
            selected: i == controller.index,
            avatar: controller.isDone(d) ? const Icon(Icons.check_circle, size: 18) : null,
            label: Text(d.title),
            onSelected: (_) => controller.select(i),
          );
        },
      ),
    );
  }
}

class _DhikrText extends StatelessWidget {
  const _DhikrText({super.key, required this.dhikr});
  final Dhikr dhikr;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text(dhikr.title, style: theme.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text('${dhikr.count} defa${dhikr.source != null ? ' · ${dhikr.source}' : ''}',
            style: theme.textTheme.bodySmall),
        const SizedBox(height: 16),
        Text(
          dhikr.arabic,
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
          style: theme.textTheme.headlineSmall?.copyWith(height: 1.9),
        ),
        const SizedBox(height: 16),
        Text(dhikr.reading,
            style: theme.textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic, height: 1.5)),
        const SizedBox(height: 12),
        Text(dhikr.meaning, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
      ],
    );
  }
}

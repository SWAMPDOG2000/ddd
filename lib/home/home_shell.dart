import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../features/dhikr/dhikr_screen.dart';
import '../features/hadith/hadith.dart';
import '../features/hadith/hadith_card.dart';
import '../features/hadith/hadith_repository.dart';
import '../features/prayer/next_prayer_card.dart';
import '../features/prayer/prayer_service.dart';

/// Alt gezinme çubuklu ana iskelet: "Bugün" ve "Zikir".
///
/// İlk kare önbellekteki verilerle anında çizilir; konum ve hadis
/// güncellemesi arka planda yapılıp gelince ekran yenilenir.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, this.prayerService, this.hadithRepository});

  final PrayerService? prayerService;
  final HadithRepository? hadithRepository;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  late final PrayerService _prayer = widget.prayerService ?? PrayerService();
  late final HadithRepository _hadiths = widget.hadithRepository ?? HadithRepository();
  late PrayerLocation _location = _prayer.cachedLocation();
  late Hadith _hadith = _hadiths.todayCached();
  int _tab = 0;

  @override
  void initState() {
    super.initState();
    // İlk kare çizildikten sonra başlat: açılış hızını etkilemesin.
    WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
  }

  Future<void> _refresh() async {
    final results = await Future.wait([_prayer.refreshLocation(), _hadiths.today()]);
    if (!mounted) return;
    setState(() {
      _location = results[0] as PrayerLocation;
      _hadith = results[1] as Hadith;
    });
  }

  @override
  Widget build(BuildContext context) {
    final today = DateFormat('d MMMM y, EEEE', 'tr_TR').format(DateTime.now());
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Imanly', style: TextStyle(fontWeight: FontWeight.w700)),
            Text(today, style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _tab,
          children: [
            RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  NextPrayerCard(location: _location),
                  const SizedBox(height: 16),
                  HadithCard(hadith: _hadith),
                ],
              ),
            ),
            // Zikir ekranı ilk açılışta kurulur, sonra durumu korunur.
            _tab == 1 || _dhikrBuilt
                ? DhikrScreen(location: _location)
                : const SizedBox.shrink(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() {
          _tab = i;
          if (i == 1) _dhikrBuilt = true;
        }),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.today_outlined), selectedIcon: Icon(Icons.today), label: 'Bugün'),
          NavigationDestination(icon: Icon(Icons.touch_app_outlined), selectedIcon: Icon(Icons.touch_app), label: 'Zikir'),
        ],
      ),
    );
  }

  bool _dhikrBuilt = false;
}

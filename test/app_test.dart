import 'package:flutter_test/flutter_test.dart';
import 'package:imanly/app.dart';
import 'package:imanly/features/dhikr/counter_button.dart';
import 'package:imanly/features/hadith/hadith_repository.dart';
import 'package:imanly/features/prayer/prayer_service.dart';
import 'package:imanly/home/home_shell.dart';
import 'package:material_ui/material_ui.dart';

import 'test_helpers.dart';

class _FakePrayer extends PrayerService {
  @override
  Future<PrayerLocation> refreshLocation() async => PrayerLocation.istanbul;
}

void main() {
  setUp(setUpStorage);

  testWidgets('ana ekran vakit ve hadis gösterir, zikir tuşu sayar ve kutlar', (tester) async {
    await tester.pumpWidget(const ImanlyApp());
    // Uygulamanın gerçek ana ekranı yerine konum izni istemeyen sahte servis.
    await tester.pumpWidget(MaterialApp(
      home: HomeShell(prayerService: _FakePrayer(), hadithRepository: HadithRepository(apiKey: '')),
    ));
    await tester.pump();
    expect(find.text('Sıradaki vakit'), findsOneWidget);
    expect(find.text('Günün Hadisi'), findsOneWidget);

    await tester.tap(find.text('Zikir'));
    await tester.pumpAndSettle();
    expect(find.byType(CounterButton), findsOneWidget);

    // İlk zikir 1 defa okunur: tek dokunuşta kutlama çıkmalı.
    await tester.tap(find.byType(CounterButton));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.textContaining('tamamlandı'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.textContaining('tamamlandı'), findsNothing);
    expect(find.textContaining(RegExp(r'^1/1\d')), findsOneWidget);
  });
}

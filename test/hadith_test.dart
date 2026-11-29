import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:imanly/features/hadith/hadith_repository.dart';
import 'package:imanly/features/hadith/turkish_hadiths.dart';

import 'test_helpers.dart';

void main() {
  setUp(setUpStorage);

  test('aynı gün aynı hadis, ertesi gün farklı hadis', () {
    final a = HadithRepository.forDate(DateTime(2026, 11, 29, 6));
    final b = HadithRepository.forDate(DateTime(2026, 11, 29, 23));
    final c = HadithRepository.forDate(DateTime(2026, 11, 30));
    expect(a.ref, b.ref);
    expect(a.ref, isNot(c.ref));
  });

  test('tüm hadislerin geçerli bir sunnah.com referansı var', () {
    for (final h in turkishHadiths) {
      expect(h.ref, matches(RegExp(r'^(bukhari|muslim):\d+$')), reason: h.text);
      expect(h.text, isNotEmpty);
    }
  });

  test('anahtar yoksa ağ isteği yapılmaz, Türkçe hadis döner', () async {
    var calls = 0;
    final repo = HadithRepository(
      apiKey: '',
      client: MockClient((_) async {
        calls++;
        return http.Response('', 500);
      }),
    );
    final h = await repo.today();
    expect(calls, 0);
    expect(h.arabic, isNull);
    expect(h.text, isNotEmpty);
  });

  test('anahtar varsa Arapça aslı günde bir kez çekilir ve önbelleğe alınır', () async {
    var calls = 0;
    final now = DateTime(2026, 11, 29);
    final expectedRef = HadithRepository.forDate(now).ref;
    final repo = HadithRepository(
      apiKey: 'k',
      clock: () => now,
      client: MockClient((req) async {
        calls++;
        expect(req.headers['X-API-Key'], 'k');
        expect(req.url.path, '/v1/collections/${expectedRef.replaceFirst(':', '/hadiths/')}');
        return http.Response.bytes(
          utf8.encode(jsonEncode({
            'hadith': [
              {'lang': 'en', 'body': '<p>English</p>'},
              {'lang': 'ar', 'body': '<p>إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ</p>'},
            ],
          })),
          200,
        );
      }),
    );
    final first = await repo.today();
    final second = await repo.today();
    expect(first.arabic, 'إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ');
    expect(second.arabic, first.arabic);
    expect(repo.todayCached().arabic, first.arabic);
    expect(calls, 1);
  });

  test('ağ hatasında Türkçe metin yine gösterilir', () async {
    final repo = HadithRepository(
      apiKey: 'k',
      client: MockClient((_) async => throw http.ClientException('offline')),
    );
    final h = await repo.today();
    expect(h.text, isNotEmpty);
    expect(h.arabic, isNull);
  });
}

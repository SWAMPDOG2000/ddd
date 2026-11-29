import 'dart:io';

import 'package:hive_ce/hive_ce.dart';
import 'package:imanly/core/storage.dart';

/// Her test için geçici dizinde boş bir Hive kutusu açar.
Future<void> setUpStorage() async {
  final dir = await Directory.systemTemp.createTemp('imanly_test');
  Hive.init(dir.path);
  AppStorage.useBox(await Hive.openBox<dynamic>('t${DateTime.now().microsecondsSinceEpoch}'));
}

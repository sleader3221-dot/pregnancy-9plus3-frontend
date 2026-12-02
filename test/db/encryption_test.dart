import 'dart:io';
import 'dart:math';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pregnancy93/core/db/app_database.dart';
import 'package:pregnancy93/core/security/key_store.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('p93db'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('key is generated once and reused', () async {
    final store = MemorySecretStore();
    final keys = DatabaseKeyManager(store, random: Random(1));
    final k1 = await keys.obtainKey();
    expect(k1, matches(RegExp(r'^[0-9a-f]{64}$')));
    expect(await keys.obtainKey(), k1);
    await keys.destroyKey();
    expect(store.values, isEmpty);
  });

  test('database file is encrypted and needs the key', () async {
    final file = File('${dir.path}/$databaseFileName');
    final key = await DatabaseKeyManager(MemorySecretStore()).obtainKey();
    final db = openEncryptedDatabase(file, key);
    await db
        .into(db.appSettings)
        .insert(
          AppSettingsCompanion.insert(key: 'name', value: 'Meera-secret'),
        );
    await db.close();

    final bytes = file.readAsBytesSync();
    expect(String.fromCharCodes(bytes.take(15)), isNot('SQLite format 3'));
    expect(String.fromCharCodes(bytes).contains('Meera-secret'), isFalse);

    // Reopen with the right key works.
    final again = openEncryptedDatabase(file, key);
    expect(
      (await again.select(again.appSettings).get()).single.value,
      'Meera-secret',
    );
    await again.close();

    // Wrong key fails.
    final wrong = openEncryptedDatabase(file, 'a' * 64);
    await expectLater(wrong.select(wrong.appSettings).get(), throwsA(anything));
    await wrong.close();

    // No key at all fails.
    final plain = AppDatabase(NativeDatabase(file));
    await expectLater(plain.select(plain.appSettings).get(), throwsA(anything));
    await plain.close();

    await deleteDatabaseFiles(file);
    expect(file.existsSync(), isFalse);
  });
}

import 'package:flutter_secure_storage_devtool_extension_web/src/models/secure_storage_data.dart';
import 'package:flutter_secure_storage_devtool_extension_web/src/utils/storage_data_utils.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('filterStorageEntries', () {
    final storageData = <String, dynamic>{
      'authToken': 'secret',
      'refresh_token': 'refresh',
      'userName': 'Fredrik',
      'unrelated': 'contains authToken in its value',
    };

    test('matches key substrings case-insensitively', () {
      final entries = filterStorageEntries(storageData, 'TOKEN');

      expect(entries.map((entry) => entry.key), ['authToken', 'refresh_token']);
    });

    test('does not match values', () {
      final entries = filterStorageEntries(storageData, 'contains');

      expect(entries, isEmpty);
    });

    test('returns every entry for a blank query', () {
      final entries = filterStorageEntries(storageData, '   ');

      expect(entries.map((entry) => entry.key), storageData.keys);
    });
  });

  group('currentStorageData', () {
    final olderSnapshot = SecureStorageData(
      storageData: {'first': 'value'},
      deviceId: 'device',
      deviceName: 'Device',
      timestamp: DateTime(2026),
    );
    final newerSnapshot = SecureStorageData(
      storageData: {
        for (var index = 0; index < 75; index++) 'key$index': 'value$index',
      },
      deviceId: 'device',
      deviceName: 'Device',
      timestamp: DateTime(2026, 1, 2),
    );

    test('selects the last snapshot when oldest is shown first', () {
      final current = currentStorageData([
        olderSnapshot,
        newerSnapshot,
      ], showNewestOnTop: false);

      expect(current?.storageData.length, 75);
    });

    test('selects the first snapshot when newest is shown first', () {
      final current = currentStorageData([
        newerSnapshot,
        olderSnapshot,
      ], showNewestOnTop: true);

      expect(current?.storageData.length, 75);
    });

    test('returns null when no snapshots have been received', () {
      expect(currentStorageData(const [], showNewestOnTop: false), isNull);
    });
  });
}

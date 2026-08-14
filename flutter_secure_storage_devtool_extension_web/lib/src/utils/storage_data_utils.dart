import '../models/secure_storage_data.dart';

/// Returns the storage snapshot currently shown in the All Data tab.
SecureStorageData? currentStorageData(
  List<SecureStorageData> snapshots, {
  required bool showNewestOnTop,
}) {
  if (snapshots.isEmpty) {
    return null;
  }

  return showNewestOnTop ? snapshots.first : snapshots.last;
}

/// Filters storage entries by a case-insensitive substring of their key.
List<MapEntry<String, dynamic>> filterStorageEntries(
  Map<String, dynamic> storageData,
  String query,
) {
  final entries = storageData.entries.toList();
  final normalizedQuery = query.trim().toLowerCase();

  if (normalizedQuery.isEmpty) {
    return entries;
  }

  return entries
      .where((entry) => entry.key.toLowerCase().contains(normalizedQuery))
      .toList();
}

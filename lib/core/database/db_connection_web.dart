import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
// ignore: depend_on_referenced_packages
import 'package:sqlite3/wasm.dart';

/// Koneksi in-memory sementara untuk preview web (Chrome) tanpa mengubah
/// perilaku SQLite lokal di Android.
LazyDatabase openDatabaseConnection() {
  return LazyDatabase(() async {
    final sqlite3 = await WasmSqlite3.loadFromUrl(Uri.parse('sqlite3.wasm'));
    sqlite3.registerVirtualFileSystem(InMemoryFileSystem(), makeDefault: true);
    return WasmDatabase.inMemory(sqlite3);
  });
}

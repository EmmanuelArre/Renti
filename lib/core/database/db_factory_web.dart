import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

/// En el navegador la caché SQLite corre con WebAssembly.
void configurarBaseLocal() {
  databaseFactory = databaseFactoryFfiWeb;
}

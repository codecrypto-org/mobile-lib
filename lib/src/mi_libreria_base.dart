import 'package:sqlite3/sqlite3.dart';

class MiLibreria {
  final db = sqlite3.openInMemory();

  void createTable() {
    db.execute(
      'CREATE TABLE IF NOT EXISTS mi_libreria (id INTEGER PRIMARY KEY AUTOINCREMENT, nombre TEXT)',
    );
  }

  void insertData() {
    db.execute('INSERT INTO mi_libreria (nombre) VALUES (?)', ['Mi Libro']);
  }
}

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/libro.dart';

class DBHelper {
  static Future<Database> _openDB() async {
    return openDatabase(
      join(await getDatabasesPath(), 'biblioteca.db'),
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE libros(id INTEGER PRIMARY KEY AUTOINCREMENT, titulo TEXT, autor TEXT, anio INTEGER, leido INTEGER)",
        );
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute("ALTER TABLE libros ADD COLUMN leido INTEGER DEFAULT 0");
        }
      },
      version: 2,
    );
  }

  static Future<int> insertarLibro(Libro libro) async {
    final db = await _openDB();
    return db.insert("libros", libro.toMap());
  }

  static Future<List<Libro>> obtenerLibros() async {
    final db = await _openDB();
    final List<Map<String, dynamic>> maps = await db.query("libros");
    return List.generate(maps.length, (i) => Libro.fromMap(maps[i]));
  }

  static Future<int> actualizarLibro(Libro libro) async {
    final db = await _openDB();
    return db.update("libros", libro.toMap(), where: "id = ?", whereArgs: [libro.id]);
  }

  static Future<void> eliminarLibro(int id) async {
    final db = await _openDB();
    await db.delete("libros", where: "id = ?", whereArgs: [id]);
  }
}

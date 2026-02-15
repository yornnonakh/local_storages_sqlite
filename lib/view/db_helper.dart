import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  static Future<Database> openDB() async {
    final path = join(await getDatabasesPath(), "note_path_DB");
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "CREATE TABLE note(id INTEGER PRIMARY KEY  AUTOINCREMENT, position TEXT, skill TEXT, categories TEXT, date TEXT)",
        );
      },
    );
  }

  static Future<int> insertNote(
    String Position,
    String Skill,
    String Categories,
    String Date,
  ) async {
    final db = await openDB();
    return db.insert('note', {
      'position': Position,
      'skill': Skill,
      'categories': Categories,
      'date': Date,
    });
  }

  static Future<List<Map<String, dynamic>>> getNote() async {
    final db = await openDB();
    return db.query('note');
  }
}

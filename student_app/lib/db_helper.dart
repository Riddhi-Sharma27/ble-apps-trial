import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'student_model.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> getDB() async {
    if (_db != null) return _db!;
    _db = await openDatabase(
      join(await getDatabasesPath(), 'student.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE students(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            roll TEXT,
            className TEXT,
            attendance INTEGER
          )
        ''');
      },
    );
    return _db!;
  }

  static Future<void> insertStudent(Student student) async {
    final db = await getDB();
    await db.insert('students', student.toMap());
  }

  static Future<List<Student>> getAllStudents() async {
    final db = await getDB();
    final data = await db.query('students');
    return data.map((e) => Student(
      name: e['name'] as String,
      roll: e['roll'] as String,
      className: e['className'] as String,
      attendance: (e['attendance'] as int) == 1,
    )).toList();
  }

  static Future<void> markAttendance(String roll) async {
    final db = await getDB();
    await db.update('students', {'attendance': 1}, where: 'roll = ?', whereArgs: [roll]);
  }
}

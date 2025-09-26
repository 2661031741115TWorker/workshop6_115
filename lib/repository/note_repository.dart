import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

class NoteRepository {
  static const _dbName = 'notes_database.db';
  static const _tableName = 'notes';

  // ฟังก์ชันสำหรับเปิดการเชื่อมต่อฐานข้อมูล และสร้างตารางหากยังไม่มี
  static Future<Database> _database() async {
    final database = openDatabase(
      join(await getDatabasesPath(), _dbName),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE $_tableName(id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT, description TEXT, createdAt TEXT)',
        );
      },
      version: 1,
    );
    return database;
  }

  // ฟังก์ชันเพิ่มข้อมูล (Create)
  static Future<void> insert({required Note note}) async {
    final db = await _database();
    await db.insert(
      _tableName,
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ฟังก์ชันอ่านข้อมูลทั้งหมด (Read)
  static Future<List<Note>> getNotes() async {
    final db = await _database();
    final List<Map<String, dynamic>> maps = await db.query(_tableName);

    // แปลง List<Map> กลับมาเป็น List<Note>
    return List.generate(maps.length, (i) {
      return Note(
        id: maps[i]['id'] as int,
        title: maps[i]['title'] as String,
        description: maps[i]['description'] as String,
        createdAt: DateTime.parse(maps[i]['createdAt'] as String),
      );
    });
  }

  // ฟังก์ชันแก้ไขข้อมูล (Update)
  static Future<void> update({required Note note}) async {
    final db = await _database();
    await db.update(
      _tableName,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  // ฟังก์ชันลบข้อมูล (Delete)
  static Future<void> delete({required Note note}) async {
    final db = await _database();
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }
}
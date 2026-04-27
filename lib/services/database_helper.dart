import 'dart:io';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    String dbPath = join(await getDatabasesPath(), "Quraan.db");
    bool exists = await databaseExists(dbPath);

    if (!exists) {
      try {
        await Directory(dirname(dbPath)).create(recursive: true);
        ByteData data = await rootBundle.load(join("assets/data", "Quraan.db"));
        List<int> bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
        await File(dbPath).writeAsBytes(bytes, flush: true);
      } catch (e) {
        print("Error copying database: $e");
      }
    }
    return await openDatabase(dbPath);
  }

 Future<List<Map<String, dynamic>>> getSurahAyas(int surahId) async {
  final dbClient = await db;
  return await dbClient.query(
    'ALL', 
    where: 'SURA_num = ?', 
    whereArgs: [surahId],
    orderBy: 'AYA_num ASC', 
  );
}
}
import 'package:flutter_flowers_with_server/database/tables/sync_table.dart';
import 'package:sqflite/sqflite.dart';
import "./tables/flower_table.dart";
class FlowerDatabase {
  FlowerDatabase._init();
  static final FlowerDatabase instance = FlowerDatabase._init();

  static Database? _db;
  static const String filename = "flowers_with_server";

  Future<Database> get database async {
    if (_db != null) {
      return _db!;
    }

    _db = await _initializeDB(filename);
    return _db!;
  }

  Future<Database> _initializeDB(String filename) async {
    final dbDir = await getDatabasesPath();
    final dbPath = "$dbDir/$filename";
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    print("creating the table flowers in the memoryDB");
    await db.execute(FlowerTable.createSql);
    await db.execute(SyncTable.createSql);
  }

  Future<void> close() async {
    final db = await instance.database;
    return db.close();
  }
}

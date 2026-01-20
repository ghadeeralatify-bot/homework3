import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _db;

  Future<Database?> get db async {
    if (_db != null) return _db;
    _db = await initDb();
    return _db;
  }

  initDb() async {
    String path = join(await getDatabasesPath(), 'user_database.db');
    // تم تغيير الإصدار إلى 2 لضمان إضافة الجداول الجديدة تلقائياً
    return await openDatabase(path, version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT,
            password TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE messages (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            subject TEXT,
            content TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE promotions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            discount TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE messages (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              subject TEXT,
              content TEXT
            )
          ''');
          await db.execute('''
            CREATE TABLE promotions (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT,
              discount TEXT
            )
          ''');
        }
      },
    );
  }

  Future<int> insertUser(Map<String, dynamic> user) async {
    Database? dbClient = await db;
    return await dbClient!.insert('users', user);
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    Database? dbClient = await db;
    return await dbClient!.query('users');
  }


  Future<int> insertMessage(Map<String, dynamic> msg) async {
    Database? dbClient = await db;
    return await dbClient!.insert('messages', msg);
  }

  Future<int> insertPromo(Map<String, dynamic> promo) async {
    Database? dbClient = await db;
    return await dbClient!.insert('promotions', promo);
  }
}

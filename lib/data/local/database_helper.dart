import 'package:gaith/data/models/family_member.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'my_database.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // جدول السيرة الذاتية
    await db.execute('''
      CREATE TABLE cv(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId TEXT,
        title TEXT NOT NULL,
        description TEXT,
        startDate TEXT,
        endDate TEXT,
        type TEXT
      )
    ''');

    // جدول العائلة
    await db.execute('''
      CREATE TABLE family(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId TEXT,
        name TEXT NOT NULL,
        relationship TEXT NOT NULL,
        age INTEGER,
        occupation TEXT,
        phone TEXT,
        notes TEXT
      )
    ''');

    // جدول المستخدم المحلي
    await db.execute('''
      CREATE TABLE local_user(
        id TEXT PRIMARY KEY,
        name TEXT,
        age INTEGER,
        email TEXT,
        phone TEXT,
        address TEXT,
        about TEXT
      )
    ''');
  }

  // وظائف السيرة الذاتية
  Future<int> insertCV(Map<String, dynamic> cvItem) async {
    Database db = await database;
    return await db.insert('cv', cvItem);
  }

  Future<List<Map<String, dynamic>>> getCVItems(String userId) async {
    Database db = await database;
    return await db.query('cv', where: 'userId = ?', whereArgs: [userId]);
  }

  Future<int> updateCVItem(int id, Map<String, dynamic> cvItem) async {
    Database db = await database;
    return await db.update(
      'cv',
      cvItem,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteCVItem(int id) async {
    Database db = await database;
    return await db.delete(
      'cv',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // وظائف العائلة
  Future<int> insertFamily(Map<String, dynamic> familyMember) async {
    Database db = await database;
    return await db.insert('family', familyMember);
  }

  // وظائف المستخدم
  Future<void> saveUserProfile(Map<String, dynamic> user) async {
    Database db = await database;
    await db.insert('local_user', user, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    Database db = await database;
    List<Map<String, dynamic>> result = await db.query(
      'local_user',
      where: 'id = ?',
      whereArgs: [userId],
    );
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }
  // إضافة دوال العائلة
  Future<int> insertFamilyMember(FamilyMember member) async {
    Database db = await database;
    return await db.insert('family', member.toMap());
  }

  Future<List<FamilyMember>> getFamilyMembers(String userId) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'family',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'relationship, name',
    );
    return maps.map((map) => FamilyMember.fromMap(map)).toList();
  }

  Future<int> updateFamilyMember(FamilyMember member) async {
    Database db = await database;
    return await db.update(
      'family',
      member.toMap(),
      where: 'id = ? AND userId = ?',
      whereArgs: [member.id, member.userId],
    );
  }

  Future<int> deleteFamilyMember(int id) async {
    Database db = await database;
    return await db.delete(
      'family',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'models/profile.dart';

abstract class ProfileDataSource {
  Future<int> createProfile(UserProfile profile);
  Future<UserProfile?> readProfile(int id);
  Future<UserProfile?> readLatestProfile();
  Future<List<UserProfile>> readAllProfiles();
  Future<int> updateProfile(UserProfile profile);
  Future<int> deleteProfile(int id);
  Future<void> deleteAllProfiles();
}

class ProfileDatabase implements ProfileDataSource {
  ProfileDatabase._();

  static final ProfileDatabase instance = ProfileDatabase._();
  static ProfileDataSource active = instance;

  static const _databaseName = 'profile.db';
  static const _databaseVersion = 1;
  static const profilesTable = 'profiles';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);

    _database = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $profilesTable (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            full_name TEXT NOT NULL DEFAULT '',
            email TEXT NOT NULL DEFAULT '',
            location TEXT NOT NULL DEFAULT '',
            about_me TEXT NOT NULL DEFAULT '',
            work_experience TEXT NOT NULL DEFAULT '',
            education TEXT NOT NULL DEFAULT '',
            skills TEXT NOT NULL DEFAULT '',
            languages TEXT NOT NULL DEFAULT '',
            appreciation TEXT NOT NULL DEFAULT '',
            resume TEXT NOT NULL DEFAULT '',
            updated_at TEXT NOT NULL
          )
        ''');
      },
    );

    return _database!;
  }

  @override
  Future<int> createProfile(UserProfile profile) async {
    final db = await database;
    final values = _values(profile)..remove('id');
    return db.insert(profilesTable, values);
  }

  @override
  Future<UserProfile?> readProfile(int id) async {
    final db = await database;
    final rows = await db.query(
      profilesTable,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return UserProfile.fromMap(rows.first);
  }

  @override
  Future<UserProfile?> readLatestProfile() async {
    final db = await database;
    final rows = await db.query(
      profilesTable,
      orderBy: 'updated_at DESC, id DESC',
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return UserProfile.fromMap(rows.first);
  }

  @override
  Future<List<UserProfile>> readAllProfiles() async {
    final db = await database;
    final rows = await db.query(profilesTable, orderBy: 'updated_at DESC');
    return rows.map(UserProfile.fromMap).toList();
  }

  @override
  Future<int> updateProfile(UserProfile profile) async {
    final id = profile.id;
    if (id == null) {
      throw ArgumentError('Profile id is required for update.');
    }

    final db = await database;
    final values = _values(profile)..remove('id');
    return db.update(profilesTable, values, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<int> deleteProfile(int id) async {
    final db = await database;
    return db.delete(profilesTable, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> deleteAllProfiles() async {
    final db = await database;
    await db.delete(profilesTable);
  }

  Future<void> close() async {
    await _database?.close();
    _database = null;
  }

  Map<String, Object?> _values(UserProfile profile) {
    return {...profile.toMap(), 'updated_at': DateTime.now().toIso8601String()};
  }
}

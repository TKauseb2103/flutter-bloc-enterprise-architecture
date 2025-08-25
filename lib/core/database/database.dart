/// Database Service using Sqflite
///
/// Provides database operations for local storage.
/// Uses sqflite for SQLite operations.
library;

import 'dart:async';
import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../logging/logger.dart';

/// Database service for local storage
class DatabaseService {
  static const String _databaseName = 'flutter_clean_coding.db';
  static const int _databaseVersion = 1;

  static Database? _database;
  static final DatabaseService _instance = DatabaseService._internal();

  factory DatabaseService() => _instance;
  DatabaseService._internal();

  /// Get database instance
  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  /// Initialize database
  Future<Database> _initDatabase() async {
    final logger = ConsoleLogger();

    try {
      // Get database directory
      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      String path = join(documentsDirectory.path, _databaseName);

      logger.info('📁 Database path: $path');

      // Open database
      return await openDatabase(
        path,
        version: _databaseVersion,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
        onDowngrade: _onDowngrade,
      );
    } catch (e) {
      logger.error('❌ Database initialization failed', error: e);
      rethrow;
    }
  }

  /// Create database tables
  Future<void> _onCreate(Database db, int version) async {
    final logger = ConsoleLogger();
    logger.info('🏗️ Creating database tables v$version');

    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT NOT NULL UNIQUE,
        first_name TEXT,
        last_name TEXT,
        avatar TEXT,
        phone TEXT,
        bio TEXT,
        address TEXT,
        skills TEXT,
        experience_years INTEGER,
        github_url TEXT,
        linkedin_url TEXT,
        role TEXT NOT NULL DEFAULT 'user',
        status TEXT NOT NULL DEFAULT 'active',
        is_email_verified INTEGER NOT NULL DEFAULT 0,
        is_active INTEGER NOT NULL DEFAULT 1,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        metadata TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE auth_tokens (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id TEXT NOT NULL,
        access_token TEXT NOT NULL,
        refresh_token TEXT,
        expires_at TEXT,
        created_at TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE movies (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        overview TEXT,
        poster_path TEXT,
        backdrop_path TEXT,
        release_date TEXT,
        vote_average REAL,
        vote_count INTEGER,
        popularity REAL,
        genre_ids TEXT,
        original_language TEXT,
        original_title TEXT,
        adult INTEGER NOT NULL DEFAULT 0,
        video INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE app_settings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL,
        type TEXT NOT NULL DEFAULT 'string',
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    ''');

    // Create indexes for better performance
    await db.execute('CREATE INDEX idx_users_email ON users(email)');
    await db.execute(
        'CREATE INDEX idx_auth_tokens_user_id ON auth_tokens(user_id)');
    await db.execute('CREATE INDEX idx_movies_title ON movies(title)');
    await db.execute('CREATE INDEX idx_app_settings_key ON app_settings(key)');

    logger.info('✅ Database tables created successfully');
  }

  /// Upgrade database
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    final logger = ConsoleLogger();
    logger.info('⬆️ Upgrading database from v$oldVersion to v$newVersion');

    // Handle database migrations here
    if (oldVersion < 2) {
      // Example migration for version 2
      // await db.execute('ALTER TABLE users ADD COLUMN new_field TEXT');
    }
  }

  /// Downgrade database
  Future<void> _onDowngrade(Database db, int oldVersion, int newVersion) async {
    final logger = ConsoleLogger();
    logger.warning('⬇️ Downgrading database from v$oldVersion to v$newVersion');

    // Handle database downgrades here (usually drop and recreate)
    await _dropAllTables(db);
    await _onCreate(db, newVersion);
  }

  /// Drop all tables
  Future<void> _dropAllTables(Database db) async {
    await db.execute('DROP TABLE IF EXISTS users');
    await db.execute('DROP TABLE IF EXISTS auth_tokens');
    await db.execute('DROP TABLE IF EXISTS movies');
    await db.execute('DROP TABLE IF EXISTS app_settings');
  }

  /// Clear all data
  Future<void> clearAllData() async {
    final db = await database;
    final logger = ConsoleLogger();

    logger.info('🧹 Clearing all database data');

    await db.transaction((txn) async {
      await txn.delete('auth_tokens');
      await txn.delete('users');
      await txn.delete('movies');
      await txn.delete('app_settings');
    });

    logger.info('✅ All database data cleared');
  }

  /// Close database
  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  /// Delete database file
  Future<void> deleteDatabase() async {
    final logger = ConsoleLogger();

    try {
      await close();

      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      String path = join(documentsDirectory.path, _databaseName);

      if (await File(path).exists()) {
        await File(path).delete();
        logger.info('🗑️ Database file deleted');
      }
    } catch (e) {
      logger.error('❌ Failed to delete database', error: e);
    }
  }

  /// Get database size
  Future<int> getDatabaseSize() async {
    try {
      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      String path = join(documentsDirectory.path, _databaseName);

      if (await File(path).exists()) {
        return await File(path).length();
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  /// Execute raw query
  Future<List<Map<String, dynamic>>> rawQuery(String sql,
      [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawQuery(sql, arguments);
  }

  /// Execute raw insert/update/delete
  Future<int> rawExecute(String sql, [List<dynamic>? arguments]) async {
    final db = await database;
    return await db.rawInsert(sql, arguments);
  }
}
 
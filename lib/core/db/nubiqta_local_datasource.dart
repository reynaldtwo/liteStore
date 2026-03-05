import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Defines the NubiqtaLocalDatasource type.
class NubiqtaLocalDatasource {
  /// Creates a NubiqtaLocalDatasource.
  NubiqtaLocalDatasource({
    DatabaseFactory? databaseFactory,
    String? databasePath,
  }) : _databaseFactory = databaseFactory,
       _databasePathOverride = databasePath;

  /// Stores db Name.
  static const dbName = 'nubiqta.db';

  /// Stores db Version.
  static const dbVersion = 1;

  final DatabaseFactory? _databaseFactory;
  final String? _databasePathOverride;

  Database? _db;

  /// Returns database.
  Future<Database> get database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final basePath = _databasePathOverride ?? await getDatabasesPath();
    final dbPath = join(basePath, dbName);
    final factory = _databaseFactory;

    if (factory != null) {
      return factory.openDatabase(
        dbPath,
        options: OpenDatabaseOptions(
          version: dbVersion,
          onConfigure: _onConfigure,
          onCreate: _onCreate,
        ),
      );
    }

    return openDatabase(
      dbPath,
      version: dbVersion,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    await _createProductsTable(db);
    await _createReportsTable(db);
    await _createUserProfileTable(db);
    await _createIndexes(db);
  }

  Future<void> _createProductsTable(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        quantity REAL NOT NULL,
        minimum_stock REAL CHECK(minimum_stock >= 0),
        cost_price REAL NOT NULL DEFAULT 0 CHECK(cost_price >= 0),
        sale_price REAL NOT NULL DEFAULT 0 CHECK(sale_price >= 0),
        image_path TEXT,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');
  }

  Future<void> _createUserProfileTable(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE user_profile (
        id INTEGER PRIMARY KEY CHECK(id = 1),
        person_name TEXT NOT NULL,
        business_name TEXT,
        updated_at INTEGER NOT NULL
      )
    ''');
  }

  Future<void> _createReportsTable(DatabaseExecutor db) async {
    await db.execute('''
      CREATE TABLE reports (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        generated_at INTEGER NOT NULL,
        total_products INTEGER NOT NULL,
        total_quantity REAL NOT NULL,
        total_cost REAL NOT NULL,
        total_sale REAL NOT NULL,
        products_snapshot TEXT NOT NULL
      )
    ''');
  }

  Future<void> _createIndexes(DatabaseExecutor db) async {
    await db.execute(
      'CREATE INDEX idx_products_name_nocase '
      'ON products(name COLLATE NOCASE)',
    );
  }

  /// Get Products.
  Future<List<Map<String, Object?>>> getProducts({String? query}) async {
    final db = await database;
    final trimmedQuery = query?.trim() ?? '';

    if (trimmedQuery.isEmpty) {
      return db.query('products', orderBy: 'name COLLATE NOCASE ASC');
    }

    return db.query(
      'products',
      where: 'name LIKE ?',
      whereArgs: ['%$trimmedQuery%'],
      orderBy: 'name COLLATE NOCASE ASC',
    );
  }

  /// Get Reports.
  Future<List<Map<String, Object?>>> getReports() async {
    final db = await database;
    return db.query('reports', orderBy: 'generated_at DESC');
  }

  /// Get Product By Id.
  Future<Map<String, Object?>?> getProductById(int id) async {
    final db = await database;
    final rows = await db.query(
      'products',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return rows.first;
  }

  /// Insert Product.
  Future<int> insertProduct(Map<String, Object?> values) async {
    final db = await database;
    return db.insert('products', values);
  }

  /// Insert Report.
  Future<int> insertReport(Map<String, Object?> values) async {
    final db = await database;
    return db.insert('reports', values);
  }

  /// Update Product.
  Future<int> updateProduct(int id, Map<String, Object?> values) async {
    final db = await database;
    return db.update('products', values, where: 'id = ?', whereArgs: [id]);
  }

  /// Delete Product.
  Future<int> deleteProduct(int id) async {
    final db = await database;
    return db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  /// Get User Profile.
  Future<Map<String, Object?>?> getUserProfile() async {
    final db = await database;
    final rows = await db.query('user_profile', where: 'id = 1', limit: 1);
    if (rows.isEmpty) return null;
    return rows.first;
  }

  /// Save User Profile.
  Future<void> saveUserProfile({
    required String personName,
    String? businessName,
  }) async {
    final db = await database;
    await db.insert('user_profile', {
      'id': 1,
      'person_name': personName,
      'business_name': businessName,
      'updated_at': DateTime.now().millisecondsSinceEpoch,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  /// Close.
  Future<void> close() async {
    await _db?.close();
    _db = null;
  }
}

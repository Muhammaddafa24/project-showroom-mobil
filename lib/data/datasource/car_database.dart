import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class CarDatabase {
  CarDatabase._internal();

  static final CarDatabase instance = CarDatabase._internal();
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = join(directory.path, 'autodrive_showroom.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cars (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        namaMobil TEXT NOT NULL,
        merk TEXT NOT NULL,
        harga REAL NOT NULL,
        deskripsi TEXT NOT NULL,
        tahun INTEGER NOT NULL,
        warna TEXT NOT NULL,
        stok INTEGER NOT NULL,
        status TEXT NOT NULL,
        priority TEXT NOT NULL,
        dueDate TEXT,
        imageUrl TEXT NOT NULL
      )
    ''');
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _safeAlter(db, 'ALTER TABLE cars ADD COLUMN priority TEXT NOT NULL DEFAULT "Medium"');
      await _safeAlter(db, 'ALTER TABLE cars ADD COLUMN dueDate TEXT');
      await _safeAlter(db, 'ALTER TABLE cars ADD COLUMN imageUrl TEXT NOT NULL DEFAULT ""');
    }
  }

  Future<void> _safeAlter(Database db, String sql) async {
    try {
      await db.execute(sql);
    } catch (_) {
      // Kolom mungkin sudah ada pada database lama yang pernah dimodifikasi manual.
    }
  }
}

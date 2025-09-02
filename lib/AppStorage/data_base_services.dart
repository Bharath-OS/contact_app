import 'package:sqflite/sqflite.dart';
// import 'package:sqflite/sqflite_api.dart';
import 'package:path/path.dart';

class DataBaseServices {
  static Database? _db;
  final String _dbName = "contacts.db";
  final String _nameColumn = "name";
  final String _emailColumn = "email";
  final String _phoneColumn = "phone";

  static final DataBaseServices instance = DataBaseServices._constructor();
  DataBaseServices._constructor();

  Future<Database> get database async{
    if(_db != null) return _db!;
    _db = await getDatabase();
    return _db!;
  }

  Future<Database> getDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'contacts.db');
    final database = openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE contacts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL,
            phone TEXT NOT NULL,
          )
        ''');
      },
    );
    return database;
  }

  addContact(String name, String email, String phoneNumber) async{
    final db = await database;
    await db.insert(_dbName, {
      _nameColumn:name,
      _emailColumn:email,
      _phoneColumn:phoneNumber
    });
  }
}
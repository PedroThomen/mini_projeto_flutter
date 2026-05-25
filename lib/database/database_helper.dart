import 'package:bd_alunos/models/contact_model.dart';
import 'package:bd_alunos/models/note_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static Database? _db;

  Future<Database> get db async {
    _db ??= await initDb();
    return _db!;
  }

  Future<Database> initDb() async {
    String path = join(
      await getDatabasesPath(),
      'app.db',
    );

    return await openDatabase(
      path,
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE contacts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            phone TEXT
          )
        ''');

        await database.execute('''
          CREATE TABLE notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            text TEXT,
            image TEXT
          )
        ''');
      },
    );
  }

  Future insertContact(Contact c) async {
    final database = await db;

    return await database.insert(
      'contacts',
      c.toMap(),
    );
  }

  Future<List<Contact>> getContacts() async {
    final database = await db;

    final maps =
        await database.query('contacts');

    return List.generate(
      maps.length,
      (i) => Contact.fromMap(maps[i]),
    );
  }

  Future updateContact(Contact c) async {
    final database = await db;

    return await database.update(
      'contacts',
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
  }

  Future deleteContact(int id) async {
    final database = await db;

    return await database.delete(
      'contacts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future insertNote(Note n) async {
    final database = await db;

    return await database.insert(
      'notes',
      n.toMap(),
    );
  }

  Future<List<Note>> getNotes() async {
    final database = await db;

    final maps =
        await database.query('notes');

    return List.generate(
      maps.length,
      (i) => Note.fromMap(maps[i]),
    );
  }

  Future deleteNote(int id) async {
    final database = await db;

    return await database.delete(
      'notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
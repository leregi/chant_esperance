import 'dart:async';
import 'dart:io';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';

class ChantEsDatabase {
  ChantEsDatabase.privateConstructor();

  static final ChantEsDatabase instance = ChantEsDatabase.privateConstructor();

  final _databaseName = 'chant_esperance';
  final _databaseVersion = 1;

  static Database? _database;

  FutureOr<Database?> get database async {
    if (_database != null) {
      return _database;
    } else {
      _database = await _initDatabase();
    }
  }

  _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, _databaseName);
    return await openDatabase(path,
        version: _databaseVersion, onCreate: await onCreate);
  }

  Future onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE mainsection (
            sectionId INTEGER PRIMARY KEY AUTOINCREMENT,
            sectionTitle STRING NOT NULL,
            bannerColor STRING NOT NULL,
            createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
          ''');

    await db.execute('''
          CREATE TABLE subsection (
            subSectionId INTEGER PRIMARY KEY AUTOINCREMENT,
            subSectionName STRING NOT NULL,
            FK_section_subsection INT NOT NULL,
            FOREIGN KEY (FK_section_subsection) REFERENCES category (sectionId),
            createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
          ''');
    await db.execute('''
          CREATE TABLE chant (
            chantId INTEGER PRIMARY KEY AUTOINCREMENT,
            title STRING NOT NULL,
            text TEXT NOT NULL,
            FK_subsection_chant INT NOT NULL,
            FOREIGN KEY (FK_subsection_chant) REFERENCES category (subSectionId),
            createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
          ''');
  }

  // static Future<void> createTables(Database database) async {
  //   await database.execute("""CREATE TABLE items(
  //       id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
  //       title TEXT,
  //       description TEXT,
  //       createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
  //     )
  //     """);
  // }

  static Future<void> createSection() async {
    await _database?.transaction((txn) async => null);
  }
}

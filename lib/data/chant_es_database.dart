// ignore_for_file: non_constant_identifier_names, prefer_const_declarations, unused_field, body_might_complete_normally_nullable

import 'dart:async';
import 'dart:io';
import 'package:chant_esperance/data/models/main_section.dart';
import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';

class ChantEsDatabase {
  ChantEsDatabase.privateConstructor();

  static final ChantEsDatabase instance = ChantEsDatabase.privateConstructor();

  final _databaseName = 'chant_esperance';
  final _databaseVersion = 1;
  static final _table_main_section = 'main_section';
  static final _table_sub_section = 'sub_section';

  static Database? _database;

  Future<String> databasePath() async {
    return await rootBundle.loadString('assets/chant_ES/section.json');
  }

  FutureOr<Database?> get database async {
    if (_database != null) {
      return _database;
    } else {
      _database = await _initDatabase();
    }
  }

  _initDatabase() async {
    final path = await databasePath();
    // Directory documentsDirectory = await getApplicationDocumentsDirectory();
    // String path = join(documentsDirectory.path, _databaseName);
    return await openDatabase(path,
        version: _databaseVersion, onCreate: onCreate);
  }

  Future onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE mainsection (
            sectionId INTEGER,
            sectionTitle STRING NOT NULL,
            number INTEGER NOT NULL,
            bannerColor STRING NOT NULL,
            createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
          ''');

    await db.execute('''
          CREATE TABLE subsection (
            subSectionId INTEGER,
            number INTEGER NOT NULL,
            title STRING NOT NULL,
            sectionId INTEGER NOT NUL 
            text TEXT NOT NULL,
            is_favorite INTEGER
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
  // static Future<void> createSection() async {
  //   await _database?.transaction((txn) async => null);
  // }

  static Future<List<MainSection?>> getMainSections() async {
    Database? db = await instance.database;

    List<Map<String, dynamic>> results = await db!.rawQuery('''
     SELECT * FROM $_table_main_section
    ''');
    List<MainSection> mainSections = [];

    if (results.isNotEmpty) {
      for (var result in results) {
        MainSection mainSection = MainSection.fromJson(result);
        mainSections.add(mainSection);
      }
    }
    mainSections.forEach((element) {
      print(element.sectionTitle);
    });
    return mainSections;
  }

  static Future<List<SubSection?>> getSubSections() async {
    Database? db = await instance.database;

    List<Map<String, dynamic>> results = await db!.rawQuery('''
     SELECT * FROM $_table_main_section
    ''');
    List<SubSection> subSections = [];

    if (results.isNotEmpty) {
      for (var result in results) {
        SubSection subSection = SubSection.fromJson(result);
        subSections.add(subSection);
      }
    }
    subSections.forEach((element) {
      print(element);
    });
    return subSections;
  }
}

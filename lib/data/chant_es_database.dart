// ignore_for_file: non_constant_identifier_names, prefer_const_declarations, unused_field, body_might_complete_normally_nullable

import 'dart:async';
import 'dart:io';
import 'package:chant_esperance/data/models/favorite_song.dart';
import 'package:chant_esperance/data/models/main_section.dart';
import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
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
    return await rootBundle.loadString('assets/chant_esperance.db');
  }

  FutureOr<Database?> get database async {
    // if (_database != null) {
    //   return _database;
    // } else {
    //   _database = await _initDatabase();
    // }
    return _database ??= await _initDatabase();
  }

  _initDatabase() async {
    // final path = await databasePath();
    // Directory documentsDirectory = await getApplicationDocumentsDirectory();
    // String path = join(documentsDirectory.path, _databaseName);
    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, "chants.db");

// Check if the database exists
    var exists = await databaseExists(path);

    if (!exists) {
      // Should happen only the first time you launch your application
      print("Creating new copy from asset");

      // Make sure the parent directory exists
      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (_) {}

      // Copy from asset
      ByteData data = await rootBundle.load(join("assets", "chants.db"));
      List<int> bytes =
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

      // Write and flush the bytes written
      await File(path).writeAsBytes(bytes, flush: true);
    } else {
      print("Opening existing database");
    }
    return await openDatabase(path,
        version: _databaseVersion, onCreate: onCreate);
  }

  Future onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE mainsection (
            sectionId INTEGER NOT NULL,
            sectionTitle STRING NOT NULL,
            number INTEGER NOT NULL,
            bannerColor STRING NOT NULL,
            createdAt TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
          )
          ''');

    await db.execute('''
          CREATE TABLE subsection (
            subSectionId INTEGER NOT NULL,
            number INTEGER NOT NULL,
            title STRING NOT NULL,
            sectionId INTEGER NOT NULL, 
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

  static Future<List<MainSection>> getMainSections() async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
     SELECT * FROM $_table_main_section
    ''');
    // var res = await db!.rawQuery('''
    //  DELETE  FROM $_table_main_section WHERE sectionId = ''
    // ''');
    List<MainSection> mainSections = [];

    // if (res.isEmpty) {
    //   print("object...");
    // }
    if (results.isNotEmpty) {
      results.forEach((result) {
        MainSection mainSection = MainSection.fromJson(result);
        mainSections.add(mainSection);
      });
    }
    return mainSections;
  }

  static Future<List<SubSection>> getSubSections() async {
    Database? db = await instance.database;

    // List<Map<String, dynamic>> results = await db!.rawQuery('''
    //  SELECT * FROM $_table_sub_section
    // ''');
    List<Map<String, dynamic>> results = await db!.rawQuery('''
    SELECT subSectionId, ms.sectionId ,ms.sectionTitle,
    sub_section.number, title, text, is_favorite
    from $_table_sub_section
    LEFT JOIN $_table_main_section as ms on  sub_section.sectionId= ms.sectionId
    ''');
    List<SubSection> subSections = [];
    // await db.rawQuery('''
    //    UPDATE $_table_sub_section
    //    SET subSectionID = $i
    //    WHERE number IS NOT NULL
    //  ''');
    // }
    print(results.length);
    if (results.isNotEmpty) {
      for (var result in results) {
        // print("subSectionId: " + result['subSectionId'].runtimeType.toString());
        // print("sectionId: " + result['sectionId'].toString());
        if (result['subSectionId'].runtimeType == String) {
          print(result['sectionTilte']);
          print("title: " + result['title'].toString());
        }
        // print("isFavorite: " + result['is_favorite'].toString());
        // print(result['text'].toString());
        SubSection subSection = SubSection.fromJson(result);
        subSections.add(subSection);
      }
    }
    return subSections;
  }

  static Future<void> makeSongFavorite(var subSectionId) async {
    Database? db = await instance.database;
    int isFavorite = 1;

    await db?.rawQuery('''
       UPDATE $_table_sub_section
       SET is_favorite = $isFavorite
       WHERE subSectionId = $subSectionId 
     ''');
  }

  static Future<List<FavoriteSong>> getFavoriteSong() async {
    Database? db = await instance.database;
    int isFavorite = 1;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
     SELECT subSectionId, title, is_favorite, main_section.sectionTitle  FROM $_table_sub_section
     LEFT JOIN $_table_main_section  on sub_section.sectionId = main_section.sectionId
     WHERE is_favorite = $isFavorite 
    ''');

    List<FavoriteSong> favoriteSongs = [];
    if (results.isNotEmpty) {
      for (var result in results) {
        // print(result['sectionTitle']);
        // print(result['title']);
        // print(result['text'].toString());
        FavoriteSong favoriteSong = FavoriteSong.fromJson(result);
        favoriteSongs.add(favoriteSong);
      }
    }

    return favoriteSongs;
  }
}

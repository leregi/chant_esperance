import 'dart:async';
import 'dart:io';
import 'package:chant_esperance/data/models/favorite_song.dart';
import 'package:chant_esperance/data/models/main_section.dart';
import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart';

class ChantEsDatabase {
  ChantEsDatabase._privateConstructor();

  static final ChantEsDatabase instance =
      ChantEsDatabase._privateConstructor();

  static const _databaseVersion = 1;
  static const _tableMainSection = 'main_section';
  static const _tableSubSection = 'sub_section';

  static Database? _database;

  FutureOr<Database?> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  _initDB() async {
    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, "chant.db");

    var exists = await databaseExists(path);

    if (!exists) {
      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (_) {}

      ByteData data = await rootBundle.load(join("assets", "chant.db"));
      List<int> bytes =
          data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

      await File(path).writeAsBytes(bytes, flush: true);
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

  static Future<List<MainSection>> getMainSections() async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
     SELECT * FROM $_tableMainSection
    ''');

    List<MainSection> mainSections = [];
    if (results.isNotEmpty) {
      for (var result in results) {
        MainSection mainSection = MainSection.fromJson(result);
        mainSections.add(mainSection);
      }
    }
    return mainSections;
  }

  static Future<List<SubSection>> getSubSections() async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
    SELECT subSectionId, ms.sectionId, ms.sectionTitle,
    sub_section.number, title, text, is_favorite
    FROM $_tableSubSection
    LEFT JOIN $_tableMainSection as ms ON sub_section.sectionId = ms.sectionId
    ''');

    List<SubSection> subSections = [];
    if (results.isNotEmpty) {
      for (var result in results) {
        SubSection subSection = SubSection.fromJson(result);
        subSections.add(subSection);
      }
    }
    return subSections;
  }

  static Future<void> toggleSongFavorite(int subSectionId) async {
    Database? db = await instance.database;

    List<Map<String, dynamic>> results = await db!.rawQuery(
      'SELECT is_favorite FROM $_tableSubSection WHERE subSectionId = ?',
      [subSectionId],
    );

    int newValue = 1;
    if (results.isNotEmpty && results.first['is_favorite'] == 1) {
      newValue = 0;
    }

    await db.rawUpdate(
      'UPDATE $_tableSubSection SET is_favorite = ? WHERE subSectionId = ?',
      [newValue, subSectionId],
    );
  }

  static Future<List<FavoriteSong>> getFavoriteSong() async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
     SELECT subSectionId, title, text, is_favorite, main_section.sectionTitle
     FROM $_tableSubSection
     LEFT JOIN $_tableMainSection ON sub_section.sectionId = main_section.sectionId
     WHERE is_favorite = ?
    ''', [1]);

    List<FavoriteSong> favoriteSongs = [];
    if (results.isNotEmpty) {
      for (var result in results) {
        FavoriteSong favoriteSong = FavoriteSong.fromJson(result);
        favoriteSongs.add(favoriteSong);
      }
    }

    return favoriteSongs;
  }
}

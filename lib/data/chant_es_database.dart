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

  static const _databaseVersion = 2;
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

    // Always copy fresh DB from assets to pick up schema/data changes
    try {
      await Directory(dirname(path)).create(recursive: true);
    } catch (_) {}

    ByteData data = await rootBundle.load(join("assets", "chant.db"));
    List<int> bytes =
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    await File(path).writeAsBytes(bytes, flush: true);

    return await openDatabase(path, version: _databaseVersion);
  }

  static Future<List<MainSection>> getMainSections() async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
     SELECT * FROM $_tableMainSection
    ''');

    return results.map((r) => MainSection.fromJson(r)).toList();
  }

  static Future<List<SubSection>> getSubSections() async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
    SELECT s.subSectionId, s.number, s.title, s.text, s.sectionId, s.is_favorite,
           ms.sectionTitle, ms.bannerColor
    FROM $_tableSubSection s
    LEFT JOIN $_tableMainSection ms ON s.sectionId = ms.sectionId
    ''');

    return results.map((r) => SubSection.fromJson(r)).toList();
  }

  static Future<List<SubSection>> getSubSectionsBySectionId(int sectionId) async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
    SELECT s.subSectionId, s.number, s.title, s.text, s.sectionId, s.is_favorite,
           ms.sectionTitle, ms.bannerColor
    FROM $_tableSubSection s
    LEFT JOIN $_tableMainSection ms ON s.sectionId = ms.sectionId
    WHERE s.sectionId = ?
    ''', [sectionId]);

    return results.map((r) => SubSection.fromJson(r)).toList();
  }

  static Future<List<SubSection>> searchSongs(String query) async {
    Database? db = await instance.database;
    List<Map<String, dynamic>> results = await db!.rawQuery('''
    SELECT s.subSectionId, s.number, s.title, s.text, s.sectionId, s.is_favorite,
           ms.sectionTitle, ms.bannerColor
    FROM $_tableSubSection s
    LEFT JOIN $_tableMainSection ms ON s.sectionId = ms.sectionId
    WHERE s.title LIKE ? OR CAST(s.number AS TEXT) LIKE ?
    ''', ['%$query%', '$query%']);

    return results.map((r) => SubSection.fromJson(r)).toList();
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
     SELECT s.subSectionId, s.number, s.title, s.text, s.is_favorite,
            ms.sectionTitle, ms.bannerColor
     FROM $_tableSubSection s
     LEFT JOIN $_tableMainSection ms ON s.sectionId = ms.sectionId
     WHERE s.is_favorite = ?
    ''', [1]);

    return results.map((r) => FavoriteSong.fromJson(r)).toList();
  }
}

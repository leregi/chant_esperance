import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/data/models/favorite_song.dart';
import 'package:chant_esperance/data/models/main_section.dart';
import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:flutter/cupertino.dart';

class SongStateProvider with ChangeNotifier {
  List<MainSection> _mainSections = [];
  List<SubSection> _subSections = [];

  List<MainSection> get mainSection => [..._mainSections];
  List<SubSection> get subSection => [..._subSections];

  Future<List<MainSection>> getMainSectons() async {
    await ChantEsDatabase.getMainSections()
        .then((mainSec) => _loadMainSections(mainSec));
    return mainSection;
  }

  Future<List<SubSection>> getSubSectons() async {
    await ChantEsDatabase.getSubSections()
        .then((subSec) => _loadSubSections(subSec));
    return subSection;
  }

  Future<void> _loadMainSections(List<MainSection> ms) async {
    this._mainSections = List.from(ms);
    notifyListeners();
  }

  Future<void> _loadSubSections(List<SubSection> ss) async {
    this._subSections = List.from(ss);
    notifyListeners();
  }

  Future<List<FavoriteSong>> getFavoriteSongs() async {
    final favorites = await ChantEsDatabase.getFavoriteSong().then((f) => f);
    return favorites;
  }

  Future<void> makeSongFavorite(var id) async {
    await ChantEsDatabase.makeSongFavorite(id);
  }
}

import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/data/models/main_section.dart';
import 'package:flutter/cupertino.dart';

class SongStateProvider with ChangeNotifier {
  List<MainSection> _mainSections = [];

  List<MainSection> get mainSection => [..._mainSections];

  Future<List<MainSection>> getMainSectons() async {
    await ChantEsDatabase.getMainSections()
        .then((mainSec) => _loadMainSections(mainSec));
    return mainSection;
  }

  Future<void> _loadMainSections(List<MainSection> ms) async {
    this._mainSections = List.from(ms);
    notifyListeners();
  }
}

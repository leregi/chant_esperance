// ignore_for_file: prefer_typing_uninitialized_variables, prefer_const_constructors, avoid_unnecessary_containers


import 'package:chant_esperance/pages/sub_part_page.dart';
import 'package:chant_esperance/pages/tab_navigation_section.dart';
import 'package:chant_esperance/states/global_state_provider.dart';
import 'package:chant_esperance/states/song_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models/main_section.dart';
import '../data/models/sub_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<MainSection> _sections = [];
  List<MainSection> _foundSections = [];

  List<SubSection> _subSections = [];

  @override
  void initState() {
    Provider.of<SongStateProvider>(context, listen: false)
        .getMainSectons()
        .then((value) {
      _sections = List.from(value);
      _foundSections = List.from(value);
    });
    Provider.of<SongStateProvider>(context, listen: false)
        .getSubSectons()
        .then((value) {
      _subSections = List.from(value);
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  // Future<void> readJson() async {
  //   List<MainSection?> m = await ChantEsDatabase.getMainSections();
  //   await ChantEsDatabase.getSubSections();
    // final String response =
    //     await rootBundle.loadString('assets/chant_ES/section.json');
    // final data = await json.decode(response);
    // setState(() {
    //   _sections = data["sections"];
    // });
  // }

  List<SubSection> getSubSectionById(var id) {
    final results = _subSections.where((s) => s.sectionId == id).toList();
    return results;
  }

  void _filter(String enteredKeyword) {
    List<MainSection> results = [];

    if (enteredKeyword.isEmpty) {
      results = List.from(_sections);
    } else {
      results = _sections
          .where((section) => section.sectionTitle
              .toString()
              .toLowerCase()
              .contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    setState(() {
      _foundSections = List.from(results);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<GlobalStateProvider>(context);
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Chant d'esperance",
          style: TextStyle(
            fontSize: state.customFontSize,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.amber,
        elevation: 0.0,
        titleTextStyle:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(
                  top: screenWidth * 0.05,
                  left: screenWidth * 0.03,
                  right: screenWidth * 0.03),
              decoration: BoxDecoration(
                  border: Border.all(
                      width: 1.0,
                      color: Colors.grey,
                      style: BorderStyle.solid)),
              child: TextField(
                onChanged: (value) => _filter(value),
                decoration: InputDecoration(
                    labelText: "Recherche",
                    prefixIcon: Icon(Icons.search),
                    labelStyle: TextStyle(
                      fontSize: state.customFontSize,
                    )),
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),
            Container(
              child: Expanded(
                child: _foundSections.isNotEmpty
                    ? ListView.builder(
                        itemCount: _foundSections.length,
                        itemBuilder: (context, index) {
                          final cardBackgroundColor = int.parse(
                              _foundSections[index].bannerColor.toString());
                          final secId = _foundSections[index].sectionId;
                          return Card(
                            key: ValueKey(secId),
                            color: Color(cardBackgroundColor),
                            child: Container(
                              margin: EdgeInsets.only(
                                left: screenWidth * 0.03,
                                right: screenWidth * 0.03,
                              ),
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => TabNavigationSection(
                                        mainTitle:  _foundSections[index].sectionTitle,
                                        mainColor: cardBackgroundColor,
                                        subSection: getSubSectionById(secId),
                                        subPartPage: SubPartPage(
                                        mainTitle:
                                            _foundSections[index].sectionTitle,
                                        mainColor: cardBackgroundColor,
                                        subSection: getSubSectionById(secId)),
                                      ),
                                    ),
                                  );
                                },
                                child: ListTile(
                                  leading: Text(
                                    _foundSections[index]
                                        .sectionTitle
                                        .toString(),
                                    style: TextStyle(
                                      fontSize: state.customFontSize,
                                    ),
                                  ),
                                  trailing: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Chants",
                                        style: TextStyle(
                                          fontSize: state.customFontSize,
                                        ),
                                      ),
                                      Text(
                                        _foundSections[index].number.toString(),
                                        style: TextStyle(
                                          fontSize: state.customFontSize,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        })
                    : Center(
                        child: const Text(
                          "Pas de resultat",
                          style: TextStyle(
                            fontSize: 24.0,
                          ),
                        ),
                      ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

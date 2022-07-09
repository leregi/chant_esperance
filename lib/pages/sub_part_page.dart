// ignore_for_file: prefer_typing_uninitialized_variables, prefer_const_constructors, avoid_unnecessary_containers

import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:chant_esperance/pages/song_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/global_state_provider.dart';

class SubPartPage extends StatefulWidget {
  final String mainTitle;
  final int mainColor;
  final List<SubSection> subSection;
  const SubPartPage({
    Key? key,
    required this.mainTitle,
    required this.mainColor,
    required this.subSection,
  }) : super(key: key);

  @override
  _SubPartPageState createState() => _SubPartPageState();
}

class _SubPartPageState extends State<SubPartPage> {
  // final _sections = [
  //   {"id": 1, "title": "Chant d'Esperance", "number": 1, "verset": 5},
  //   {"id": 2, "title": "Melodies Joyeuses Francais", "number": 2, "verset": 4},
  //   {"id": 3, "title": "Melodies Joyeuses Creole", "number": 3, "verset": 5},
  //   {"id": 4, "title": "Reveillons Nous Francais", "number": 4, "verset": 3},
  //   {"id": 5, "title": "Reveillons Nous Creole", "number": 5, "verset": 6},
  //   {"id": 6, "title": "Reveillons Nous Chretiens", "number": 6, "verset": 4},
  //   {
  //     "id": 7,
  //     "title": "Haiti Chante avec Radio Lumiere",
  //     "number": 7,
  //     "verset": 8
  //   },
  //   {"id": 8, "title": "Echo Des Elus", "number": 8, "verset": 5},
  //   {"id": 9, "title": "L'ombre du Reveil", "number": 9, "verset": 3},
  //   {"id": 10, "title": "L'ombre du Reveil Creole", "number": 10, "verset": 5}
  // ];
  List<SubSection> _sections = [];
  List<SubSection> _foundSections = [];

  @override
  void initState() {
    _sections = List.from(widget.subSection);
    _foundSections = List.from(widget.subSection);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    // print(_sections);
    super.didChangeDependencies();
  }

  void _filter(String enteredKeyword) {
    List<SubSection> results = [];

    if (enteredKeyword.isEmpty) {
      results = List.from(_sections);
    } else {
      results = _sections
          .where((section) => section.title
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
    final customFontSize =
        Provider.of<GlobalStateProvider>(context).customFontSize;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mainTitle),
        centerTitle: true,
        backgroundColor: Color(widget.mainColor),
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
                decoration: const InputDecoration(
                  labelText: "Recherche",
                  prefixIcon: Icon(Icons.search),
                  // labelStyle: TextStyle(
                  //   fontSize:,
                  // ),
                ),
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
                        itemBuilder: (context, index) => Card(
                              key: ValueKey(_foundSections[index].subSectionId),
                              color: Color(widget.mainColor),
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
                                        builder: (context) => SongPage(
                                          songSubSectionId:
                                              _foundSections[index]
                                                  .subSectionId,
                                          songTitle:
                                              _foundSections[index].title,
                                          songText: _foundSections[index].text,
                                          pageColor: widget.mainColor,
                                        ),
                                      ),
                                    );
                                  },
                                  child: ListTile(
                                    leading: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _foundSections[index]
                                              .number
                                              .toString(),
                                          style: TextStyle(
                                            fontSize: customFontSize,
                                          ),
                                        ),
                                        Text(
                                          _foundSections[index]
                                              .title
                                              .toString(),
                                          style: TextStyle(
                                              fontSize: customFontSize),
                                        ),
                                      ],
                                    ),
                                    trailing: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Couplets",
                                          style: TextStyle(
                                            fontSize: customFontSize,
                                          ),
                                        ),
                                        Text(
                                          _foundSections[index]
                                              .number
                                              .toString(),
                                          style: TextStyle(
                                            fontSize: customFontSize,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ))
                    : Center(
                        child: const Text(
                          "No Results",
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

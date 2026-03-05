import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:chant_esperance/pages/song_page_container.dart';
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
  State<SubPartPage> createState() => _SubPartPageState();
}

class _SubPartPageState extends State<SubPartPage> {
  List<SubSection> _sections = [];
  List<SubSection> _foundSections = [];

  @override
  void initState() {
    _sections = List.from(widget.subSection);
    _foundSections = List.from(widget.subSection);
    super.initState();
  }

  void _filter(String enteredKeyword) {
    List<SubSection> results = [];

    if (enteredKeyword.isEmpty) {
      results = List.from(_sections);
    } else {
      results = _sections
          .where((section) => section.title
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
        Provider.of<GlobalStateProvider>(context, listen: false).customFontSize;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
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
                ),
              ),
            ),
            const SizedBox(
              height: 20.0,
            ),
            Expanded(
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
                                      builder: (context) => SongPageContainer(
                                        songPage: _foundSections,
                                        mainColor: widget.mainColor,
                                      ),
                                    ),
                                  );
                                },
                                child: ListTile(
                                  leading: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                                        _foundSections[index].title,
                                        style:
                                            TextStyle(fontSize: customFontSize),
                                      ),
                                    ],
                                  ),
                                  trailing: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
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
                  : const Center(
                      child: Text(
                        "Aucun résultat",
                        style: TextStyle(
                          fontSize: 24.0,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

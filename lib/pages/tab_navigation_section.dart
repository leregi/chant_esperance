import 'package:chant_esperance/pages/grid_song_page.dart';
import 'package:chant_esperance/pages/sub_part_page.dart';
import 'package:flutter/material.dart';

import '../data/models/sub_section.dart';

class TabNavigationSection extends StatefulWidget {
  final String mainTitle;
  final int mainColor;
  final List<SubSection> subSection;
  final SubPartPage subPartPage;
  const TabNavigationSection({
    Key? key,
    required this.subPartPage,
    required this.mainTitle,
    required this.mainColor,
    required this.subSection,
  }) : super(key: key);

  @override
  State<TabNavigationSection> createState() => _TabNavigationSectionState();
}

class _TabNavigationSectionState extends State<TabNavigationSection>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    super.initState();
    controller = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: const TabBar(
              indicatorColor: Colors.grey,
              indicatorSize: TabBarIndicatorSize.label,
              indicatorWeight: 5,
              tabs: <Tab>[
                Tab(text: "Chants"),
                Tab(text: "Numéros"),
              ]),
          title: Text(widget.mainTitle),
          centerTitle: true,
          backgroundColor: Color(widget.mainColor),
          elevation: 0.0,
          titleTextStyle:
              const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Colors.black,
            ),
          ),
        ),
        body: TabBarView(children: <Widget>[
          widget.subPartPage,
          GridSongPage(
            subSection: widget.subSection,
            mainColor: widget.mainColor,
          )
        ]),
      ),
    );
  }
}

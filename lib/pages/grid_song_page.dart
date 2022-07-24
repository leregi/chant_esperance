import 'package:chant_esperance/pages/song_page.dart';
import 'package:flutter/material.dart';

import '../data/models/sub_section.dart';

class GridSongPage extends StatefulWidget {
  final List<SubSection> subSection;
  final int mainColor;

  const GridSongPage({Key? key, required this.subSection, required this.mainColor}) : super(key: key);

  @override
  State<GridSongPage> createState() => _GridSongPageState();
}

class _GridSongPageState extends State<GridSongPage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: widget.subSection.isNotEmpty ? GridView.builder(
        itemCount: widget.subSection.length,
        itemBuilder: (context, index) => InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SongPage(
                  songSubSectionId:
                      widget.subSection[index]
                          .subSectionId,
                  songTitle:
                      widget.subSection[index].title,
                  songText: widget.subSection[index].text,
                  pageColor: widget.mainColor,
                ),
              ),
            );
          },
          child: ItemTile(itemNo: widget.subSection[index].number.toString(),),
          ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 4,
  ),
      ) : const Center(
            child: Text(
            "No Results",
            style: TextStyle(
              fontSize: 24.0,
            ),
          ),
        ),
    );
  }
}


class ItemTile extends StatelessWidget {
  final String itemNo;
  const ItemTile({
    Key? key,
    required this.itemNo,
}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.all(5.0),
          width: 70,
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey)
          ),
          child: Center(
            child: Text('$itemNo'),
          ),
    );
  }
}
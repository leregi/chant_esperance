// ignore_for_file: prefer_const_constructors

import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:chant_esperance/states/song_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SongPage extends StatefulWidget {
  final String songTitle;
  final String songText;
  final int pageColor;
  const SongPage(
      {Key? key,
      required this.songText,
      required this.songTitle,
      required this.pageColor})
      : super(key: key);

  @override
  State<SongPage> createState() => _SongPageState();
}

class _SongPageState extends State<SongPage> {
  bool isFavorite = false;
  @override
  void initState() {
    isFavorite = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.songTitle),
          centerTitle: true,
          backgroundColor: Color(widget.pageColor),
          elevation: 0.0,
          titleTextStyle:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          actions: [
            Container(
              margin: EdgeInsets.only(right: 20.0),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Provider.of<SongStateProvider>(context, listen: false)
                          .makeSongFavorite(1)
                          .then((_) {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      });
                    },
                    child: Icon(Icons.favorite,
                        color: isFavorite == false
                            ? Colors.white
                            : Colors.lightBlue),
                  ),
                  SizedBox(
                    width: 15.0,
                  ),
                  Icon(Icons.share),
                ],
              ),
            ),
          ]),
      body: SingleChildScrollView(child: Center(child: Text(widget.songText))),
    );
  }
}

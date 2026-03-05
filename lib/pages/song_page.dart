import 'package:chant_esperance/states/song_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../states/global_state_provider.dart';

class SongPage extends StatefulWidget {
  final int songSubSectionId;
  final String songTitle;
  final String songText;
  final int pageColor;

  const SongPage(
      {Key? key,
      required this.songText,
      required this.songTitle,
      required this.pageColor,
      required this.songSubSectionId})
      : super(key: key);

  @override
  State<SongPage> createState() => _SongPageState();
}

class _SongPageState extends State<SongPage> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<GlobalStateProvider>(context);
    return Scaffold(
      extendBody: true,
      backgroundColor: Color(widget.pageColor),
      appBar: AppBar(
          title: Text(widget.songTitle),
          centerTitle: true,
          backgroundColor: Color(widget.pageColor),
          elevation: 0.0,
          titleTextStyle: const TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold),
          leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Colors.black,
            ),
          ),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 20.0),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Provider.of<SongStateProvider>(context, listen: false)
                          .toggleSongFavorite(widget.songSubSectionId)
                          .then((_) {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      });
                    },
                    child: Icon(Icons.favorite,
                        color: isFavorite == false
                            ? const Color.fromARGB(255, 161, 211, 252)
                            : Colors.lightBlue),
                  ),
                  const SizedBox(
                    width: 15.0,
                  ),
                  InkWell(
                    onTap: () => _onShare(
                        context, widget.songTitle, widget.songText),
                    child: const Icon(
                      Icons.share,
                      color: Color.fromARGB(255, 161, 211, 252),
                    ),
                  ),
                ],
              ),
            ),
          ]),
      body: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.only(top: 30.0),
          child: Center(
            child: Text(
              widget.songText,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: state.customFontSize),
            ),
          ),
        ),
      ),
    );
  }

  void _onShare(
      BuildContext context, String songTitle, String songText) async {
    final subject = songTitle;
    final text = songText;

    final RenderBox box = context.findRenderObject() as RenderBox;

    await Share.share(text,
        subject: subject,
        sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);
  }
}

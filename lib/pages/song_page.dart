// ignore_for_file: prefer_const_constructors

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
  // final Function nextPage;
  // final Function lastPage;
  
  const SongPage(
      {Key? key,
      required this.songText,
      required this.songTitle,
      required this.pageColor,
      required this.songSubSectionId })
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
    final state = Provider.of<GlobalStateProvider>(context);
    return Scaffold(
      extendBody: true,
      backgroundColor: Color(widget.pageColor),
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
                          .makeSongFavorite(widget.songSubSectionId)
                          .then((_) {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      });
                    },
                    child: Icon(Icons.favorite,
                        color: isFavorite == false
                            ? Color.fromARGB(255, 161, 211, 252)
                            : Colors.lightBlue),
                  ),
                  SizedBox(
                    width: 15.0,
                  ),
                  InkWell(
                    onTap: () => _onShare(context, widget.songTitle, widget.songText),
                    child: Icon(
                      Icons.share,
                      color: Color.fromARGB(255, 161, 211, 252),
                    ),
                  ),
                ],
              ),
            ),
          ]),
      body: Stack(
        children:[
           SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.only(top: 30.0),
            child: Center(
              child: Text(
                widget.songText,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: state.customFontSize),
              ),
            ),
          ),
        ),
        // Align(
        //   alignment: Alignment.bottomRight,
        //   child: Padding(
        //     padding: const EdgeInsets.all(25.0),
        //     child: InkWell(
        //       onTap: () => widget.nextPage,
        //       child: Icon(Icons.arrow_forward),
        //     ),
        //   ),
        // ),
        // Align(
        //   alignment: Alignment.bottomLeft,
        //   child: Padding(
        //     padding: const EdgeInsets.all(25.0),
        //     child: InkWell(
        //       onTap: () => widget.lastPage,
        //       child: Icon(Icons.arrow_back),
        //     ),
        //   ),
        // ),
      ]
      ),
    );
  }

  void _onShare(BuildContext context, String songTitle, String songText) async {
    final subject = songTitle;
    final text = songText;
    // final shareUrl = widget.post.link;

    final RenderBox box = context.findRenderObject() as RenderBox;

    //  await Share.share(text)
    await Share.share(text,
        subject: subject,
        sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);

    // final urls = {
    //   SocialMedia.facebook:
    //       'https://www.facebook.com/sharer/sharer.php?u=$shareUrl&t=$text',
    //   SocialMedia.twiter:
    //       'htpps://twiter.com/intent/tweet?url=$shareUrl&text=$text',
    //   SocialMedia.linkedin:
    //       'https://www.linkedin.com/shareArticle?mini=true&url=$shareUrl&title=$subject',
    //   SocialMedia.whatsapp: 'https://api.whatsapp.com/send?text$text$shareUrl'
    // };

    // final url = urls[socialPlatform]!;

    // if (await canLaunch(url)) {
    //   await launch(url);
    // }
  }
}

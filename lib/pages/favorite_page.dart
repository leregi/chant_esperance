// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors

import 'package:chant_esperance/data/models/favorite_song.dart';
import 'package:chant_esperance/utils/tools.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/song_state_provider.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({Key? key}) : super(key: key);

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<FavoriteSong> _favorites = [];
  @override
  void initState() {
    Provider.of<SongStateProvider>(context, listen: false)
        .getFavoriteSongs()
        .then((value) {
      _favorites = List.from(value);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Chants Favoris"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        elevation: 0.0,
        titleTextStyle:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      body: _favorites.isNotEmpty
          ? ListView.builder(
              itemCount: _favorites.length,
              itemBuilder: (context, index) =>
                  favoriteCard(context, index, _favorites))
          : Center(
              child: const Text(
                "Pas de Favoris",
                style: TextStyle(
                  fontSize: 24.0,
                ),
              ),
            ),
    );
  }

  Widget favoriteCard(
      BuildContext context, int index, List<FavoriteSong> favorite) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
      margin: EdgeInsets.only(
          top: screenWidth * 0.05,
          left: screenWidth * 0.03,
          right: screenWidth * 0.03),
      decoration: BoxDecoration(color: Colors.amber),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // ignore: prefer_const_literals_to_create_immutables
              children: [
                Text(favorite[index].sectionTitle),
                Text(favorite[index].title),
              ],
            ),
          ),
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // ignore: prefer_const_literals_to_create_immutables
              children: [
                Text("kouple"),
                Text("4"),
              ],
            ),
          ),
          Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children:  [
                Icon(Icons.favorite), 
                InkWell(
                  onTap: () => onShare(context, favorite[index].title, favorite[index].text),
                  child: Icon(Icons.share)
                  )
                ],
            ),
          )
        ],
      ),
    );
  }
}

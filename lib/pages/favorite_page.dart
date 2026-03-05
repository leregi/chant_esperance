import 'package:chant_esperance/data/models/favorite_song.dart';
import 'package:chant_esperance/utils/tools.dart';
import 'package:flutter/material.dart';

import '../data/chant_es_database.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({Key? key}) : super(key: key);

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<FavoriteSong> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await ChantEsDatabase.getFavoriteSong();
    if (mounted) {
      setState(() {
        _favorites = List.from(favorites);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chants Favoris"),
        centerTitle: true,
        backgroundColor: Colors.amber,
        elevation: 0.0,
        titleTextStyle:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      body: _favorites.isNotEmpty
          ? ListView.builder(
              itemCount: _favorites.length,
              itemBuilder: (context, index) =>
                  favoriteCard(context, index, _favorites))
          : const Center(
              child: Text(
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
      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
      margin: EdgeInsets.only(
          top: screenWidth * 0.05,
          left: screenWidth * 0.03,
          right: screenWidth * 0.03),
      decoration: const BoxDecoration(color: Colors.amber),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(favorite[index].sectionTitle),
                Text(favorite[index].title),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.favorite),
              const SizedBox(width: 10),
              InkWell(
                onTap: () => onShare(
                    context, favorite[index].title, favorite[index].text),
                child: const Icon(Icons.share),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

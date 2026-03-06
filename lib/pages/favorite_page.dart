import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/data/models/favorite_song.dart';
import 'package:chant_esperance/pages/song_page.dart';
import 'package:flutter/material.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({Key? key}) : super(key: key);

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<FavoriteSong> _favorites = [];
  bool _isLoading = true;
  String _groupBy = 'None';

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await ChantEsDatabase.getFavoriteSong();
    if (mounted) {
      setState(() {
        _favorites = favorites;
        _isLoading = false;
      });
    }
  }

  Future<void> _removeFavorite(FavoriteSong song) async {
    await ChantEsDatabase.toggleSongFavorite(song.subSectionId);
    await _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      "Favoris (${_favorites.length})",
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    // Group by
                    Row(
                      children: [
                        Text("Grouper par : ",
                            style: TextStyle(
                                fontSize: 13, color: Colors.grey[600])),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _groupBy,
                              isDense: true,
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.black),
                              items: const [
                                DropdownMenuItem(
                                    value: 'None', child: Text('Aucun')),
                                DropdownMenuItem(
                                    value: 'Collection',
                                    child: Text('Collection')),
                              ],
                              onChanged: (value) {
                                setState(() => _groupBy = value!);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: _favorites.isEmpty
                          ? Center(
                              child: Text(
                                "Pas de favoris",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.grey[500]),
                              ),
                            )
                          : _groupBy == 'Collection'
                              ? _buildGroupedList()
                              : _buildFlatList(),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildFlatList() {
    return ListView.builder(
      itemCount: _favorites.length,
      itemBuilder: (context, index) => _favoriteTile(_favorites[index]),
    );
  }

  Widget _buildGroupedList() {
    final Map<String, List<FavoriteSong>> grouped = {};
    for (final fav in _favorites) {
      grouped.putIfAbsent(fav.sectionTitle, () => []).add(fav);
    }
    return ListView(
      children: grouped.entries.map((entry) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 8),
              child: Text(
                entry.key,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
            ),
            ...entry.value.map((fav) => _favoriteTile(fav)),
          ],
        );
      }).toList(),
    );
  }

  Widget _favoriteTile(FavoriteSong song) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SongPage(
              songSubSectionId: song.subSectionId,
              songTitle: '${song.number} - ${song.displayTitle}',
              songText: song.text,
              isFavorited: true,
              accentColor: Color(song.colorValue),
            ),
          ),
        ).then((_) => _loadFavorites());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          children: [
            // Number badge
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Color(song.colorValue),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  song.number.toString(),
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(width: 14),
            // Title and collection
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.displayTitle,
                    style: const TextStyle(fontSize: 15),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    song.sectionTitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            // Star
            IconButton(
              onPressed: () => _removeFavorite(song),
              icon: const Icon(Icons.star, color: Color(0xFFE0A639)),
            ),
          ],
        ),
      ),
    );
  }
}

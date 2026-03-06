import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:chant_esperance/pages/song_page.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<SubSection> _results = [];
  bool _hasSearched = false;
  bool _favoritesOnly = false;

  Future<void> _search(String query) async {
    if (query.isEmpty) {
      setState(() {
        _results = [];
        _hasSearched = false;
      });
      return;
    }
    final results = await ChantEsDatabase.searchSongs(query);
    if (mounted) {
      setState(() {
        if (_favoritesOnly) {
          _results = results.where((s) => s.isFavorite == 1).toList();
        } else {
          _results = results;
        }
        _hasSearched = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const Text(
                "Recherche",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Search bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  onChanged: _search,
                  decoration: InputDecoration(
                    hintText: "Rechercher par titre ou numéro...",
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Filters
              Row(
                children: [
                  Text("Filtres",
                      style:
                          TextStyle(fontSize: 13, color: Colors.grey[600])),
                  const SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      setState(() => _favoritesOnly = !_favoritesOnly);
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: _favoritesOnly ? Colors.black : Colors.white,
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Favoris",
                        style: TextStyle(
                          fontSize: 13,
                          color: _favoritesOnly ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Results
              Expanded(
                child: !_hasSearched
                    ? Center(
                        child: Text(
                          "Tapez pour rechercher un chant",
                          style:
                              TextStyle(fontSize: 15, color: Colors.grey[400]),
                        ),
                      )
                    : _results.isEmpty
                        ? Center(
                            child: Text(
                              "Aucun résultat",
                              style: TextStyle(
                                  fontSize: 15, color: Colors.grey[400]),
                            ),
                          )
                        : ListView.builder(
                            itemCount: _results.length,
                            itemBuilder: (context, index) {
                              final song = _results[index];
                              return _songTile(song);
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _songTile(SubSection song) {
    final isFav = song.isFavorite == 1;
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SongPage(
              songSubSectionId: song.subSectionId,
              songTitle: '${song.number} - ${song.displayTitle}',
              songText: song.text,
              isFavorited: isFav,
              accentColor: Color(song.colorValue),
            ),
          ),
        ).then((_) {
          // Re-search to refresh favorites state
          if (_hasSearched) {
            _search(''); // reset
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          children: [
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
            Expanded(
              child: Text(
                song.displayTitle,
                style: const TextStyle(fontSize: 15),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isFav)
              const Icon(Icons.star, color: Color(0xFFE0A639), size: 22),
          ],
        ),
      ),
    );
  }
}

import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:chant_esperance/pages/song_page.dart';
import 'package:flutter/material.dart';

class SectionPage extends StatefulWidget {
  final int sectionId;
  final String sectionTitle;
  final Color sectionColor;

  const SectionPage({
    Key? key,
    required this.sectionId,
    required this.sectionTitle,
    required this.sectionColor,
  }) : super(key: key);

  @override
  State<SectionPage> createState() => _SectionPageState();
}

class _SectionPageState extends State<SectionPage> {
  List<SubSection> _songs = [];
  List<SubSection> _filtered = [];
  bool _isLoading = true;
  String _sortBy = 'Number';

  @override
  void initState() {
    super.initState();
    _loadSongs();
  }

  Future<void> _loadSongs() async {
    final songs =
        await ChantEsDatabase.getSubSectionsBySectionId(widget.sectionId);
    if (mounted) {
      setState(() {
        _songs = songs;
        _filtered = List.from(songs);
        _isLoading = false;
      });
    }
  }

  void _filter(String query) {
    if (query.isEmpty) {
      setState(() => _filtered = List.from(_songs));
    } else {
      setState(() {
        _filtered = _songs
            .where((s) =>
                s.displayTitle.toLowerCase().contains(query.toLowerCase()) ||
                s.number.toString().contains(query))
            .toList();
      });
    }
    _applySort();
  }

  void _applySort() {
    setState(() {
      if (_sortBy == 'Number') {
        _filtered.sort((a, b) => a.number.compareTo(b.number));
      } else {
        _filtered.sort((a, b) =>
            a.displayTitle.toLowerCase().compareTo(b.displayTitle.toLowerCase()));
      }
    });
  }

  Future<void> _toggleFavorite(SubSection song) async {
    await ChantEsDatabase.toggleSongFavorite(song.subSectionId);
    await _loadSongs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Colored header
                  Container(
                    color: widget.sectionColor,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.chevron_left, size: 28),
                            ),
                            const Text("Retour",
                                style: TextStyle(fontSize: 15)),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, bottom: 12),
                          child: Text(
                            widget.sectionTitle,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Sort
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        const Text("Trier : ",
                            style: TextStyle(fontSize: 13)),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _sortBy,
                              isDense: true,
                              style: const TextStyle(
                                  fontSize: 13, color: Colors.black),
                              items: const [
                                DropdownMenuItem(
                                    value: 'Number', child: Text('Numéro')),
                                DropdownMenuItem(
                                    value: 'Title', child: Text('Titre')),
                              ],
                              onChanged: (value) {
                                _sortBy = value!;
                                _applySort();
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Search
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        onChanged: _filter,
                        decoration: InputDecoration(
                          hintText: "Rechercher dans la collection...",
                          hintStyle: TextStyle(color: Colors.grey[400]),
                          prefixIcon:
                              Icon(Icons.search, color: Colors.grey[400]),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Song list
                  Expanded(
                    child: _filtered.isEmpty
                        ? Center(
                            child: Text("Aucun chant",
                                style: TextStyle(
                                    fontSize: 16, color: Colors.grey[500])),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            itemCount: _filtered.length,
                            itemBuilder: (context, index) {
                              final song = _filtered[index];
                              return _songTile(song);
                            },
                          ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _songTile(SubSection song) {
    final isFav = song.isFavorite == 1;
    return InkWell(
      onTap: () {
        final index = _filtered.indexOf(song);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SongPage(
              songSubSectionId: song.subSectionId,
              songTitle: '${song.number} - ${song.displayTitle}',
              songText: song.text,
              isFavorited: isFav,
              accentColor: widget.sectionColor,
              songs: _filtered,
              initialIndex: index,
            ),
          ),
        ).then((_) => _loadSongs());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          children: [
            // Number badge with section color
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: widget.sectionColor,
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
            // Title
            Expanded(
              child: Text(
                song.displayTitle,
                style: const TextStyle(fontSize: 15),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // Favorite star
            IconButton(
              onPressed: () => _toggleFavorite(song),
              icon: Icon(
                isFav ? Icons.star : Icons.star_outline,
                color: isFav ? const Color(0xFFE0A639) : Colors.grey[400],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

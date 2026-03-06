import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/data/models/favorite_song.dart';
import 'package:chant_esperance/data/models/main_section.dart';
import 'package:chant_esperance/pages/section_page.dart';
import 'package:chant_esperance/pages/song_page.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<MainSection> _sections = [];
  List<FavoriteSong> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final sections = await ChantEsDatabase.getMainSections();
    final favorites = await ChantEsDatabase.getFavoriteSong();
    if (mounted) {
      setState(() {
        _sections = sections;
        _favorites = favorites;
        _isLoading = false;
      });
    }
  }

  Future<void> _openRandomSong() async {
    final allSongs = await ChantEsDatabase.getSubSections();
    if (allSongs.isEmpty) return;
    final random = Random();
    final song = allSongs[random.nextInt(allSongs.length)];
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SongPage(
          songSubSectionId: song.subSectionId,
          songTitle: '${song.number} - ${song.displayTitle}',
          songText: song.text,
          isFavorited: song.isFavorite == 1,
          accentColor: Color(song.colorValue),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Chants d'Esperance",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                "Bon courage!",
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),

              // Quick Actions
              const Text(
                "Actions rapides",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _quickActionCard(
                      icon: Icons.shuffle,
                      label: "Aléatoire",
                      onTap: _openRandomSong,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _quickActionCard(
                      icon: Icons.search,
                      label: "Recherche",
                      onTap: () {
                        // Switch to search tab via parent NavScreen
                        // Handled by bottom nav
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Favorites
              const Text(
                "Favoris",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              _summaryCard(
                title: "${_favorites.length} chants sauvegardés",
                onTap: () {},
              ),
              const SizedBox(height: 24),

              // Collections
              const Text(
                "Collections",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              _summaryCard(
                title: "${_sections.length} collections",
                onTap: () {},
              ),
              const SizedBox(height: 24),

              // Collections list preview
              ..._sections.map((section) => _collectionTile(section)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quickActionCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 28),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _summaryCard({required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 15)),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _collectionTile(MainSection section) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SectionPage(
              sectionId: section.sectionId,
              sectionTitle: section.sectionTitle,
              sectionColor: Color(section.colorValue),
            ),
          ),
        ).then((_) => _loadData());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    section.sectionTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "${section.number}+ chants",
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}

import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:chant_esperance/states/global_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class SongPage extends StatefulWidget {
  final int songSubSectionId;
  final String songTitle;
  final String songText;
  final bool isFavorited;
  final Color accentColor;
  final List<SubSection>? songs;
  final int initialIndex;

  const SongPage({
    Key? key,
    required this.songSubSectionId,
    required this.songTitle,
    required this.songText,
    this.isFavorited = false,
    this.accentColor = const Color(0xFFF5F5F5),
    this.songs,
    this.initialIndex = 0,
  }) : super(key: key);

  @override
  State<SongPage> createState() => _SongPageState();
}

class _SongPageState extends State<SongPage> {
  late PageController _pageController;
  late int _currentIndex;
  late Map<int, bool> _favoriteStates;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
    _favoriteStates = {};

    if (widget.songs != null) {
      for (int i = 0; i < widget.songs!.length; i++) {
        _favoriteStates[i] = widget.songs![i].isFavorite == 1;
      }
    } else {
      _favoriteStates[0] = widget.isFavorited;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool get _hasSongList => widget.songs != null && widget.songs!.isNotEmpty;

  String _titleAt(int index) {
    if (_hasSongList) {
      final song = widget.songs![index];
      return '${song.number} - ${song.displayTitle}';
    }
    return widget.songTitle;
  }

  String _textAt(int index) {
    if (_hasSongList) return widget.songs![index].text;
    return widget.songText;
  }

  int _subSectionIdAt(int index) {
    if (_hasSongList) return widget.songs![index].subSectionId;
    return widget.songSubSectionId;
  }

  bool _isFavAt(int index) => _favoriteStates[index] ?? false;

  Future<void> _toggleFavorite(int index) async {
    await ChantEsDatabase.toggleSongFavorite(_subSectionIdAt(index));
    setState(() {
      _favoriteStates[index] = !(_favoriteStates[index] ?? false);
    });
  }

  void _onShare(int index) async {
    final RenderBox box = context.findRenderObject() as RenderBox;
    await Share.share(
      _textAt(index),
      subject: _titleAt(index),
      sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
    );
  }

  List<Widget> _buildVerses(String text, double fontSize) {
    final lines = text.split('\n');
    final List<Widget> widgets = [];
    List<String> currentVerse = [];
    int verseNumber = 1;
    bool inRefrain = false;
    List<String> refrainLines = [];

    for (final line in lines) {
      final trimmed = line.trim();

      // Detect refrain markers
      if (trimmed.toLowerCase().startsWith('refrain') ||
          trimmed.toLowerCase().startsWith('chorus') ||
          trimmed.toLowerCase() == 'ref.' ||
          trimmed.toLowerCase() == 'ref:') {
        // Flush current verse
        if (currentVerse.isNotEmpty) {
          widgets.add(_verseWidget(verseNumber, currentVerse, fontSize));
          verseNumber++;
          currentVerse = [];
        }
        inRefrain = true;
        refrainLines = [];
        continue;
      }

      if (trimmed.isEmpty) {
        if (inRefrain && refrainLines.isNotEmpty) {
          widgets.add(_refrainWidget(refrainLines, fontSize));
          inRefrain = false;
          refrainLines = [];
        } else if (currentVerse.isNotEmpty) {
          widgets.add(_verseWidget(verseNumber, currentVerse, fontSize));
          verseNumber++;
          currentVerse = [];
        }
        continue;
      }

      if (inRefrain) {
        refrainLines.add(trimmed);
      } else {
        currentVerse.add(trimmed);
      }
    }

    // Flush remaining
    if (inRefrain && refrainLines.isNotEmpty) {
      widgets.add(_refrainWidget(refrainLines, fontSize));
    } else if (currentVerse.isNotEmpty) {
      widgets.add(_verseWidget(verseNumber, currentVerse, fontSize));
    }

    return widgets;
  }

  Widget _verseWidget(int number, List<String> lines, double fontSize) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$number.",
            style: TextStyle(
              fontSize: fontSize - 2,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 6),
          ...lines.map((line) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  line,
                  style: TextStyle(fontSize: fontSize, height: 1.5),
                ),
              )),
        ],
      ),
    );
  }

  Widget _refrainWidget(List<String> lines, double fontSize) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Refrain",
            style: TextStyle(
              fontSize: fontSize - 2,
              color: Colors.grey[600],
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          ...lines.map((line) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  line,
                  style: TextStyle(fontSize: fontSize, height: 1.5),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildSongContent(int index, double fontSize) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: _buildVerses(_textAt(index), fontSize),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<GlobalStateProvider>(context);
    final pageCount = _hasSongList ? widget.songs!.length : 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Colored header bar
            Container(
              color: widget.accentColor,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.chevron_left, size: 28),
                      ),
                      const Text("Retour", style: TextStyle(fontSize: 15)),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => _onShare(_currentIndex),
                        icon: const Icon(Icons.share_outlined, size: 22),
                      ),
                      IconButton(
                        onPressed: () => _toggleFavorite(_currentIndex),
                        icon: Icon(
                          _isFavAt(_currentIndex)
                              ? Icons.star
                              : Icons.star_outline,
                          color: _isFavAt(_currentIndex)
                              ? const Color(0xFFE0A639)
                              : Colors.grey,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Title inside colored area
            Container(
              width: double.infinity,
              color: widget.accentColor,
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 14),
              child: Text(
                _titleAt(_currentIndex),
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // Song text with PageView for swiping
            Expanded(
              child: pageCount > 1
                  ? PageView.builder(
                      controller: _pageController,
                      itemCount: pageCount,
                      onPageChanged: (index) {
                        setState(() => _currentIndex = index);
                      },
                      itemBuilder: (context, index) {
                        return _buildSongContent(index, state.customFontSize);
                      },
                    )
                  : _buildSongContent(0, state.customFontSize),
            ),

            // Bottom toolbar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.grey[200]!)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Font size controls
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          if (state.customFontSize > 10) {
                            state.customFontSize = state.customFontSize - 1;
                          }
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Center(
                            child: Text("-",
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500)),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          "Taille",
                          style:
                              TextStyle(fontSize: 13, color: Colors.grey[600]),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          if (state.customFontSize < 30) {
                            state.customFontSize = state.customFontSize + 1;
                          }
                        },
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey[300]!),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Center(
                            child: Text("+",
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Night mode toggle
                  InkWell(
                    onTap: () {
                      state.darkTheme = !state.darkTheme;
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[300]!),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.dark_mode_outlined,
                              size: 18, color: Colors.grey[600]),
                          const SizedBox(width: 6),
                          Text("Nuit",
                              style: TextStyle(
                                  fontSize: 13, color: Colors.grey[600])),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

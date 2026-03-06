import 'package:chant_esperance/data/models/sub_section.dart';
import 'package:chant_esperance/pages/song_page.dart';
import 'package:flutter/material.dart';
import 'package:liquid_swipe/liquid_swipe.dart';

class SongPageContainer extends StatefulWidget {
  final List<SubSection> songPage;
  final int mainColor;
  const SongPageContainer(
      {Key? key, required this.songPage, required this.mainColor})
      : super(key: key);

  @override
  State<SongPageContainer> createState() => _SongPageContainerState();
}

class _SongPageContainerState extends State<SongPageContainer> {
  int page = 0;
  late LiquidController liquidController;

  @override
  void initState() {
    liquidController = LiquidController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      LiquidSwipe.builder(
        itemCount: widget.songPage.length,
        itemBuilder: (context, index) {
          return SongPage(
            songText: widget.songPage[index].text,
            songTitle: '${widget.songPage[index].number} - ${widget.songPage[index].displayTitle}',
            songSubSectionId: widget.songPage[index].subSectionId,
            isFavorited: widget.songPage[index].isFavorite == 1,
          );
        },
        positionSlideIcon: 0.8,
        slideIconWidget: const Icon(Icons.arrow_back_ios),
        onPageChangeCallback: pageChangeCallback,
        waveType: WaveType.liquidReveal,
        liquidController: liquidController,
        fullTransitionValue: 880,
        enableSideReveal: true,
        enableLoop: true,
        ignoreUserGestureWhileAnimating: true,
      ),
    ]);
  }

  pageChangeCallback(int lpage) {
    setState(() {
      page = lpage;
    });
  }
}

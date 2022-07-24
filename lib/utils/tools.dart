import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

void onShare(BuildContext context, String songTitle, String songText) async {
    final subject = songTitle;
    final text = songText;
    // final shareUrl = widget.post.link;

    final RenderBox box = context.findRenderObject() as RenderBox;

    //  await Share.share(text)
    await Share.share(text,
        subject: subject,
        sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size);

    
  }
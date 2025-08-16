import 'package:flutter/material.dart';
import 'package:u_play/view/constant.dart';

class PlaylistCard extends StatelessWidget {
  final String imagePath;
  final String album;
  final String songCount;

  const PlaylistCard({
    super.key,
    required this.imagePath,
    required this.album,
    required this.songCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(13),
          child: Image.asset(
            imagePath,
            width: 150,
            height: 150,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          album,
          style: themeFontStyle.copyWith(fontSize: 16),
        ),
        const SizedBox(height: 5),
        Text(
          songCount,
          style: themeFontStyle.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        )
      ],
    );
  }
}

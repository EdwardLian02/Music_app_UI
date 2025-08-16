import 'package:flutter/material.dart';
import 'package:u_play/view/constant.dart';

class HitsCard extends StatelessWidget {
  final String imagePath;
  final String singer;
  final String songName;
  const HitsCard(
      {super.key,
      required this.imagePath,
      required this.singer,
      required this.songName});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(imagePath, width: 128, height: 128),
          ),
          const SizedBox(height: 5),
          Text(
            singer,
            style: themeFontStyle.copyWith(fontSize: 14),
          ),
          Text(
            songName,
            style: themeFontStyle.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          )
        ],
      ),
    );
  }
}

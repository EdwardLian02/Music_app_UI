import 'package:flutter/material.dart';
import 'package:u_play/view/components/hits_card.dart';
import 'package:u_play/view/constant.dart';

class TodayHits extends StatelessWidget {
  const TodayHits({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's hits",
          style: themeFontStyle.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 175,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              HitsCard(
                imagePath: "${imgPath}hitsImage1.jpg",
                singer: "The Weekend",
                songName: "Star Boy",
              ),
              HitsCard(
                imagePath: "${imgPath}hitsImage2.jpg",
                singer: "Travis Scott",
                songName: "Sicko Mode",
              ),
              HitsCard(
                imagePath: "${imgPath}hitsImage3.jpg",
                singer: "Olivia Rodrigo",
                songName: "Good 4 U",
              ),
              HitsCard(
                imagePath: "${imgPath}hitsImage1.jpg",
                singer: "The Weekend",
                songName: "Star Boy",
              ),
            ],
          ),
        )
      ],
    );
  }
}

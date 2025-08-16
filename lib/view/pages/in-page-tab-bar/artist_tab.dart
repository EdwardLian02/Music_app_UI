import 'package:flutter/material.dart';
import 'package:u_play/view/components/artist_list_tile.dart';
import 'package:u_play/view/constant.dart';

class ArtistTab extends StatelessWidget {
  const ArtistTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.vertical,
      children: [
        ArtistListTile(
          name: "Olivia Rodrigo",
          about: "43,877,516 monthly listeners",
          imgPath: "${imgPath}hitsImage3.jpg",
        ),
        ArtistListTile(
          name: "Adele",
          about: "43,877,516 monthly listeners",
          imgPath: "${imgPath}adele.png",
        ),
        ArtistListTile(
          name: "Billie Ellish",
          about: "43,877,516 monthly listeners",
          imgPath: "${imgPath}billie.png",
        ),
      ],
    );
  }
}

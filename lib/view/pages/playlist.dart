import 'package:flutter/material.dart';
import 'package:u_play/view/components/logo.dart';
import 'package:u_play/view/components/playlist_card.dart';
import 'package:u_play/view/constant.dart';

class PlayListPage extends StatelessWidget {
  PlayListPage({super.key});
  final List<Widget> playList = [
    PlaylistCard(
        imagePath: '${imgPath}playlist1.png',
        album: "Liked Songs",
        songCount: "128 songs"),
    PlaylistCard(
        imagePath: '${imgPath}playlist2.png',
        album: "Happiers",
        songCount: "45 songs"),
    PlaylistCard(
        imagePath: '${imgPath}playlist3.jpg',
        album: "Sadness",
        songCount: "83 songs"),
    PlaylistCard(
        imagePath: '${imgPath}playlist4.png',
        album: "Party",
        songCount: "21 songs"),
    PlaylistCard(
        imagePath: '${imgPath}playlist5.png',
        album: "Birthday",
        songCount: "16 songs"),
    PlaylistCard(
        imagePath: '${imgPath}playlist6.png',
        album: "HighSchool",
        songCount: "78 songs")
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const MyLogo(),
        leading: const Icon(
          Icons.search,
          color: Colors.white,
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, mainAxisSpacing: 10),
          itemCount: playList.length,
          itemBuilder: (context, index) {
            return playList[index];
          },
        ),
      ),
    );
  }
}

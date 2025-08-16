import 'package:flutter/material.dart';
import 'package:u_play/view/constant.dart';
import 'package:u_play/view/pages/artist.dart';

class ArtistListTile extends StatelessWidget {
  final String name;
  final String about;
  final String imgPath;
  const ArtistListTile(
      {super.key,
      required this.name,
      required this.about,
      required this.imgPath});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: ListTile(
        title: Text(
          name,
          style: themeFontStyle.copyWith(fontSize: 18),
        ),
        subtitle: Text(
          about,
          style: themeFontStyle.copyWith(
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),
        leading: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Image.asset(imgPath)),
        trailing: GestureDetector(
          onTap: () => Navigator.pushNamed(context, ArtistPage.id),
          child: const Icon(
            Icons.arrow_forward_ios,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

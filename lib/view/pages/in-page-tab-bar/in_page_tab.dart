import 'package:flutter/material.dart';
import 'package:u_play/view/constant.dart';
import 'package:u_play/view/pages/in-page-tab-bar/artist_tab.dart';

class InPageTab extends StatelessWidget {
  const InPageTab({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: Column(
          children: [
            TabBar(
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                indicator: const UnderlineTabIndicator(
                  borderSide: BorderSide(color: Colors.red, width: 3),
                  insets: EdgeInsets.symmetric(horizontal: 60.0),
                ),
                unselectedLabelColor: const Color.fromARGB(255, 203, 202, 202),
                labelStyle: themeFontStyle.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
                tabs: const [
                  Tab(text: "Artist"),
                  Tab(text: "Album"),
                  Tab(text: "Podcast"),
                  Tab(text: "Genre"),
                ]),
            const Expanded(
              child: TabBarView(children: [
                ArtistTab(),
                Center(
                    child: Text(
                  "Albums Section",
                  textAlign: TextAlign.start,
                )),
                Center(child: Text("Podcasts Section")),
                Center(child: Text("Genres Section")),
              ]),
            ),
          ],
        ));
  }
}

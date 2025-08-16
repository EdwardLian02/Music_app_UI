import 'package:flutter/material.dart';
import 'package:u_play/view/pages/artist.dart';
import 'package:u_play/view/pages/first_intro.dart';
import 'package:u_play/view/pages/home.dart';
import 'package:u_play/view/pages/nav_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const FirstIntroPage(),
      routes: {
        HomePage.id: (context) => const HomePage(),
        NavPage.id: (context) => const NavPage(),
        ArtistPage.id: (context) => const ArtistPage(),
      },
    );
  }
}

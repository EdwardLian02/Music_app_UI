import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:u_play/view/pages/download.dart';
import 'package:u_play/view/pages/home.dart';
import 'package:u_play/view/pages/playlist.dart';
import 'package:u_play/view/pages/profile.dart';

class NavPage extends StatefulWidget {
  static String id = "nav_page";
  const NavPage({super.key});

  @override
  State<NavPage> createState() => _NavPageState();
}

class _NavPageState extends State<NavPage> {
  int navSelectedIndex = 0;
  List<Widget> buttonNavPage = [
    const HomePage(),
    PlayListPage(),
    const DownloadPage(),
    const ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buttonNavPage[navSelectedIndex],
      bottomNavigationBar: GNav(
        color: Colors.white,
        activeColor: Colors.red,
        tabBackgroundColor: const Color.fromRGBO(253, 34, 60, 0.2),
        backgroundColor: Colors.black,
        padding: const EdgeInsets.all(16),
        selectedIndex: navSelectedIndex,
        onTabChange: (index) {
          setState(() {
            navSelectedIndex = index;
          });
        },
        tabs: const [
          GButton(
            icon: Icons.home,
            text: "Home",
          ),
          GButton(
            icon: Icons.playlist_play,
            text: "PlayList",
          ),
          GButton(
            icon: Icons.download_outlined,
            text: "Download",
          ),
          GButton(
            icon: Icons.person,
            text: "Profile",
          ),
        ],
      ),
    );
  }
}

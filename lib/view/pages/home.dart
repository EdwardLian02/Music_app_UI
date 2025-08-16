import 'package:flutter/material.dart';
import 'package:u_play/view/components/logo.dart';
import 'package:u_play/view/components/popular_card.dart';
import 'package:u_play/view/components/tody_hits.dart';
import 'package:u_play/view/pages/in-page-tab-bar/in_page_tab.dart';

class HomePage extends StatefulWidget {
  static String id = "home_page";
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
            child: Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(vertical: 30, horizontal: 40),
        child: Center(
          child: Column(
            children: [
              PopularCard(),
              SizedBox(height: 40),
              TodayHits(),
              SizedBox(height: 40),
              Expanded(child: InPageTab()),
            ],
          ),
        ),
      ),
    );
  }
}

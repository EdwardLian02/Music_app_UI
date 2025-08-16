import 'package:flutter/material.dart';
import 'package:u_play/view/components/rectangle_button.dart';
import 'package:u_play/view/components/small_circle_button.dart';
import 'package:u_play/view/constant.dart';

class ArtistPage extends StatelessWidget {
  static String id = "artist_page";
  const ArtistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(
                "${imgPath}joji.png",
                width: double.infinity,
              ),
              Positioned(
                bottom: 55,
                left: 40,
                child: Column(
                  children: [
                    Text("Nector",
                        style: themeFontStyle.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 32,
                        )),
                    Text(
                      "Joji",
                      style: themeFontStyle.copyWith(
                        color: const Color.fromRGBO(255, 255, 255, 0.4),
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                top: 40,
                right: 15,
                child: Row(
                  children: [
                    SmallCircleButton(
                      icon: Icon(
                        Icons.arrow_downward,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 12),
                    SmallCircleButton(
                      icon: Icon(
                        Icons.more_horiz,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RectangleButton(
                text: "Play",
                icon: Icon(
                  Icons.arrow_right,
                  color: Colors.white,
                  size: 40,
                ),
              ),
              SizedBox(width: 45),
              RectangleButton(
                text: "Shuffle",
                icon: Icon(
                  Icons.shuffle_outlined,
                  color: Colors.white,
                  size: 25,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 40),
              children: [
                const Divider(
                  color: Color.fromRGBO(71, 71, 71, 0.4),
                ),
                ListTile(
                  leading: Text(
                    "1",
                    style: themeFontStyle.copyWith(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  title: Text(
                    "EW",
                    style: themeFontStyle.copyWith(
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.more_horiz,
                    color: Colors.white,
                  ),
                ),
                const Divider(
                  color: Color.fromRGBO(71, 71, 71, 0.4),
                ),
                ListTile(
                  leading: Text(
                    "2",
                    style: themeFontStyle.copyWith(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  title: Text(
                    "Modus",
                    style: themeFontStyle.copyWith(
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.more_horiz,
                    color: Colors.white,
                  ),
                ),
                const Divider(
                  color: Color.fromRGBO(71, 71, 71, 0.4),
                ),
                ListTile(
                  leading: Text(
                    "3",
                    style: themeFontStyle.copyWith(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  title: Text(
                    "Tick Tock",
                    style: themeFontStyle.copyWith(
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.more_horiz,
                    color: Colors.white,
                  ),
                ),
                const Divider(
                  color: Color.fromRGBO(71, 71, 71, 0.4),
                ),
                ListTile(
                  leading: Text(
                    "4",
                    style: themeFontStyle.copyWith(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  title: Text(
                    "Daylight",
                    style: themeFontStyle.copyWith(
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.more_horiz,
                    color: Colors.white,
                  ),
                ),
                const Divider(
                  color: Color.fromRGBO(71, 71, 71, 0.4),
                ),
                ListTile(
                  leading: Text(
                    "5",
                    style: themeFontStyle.copyWith(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  title: Text(
                    "Upgrade",
                    style: themeFontStyle.copyWith(
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.more_horiz,
                    color: Colors.white,
                  ),
                ),
                const Divider(
                  color: Color.fromRGBO(71, 71, 71, 0.4),
                ),
                ListTile(
                  leading: Text(
                    "6",
                    style: themeFontStyle.copyWith(
                      color: const Color.fromRGBO(255, 255, 255, 0.5),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  title: Text(
                    "Gimme Love",
                    style: themeFontStyle.copyWith(
                      fontSize: 17,
                      color: Colors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.more_horiz,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

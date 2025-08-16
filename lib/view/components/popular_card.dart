import 'package:flutter/material.dart';
import 'package:u_play/view/constant.dart';

class PopularCard extends StatelessWidget {
  const PopularCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.16,
      width: MediaQuery.of(context).size.width * 0.67,
      decoration: const BoxDecoration(
        color: Color.fromRGBO(253, 34, 60, 1),
        borderRadius: BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Row with Text and Arrow
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.arrow_back_ios),
                    const SizedBox(width: 10), // Add spacing
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Popular",
                          style: themeFontStyle.copyWith(fontSize: 14),
                        ),
                        Text(
                          "Justin Bieber",
                          style: themeFontStyle.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),
                        ),
                        Text(
                          "Changes",
                          style: themeFontStyle.copyWith(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(Icons.arrow_forward_ios),
              ],
            ),
          ),

          // Singer photo positioned to overflow
          Positioned(
            right: 0,
            left: 120,
            bottom: 0,
            top: -40,
            child: Image.asset(
              'assets/images/justin_bieber.png',
              height: 175,
              width: 140,
            ),
          )
        ],
      ),
    );
  }
}
